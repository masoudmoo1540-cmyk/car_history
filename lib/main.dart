import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data.dart';
import 'pages.dart';

// سبز مسابقه‌ای انگلیسی، کرم و برنجی: حال‌وهوای خودروهای کلاسیک
const green = Color(0xFF0E3128), deep = Color(0xFF08201A);
const ivory = Color(0xFFF1EBDD), brass = Color(0xFFD1AD63);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deep,
      colorScheme: const ColorScheme.dark(
          primary: brass, surface: green, onSurface: ivory),
    );
    return MaterialApp(
      title: 'تاریخ خودرو',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(textTheme: GoogleFonts.vazirmatnTextTheme(base.textTheme)),
      builder: (_, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: IndexedStack(index: tab, children: const [
            Gallery(title: 'سفر خودرو در زمان', sections: eras),
            Gallery(title: 'اسطوره‌های پیست', sections: {'': drivers}, columns: 2),
            SearchPage(),
          ]),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: green,
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.directions_car), label: 'خودروها'),
            NavigationDestination(icon: Icon(Icons.sports_motorsports), label: 'راننده‌ها'),
            NavigationDestination(icon: Icon(Icons.search), label: 'جستجو'),
          ],
        ),
      );
}
