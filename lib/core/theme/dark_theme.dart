import 'package:flutter/material.dart';

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primaryContainer: Color(0xff282828),
    secondary: Color(0xffC6C6C6),
  ),
  scaffoldBackgroundColor: Color(0xff181818),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xff181818),
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: Color(0xffFFFCFC),
    ),
    centerTitle: false,
    iconTheme: IconThemeData(color: Color(0xffFFFCFC)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      // fixedSize: Size(MediaQuery.of(context).size.width, 40),
      backgroundColor: WidgetStatePropertyAll(Color(0xff15B86C)),

      foregroundColor: WidgetStatePropertyAll(Color(0xffFFFCFC)),
      textStyle: WidgetStateProperty.all(
        TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xff15B86C),
    foregroundColor: Color(0xffFFFCFC),
    extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
  ),
  switchTheme: SwitchThemeData(
    trackColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Color(0xff15B86C);
      }
      return Colors.white;
    }),
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Color(0xff9E9E9E);
    }),
    trackOutlineColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.transparent;
      }
      return Color(0xff9E9E9E);
    }),
    trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return 0;
      }
      return 2;
    }),
  ),
  textTheme: TextTheme(

    labelMedium: TextStyle(fontSize: 16, color: Colors.white),
    labelSmall: TextStyle(
      fontSize: 20,
      color: Color(0xffFFFCFC),
      fontWeight: FontWeight.w400,
    ),
    //
    bodyMedium: TextStyle(
      fontWeight: FontWeight.w400,

      color: Color(0xffFFFFFF),
      fontSize: 28,
    ),
    bodySmall: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),

    titleLarge: TextStyle(
      color: Color(0xffA0A0A0),
      fontSize: 16,
      decoration: TextDecoration.lineThrough,
      decorationColor: Color(0xffA0A0A0),
      fontWeight: FontWeight.w400,

      overflow: TextOverflow.ellipsis,
    ),
    //this is for just done tasks
    titleMedium: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: TextStyle(
      color: Color(0xffC6C6C6),
      fontWeight: FontWeight.w400,
      fontSize: 14,
    ),

    //cfc
    displayLarge: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w400,
      color: Color(0xffFFFCFC),
    ),
    // displayMedium: TextStyle(
    //     fontSize: 16, fontWeight: FontWeight.w300, color: Color(0xff272727)),
    displaySmall: TextStyle(
      color: Colors.red,
      fontSize: 12,
      fontWeight: FontWeight.w300,
    ),

  ),

  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color: Color(0xff6D6D6D)),
    fillColor: Color(0xff282828),
    filled: true,
    border: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),

    counterStyle: TextStyle(fontSize: 12, height: 0.8),
  ),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(color: Color(0xff6E6E6E), width: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  ),
  iconTheme: IconThemeData(color: Color(0xffC6C6C6)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0xffFFFCFC),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
  dividerTheme: DividerThemeData(
    color: Color(0xff6E6E6E),
    //#D1DAD6
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Color(0xffFFFCFC),
    selectionColor: Color(0xff00A767),
    selectionHandleColor: Color(0xff00A767),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xff181818),
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Color(0xffC6C6C6),
    selectedItemColor: Color(0xff15B86C),
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xff181818),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: Color(0xff272727), width: 1),
    ),
    elevation: 10,
    shadowColor: Color(0xff13B568),
    labelTextStyle: WidgetStateProperty.all(
      TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
    ),
  ),
  //
  splashFactory: NoSplash.splashFactory,
);
