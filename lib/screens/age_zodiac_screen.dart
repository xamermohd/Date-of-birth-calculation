import 'package:age_calendar_burj/zodiac_data.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AgeZodiacScreen extends StatefulWidget {
  const AgeZodiacScreen({super.key});

  @override
  State<AgeZodiacScreen> createState() => _AgeZodiacScreenState();
}

class _AgeZodiacScreenState extends State<AgeZodiacScreen> {
  DateTime? selectedDate;
  int? age;
  String? zodiac;
  String? zodiacDetails;



  void calculateAgezodiac() {
    if (selectedDate == null) return;
    final today = DateTime.now();
    age = today.year - selectedDate!.year;
    if (today.month < selectedDate!.month ||
        (today.month == selectedDate!.month && today.day < selectedDate!.day)) {
      age = age! - 1;
    }
    zodiac = getZodiacSign(selectedDate!);
    zodiacDetails = getZodiacDescription[zodiac!] ?? "";
    setState(() {});
  }

  String getZodiacSign(DateTime date) {
    final month = date.month;
    final day = date.day;

    if ((month == 3 && day >= 21) || (month == 4 && day <= 19)) return 'الحمل';
    if ((month == 4 && day >= 20) || (month == 5 && day <= 20)) return 'الثور';
    if ((month == 5 && day >= 21) || (month == 6 && day <= 20))
      return 'الجوزاء';
    if ((month == 6 && day >= 21) || (month == 7 && day <= 22))
      return 'السؤطان';
    if ((month == 7 && day >= 23) || (month == 8 && day <= 22)) return 'الاسد';
    if ((month == 8 && day >= 23) || (month == 9 && day <= 22))
      return 'العذراء';

    if ((month == 9 && day >= 23) || (month == 10 && day <= 22))
      return 'الميزان';
    if ((month == 10 && day >= 23) || (month == 11 && day <= 21))
      return 'العقرب';
    if ((month == 11 && day >= 22) || (month == 12 && day <= 21))
      return 'القوس';
    if ((month == 12 && day >= 22) || (month == 1 && day <= 19)) return 'الجدي';
    if ((month == 1 && day >= 20) || (month == 2 && day <= 18)) return 'الدلو';
    if ((month == 2 && day >= 19) || (month == 3 && day <= 20)) return 'الحوت';

    return 'غير معروف';
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        calculateAgezodiac();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Text(
              "حساب العمر والبرج",
              style: GoogleFonts.cairo(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Image.asset(
              'assets/calendar.png',
              height: 100,
            ),
            SizedBox(
              height: 80,
            ),
            Center(
              child: ElevatedButton.icon(
                icon: Icon(
                  Icons.date_range,
                  size: 25,
                ),
                label: Text(
                  "اختر تاريخ ميلادك",
                  style: GoogleFonts.cairo(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                onPressed: () => _selectDate(context),
              ),
            ),
            Divider(),
            SizedBox(
              height: 30,
            ),
            if (selectedDate != null) ...[
              Text(
                "العمر: $age سنة",
                style: TextStyle(
                  letterSpacing: 2,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "البرج: $zodiac",
                style: TextStyle(
                  letterSpacing: 2,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              if (zodiacDetails != null) ...[
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    zodiacDetails!,
                    style: TextStyle(
                      fontSize: 20,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(233, 255, 255, 255),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ],
          ],
        ),
      )),
    );
  }
}
