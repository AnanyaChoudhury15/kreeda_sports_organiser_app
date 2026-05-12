import 'package:flutter/material.dart';

class Challenge {
  final String title;
  final String teamName;
  final String date; // E.g. "OCT 14, 2023"
  final String time; // E.g. "06:00 PM"
  final String sport; // E.g. "CRICKET"
  final String stakes;
  final String? profileImageUrl;

  Challenge({
    required this.title,
    required this.teamName,
    required this.date,
    required this.time,
    required this.sport,
    required this.stakes,
    this.profileImageUrl,
  });
}

class ChallengeState extends ChangeNotifier {
  final List<Challenge> _challenges = [
    Challenge(
      title: "OPEN KABADDI CHALLENGE",
      teamName: "VILLAGE TIGERS",
      date: "OCT 14, 2023",
      time: "06:00 PM",
      sport: "KABADDI",
      stakes: "WINNER TAKES COURT FOR 2 WEEKS",
    ),
    Challenge(
      title: "KHO-KHO SHOWDOWN",
      teamName: "RISING STARS",
      date: "OCT 15, 2023",
      time: "08:00 AM",
      sport: "KHO-KHO",
      stakes: "FRIENDLY MATCH",
    ),
  ];

  List<Challenge> get challenges => _challenges;

  void addChallenge(Challenge challenge) {
    _challenges.insert(0, challenge);
    notifyListeners();
  }
}
