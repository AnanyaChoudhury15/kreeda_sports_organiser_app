import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthState extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  String? _teamName;
  String? _profileImageUrl;
  bool _isLoading = true;

  // Considering verified if it's not email/password (e.g. Google sign in) or if emailVerified is true
  bool get isAuthenticated => _user != null && (_user!.providerData.any((p) => p.providerId == 'google.com') || _user!.emailVerified);
  String? get teamName => _teamName;
  String? get profileImageUrl => _profileImageUrl;
  User? get currentUser => _user;
  bool get isLoading => _isLoading;

  AuthState() {
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      _isLoading = false;
      if (user != null) {
        _fetchTeamName(user.uid);
      } else {
        _teamName = null;
        notifyListeners();
      }
    });
  }

  Future<void> _fetchTeamName(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        _teamName = doc.data()?['teamName'] as String?;
        _profileImageUrl = doc.data()?['profileImageUrl'] as String?;
      }
    } catch (e) {
      debugPrint("Error fetching team details: $e");
    }
    notifyListeners();
  }

  Future<void> updateTeamName(String newName) async {
    if (_user != null) {
      await _firestore.collection('users').doc(_user!.uid).set({
        'teamName': newName,
      }, SetOptions(merge: true));
      _teamName = newName;
      notifyListeners();
    }
  }

  Future<void> updateProfileImage(String url) async {
    if (_user != null) {
      await _firestore.collection('users').doc(_user!.uid).set({
        'profileImageUrl': url,
      }, SetOptions(merge: true));
      _profileImageUrl = url;
      notifyListeners();
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
    if (_auth.currentUser != null && !_auth.currentUser!.emailVerified) {
      // Don't sign out automatically, allow resend if needed in UI, but throw error to prevent navigation
      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: 'Please verify your email before logging in.',
      );
    }
  }

  Future<void> registerTeam(String email, String password, String teamName) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    if (credential.user != null) {
      await _firestore.collection('users').doc(credential.user!.uid).set({
        'email': email,
        'teamName': teamName,
        'createdAt': FieldValue.serverTimestamp(),
      });
      
      await credential.user!.sendEmailVerification();
      await _auth.signOut(); // Force sign out until they verify
    }
  }

  Future<void> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return; 

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential = await _auth.signInWithCredential(credential);
    
    if (userCredential.additionalUserInfo?.isNewUser == true && userCredential.user != null) {
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
            'email': userCredential.user!.email,
            'teamName': userCredential.user!.displayName ?? 'Unnamed Team',
            'createdAt': FieldValue.serverTimestamp(),
        });
    }
  }

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
