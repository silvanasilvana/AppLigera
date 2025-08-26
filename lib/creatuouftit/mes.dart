import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Mes extends StatefulWidget {
  const Mes({Key? key}) : super(key: key);

  @override
  _MesState createState() => _MesState();
}

class _MesState extends State<Mes> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;
  String? _imagePath;
  DateTime? _imageDay; // Día en el que se guardó la imagen

  @override
  void initState() {
    super.initState();
    _loadSelectedDay();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadImage();
  }

  void _loadImage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      List<String> imagePaths = prefs.getStringList('capturas_outfit') ?? [];
      if (imagePaths.isNotEmpty) {
        _imagePath = imagePaths.last;
      }

      int? savedDay = prefs.getInt('imageDay');
      int? savedMonth = prefs.getInt('imageMonth');
      int? savedYear = prefs.getInt('imageYear');

      if (savedDay != null && savedMonth != null && savedYear != null) {
        _imageDay = DateTime(savedYear, savedMonth, savedDay);
      }
    });
  }

  void _loadSelectedDay() async {
    final prefs = await SharedPreferences.getInstance();
    int? savedDay = prefs.getInt('selectedDay');
    int? savedMonth = prefs.getInt('selectedMonth');
    int? savedYear = prefs.getInt('selectedYear');

    if (savedDay != null && savedMonth != null && savedYear != null) {
      setState(() {
        _selectedDay = DateTime(savedYear, savedMonth, savedDay);
      });
    }
  }

  void _saveSelectedDay(DateTime selectedDay) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('selectedDay', selectedDay.day);
    await prefs.setInt('selectedMonth', selectedDay.month);
    await prefs.setInt('selectedYear', selectedDay.year);

    await prefs.setInt('imageDay', selectedDay.day);
    await prefs.setInt('imageMonth', selectedDay.month);
    await prefs.setInt('imageYear', selectedDay.year);

    setState(() {
      _imageDay = selectedDay;
    });
  }

  void _showMessage(String message) {
    final snackBar = SnackBar(
      content: Text(message),
      duration: const Duration(seconds: 8),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 195, 192, 179),
      appBar: AppBar(
        title: const Text(
          '',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 159, 155, 137),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_left, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _currentPage--;
                    _focusedDay =
                        DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
                    _pageController.jumpToPage(_currentPage);
                  });
                },
              ),
              Text(
                DateFormat.yMMMM().format(_focusedDay),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                  color: Color.fromARGB(255, 93, 92, 85),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.arrow_right, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _currentPage++;
                    _focusedDay =
                        DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
                    _pageController.jumpToPage(_currentPage);
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                  _focusedDay = DateTime(
                      DateTime.now().year, DateTime.now().month + index, 1);
                });
              },
              itemBuilder: (context, index) {
                DateTime displayMonth = DateTime(
                    DateTime.now().year, DateTime.now().month + index, 1);
                return _buildMonthView(displayMonth);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthView(DateTime month) {
    DateTime firstDayOfMonth = DateTime(month.year, month.month, 1);
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.2,
      ),
      itemCount: DateTime(month.year, month.month + 1, 0).day,
      itemBuilder: (context, index) {
        DateTime day = firstDayOfMonth.add(Duration(days: index));
        return GestureDetector(
          onTap: () {
            setState(() {
              if (_imageDay == null) {
                _selectedDay = day;
                _saveSelectedDay(day);
                _showMessage("¡Día ${day.day} seleccionado!");
              }
            });
          },
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 195, 192, 179),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      '${day.day}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              if (_imageDay != null &&
                  day.day == _imageDay!.day &&
                  day.month == _imageDay!.month &&
                  day.year == _imageDay!.year &&
                  _imagePath != null)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(_imagePath!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
