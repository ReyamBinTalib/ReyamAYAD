import 'package:flutter/material.dart';

void main() {
  runApp(TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسبحة إلكترونية',
      debugShowCheckedModeBanner: false,
      home: TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  // العبارات الثلاث
  final List<String> phrases = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  int selectedIndex = 0; // لتحديد العبارة المختارة
  int count = 0; // العدّاد

  // دالة إعادة التعيين
  void resetCounter() {
    setState(() {
      count = 0;
    });
  }

  // دالة عند الضغط على زر العد
  void incrementCounter() {
    setState(() {
      count++;
    });
  }

  // دالة لتغيير العبارة المختارة
  void selectPhrase(int index) {
    setState(() {
      selectedIndex = index;
      count = 0; // نبدأ العد من جديد عند تغيير العبارة
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality( // لجعل النص من اليمين لليسار
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('مسبحة إلكترونية'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // العبارات الثلاث
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(phrases.length, (index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedIndex == index
                        ? Colors.purpleAccent
                        : Colors.grey[300],
                    foregroundColor:
                    selectedIndex == index ? Colors.white : Colors.black,
                    padding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onPressed: () => selectPhrase(index),
                  child: Text(
                    phrases[index],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                );
              }),
            ),
            SizedBox(height: 50),

            // العدّاد
            Text(
              'العد: $count',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            // زر العدّ في المنتصف
            ElevatedButton(
              onPressed: incrementCounter,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: CircleBorder(),
                padding: EdgeInsets.all(40),
              ),
              child: Icon(Icons.add, size: 40, color: Colors.white),
            ),

            SizedBox(height: 50),

            // زر إعادة التعيين
            ElevatedButton(
              onPressed: resetCounter,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: Text(
                'إعادة تعيين',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}