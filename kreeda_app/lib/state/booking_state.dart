import 'package:flutter/material.dart';

class TimeSlot {
  final String timeRange;
  bool isBooked;
  String? bookedBy;
  String? description;

  TimeSlot({
    required this.timeRange,
    this.isBooked = false,
    this.bookedBy,
    this.description,
  });
}

class BookingState extends ChangeNotifier {
  final Map<String, List<TimeSlot>> _dailySlots = {};
  DateTime _selectedDate = DateTime.now();

  BookingState() {
    // Initialize today with some mock data just for visual testing
    _initializeMockData(DateTime.now());
  }

  DateTime get selectedDate => _selectedDate;

  List<TimeSlot> get slots {
    String dateKey = _formatDateKey(_selectedDate);
    if (!_dailySlots.containsKey(dateKey)) {
      _generateDefaultSlots(_selectedDate);
    }
    return _dailySlots[dateKey]!;
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void bookSlot(int index, String teamName, String desc) {
    List<TimeSlot> currentSlots = slots;
    if (!currentSlots[index].isBooked) {
      currentSlots[index].isBooked = true;
      currentSlots[index].bookedBy = teamName;
      currentSlots[index].description = desc;
      notifyListeners();
    }
  }

  void releaseSlot(int index) {
    List<TimeSlot> currentSlots = slots;
    if (currentSlots[index].isBooked) {
      currentSlots[index].isBooked = false;
      currentSlots[index].bookedBy = null;
      currentSlots[index].description = null;
      notifyListeners();
    }
  }

  String _formatDateKey(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  void _generateDefaultSlots(DateTime date) {
    _dailySlots[_formatDateKey(date)] = [
      TimeSlot(timeRange: "06:00 AM - 07:00 AM"),
      TimeSlot(timeRange: "07:00 AM - 08:00 AM"),
      TimeSlot(timeRange: "08:00 AM - 09:00 AM"),
      TimeSlot(timeRange: "09:00 AM - 10:00 AM"),
      TimeSlot(timeRange: "10:00 AM - 11:00 AM"),
      TimeSlot(timeRange: "04:00 PM - 05:00 PM"),
      TimeSlot(timeRange: "05:00 PM - 06:00 PM"),
      TimeSlot(timeRange: "06:00 PM - 07:00 PM"),
    ];
  }

  void _initializeMockData(DateTime today) {
    _generateDefaultSlots(today);
    String dateKey = _formatDateKey(today);
    _dailySlots[dateKey]![0] = TimeSlot(timeRange: "06:00 AM - 07:00 AM", isBooked: true, bookedBy: "Village Tigers", description: "MATCH PRACTICE • KABADDI");
    _dailySlots[dateKey]![2] = TimeSlot(timeRange: "08:00 AM - 09:00 AM", isBooked: true, bookedBy: "Rising Stars", description: "COACHING CAMP • KHO-KHO");
  }

  List<Map<String, dynamic>> getBookingHistory(String teamName) {
    List<Map<String, dynamic>> history = [];
    _dailySlots.forEach((dateKey, slots) {
      for (var slot in slots) {
        if (slot.isBooked && slot.bookedBy?.toLowerCase() == teamName.toLowerCase()) {
          history.add({
            'date': dateKey,
            'timeRange': slot.timeRange,
            'description': slot.description,
          });
        }
      }
    });
    // Sort so newest are likely first or based on dateKey string
    history.sort((a, b) => b['date'].compareTo(a['date']));
    return history;
  }
}
