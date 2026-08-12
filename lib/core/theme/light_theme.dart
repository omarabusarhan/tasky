import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  colorScheme: ColorScheme.light(
    primaryContainer: Color(0xffFFFFFF),
    secondary: Color(0xff3A4640),
  ),

  scaffoldBackgroundColor: Color(0xffF6F7F9),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xffF6F7F9),
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: Color(0xff161F1B),
    ),
    centerTitle: false,
    iconTheme: IconThemeData(color: Color(0xff161F1B)),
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
    labelMedium: TextStyle(fontSize: 16, color: Colors.black),
    labelSmall: TextStyle(
      fontSize: 20,
      color: Color(0xff161F1B),
      fontWeight: FontWeight.w400,
    ),

    //
    bodyMedium: TextStyle(
      fontWeight: FontWeight.w400,

      color: Color(0xff161F1B),
      fontSize: 28,
    ),
    bodySmall: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 24,
      fontWeight: FontWeight.w400,
    ),
    //
    titleLarge: TextStyle(
      color: Color(0xff6A6A6A),
      fontSize: 16,
      decorationColor: Color(0xff49454f),
      fontWeight: FontWeight.w400,
      decoration: TextDecoration.lineThrough,
      overflow: TextOverflow.ellipsis,
    ),
    titleMedium: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: TextStyle(
      color: Color(0xff3A4640),
      fontWeight: FontWeight.w400,
      fontSize: 14,
    ),
    //
    displayLarge: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w400,
      color: Color(0xff161F1B),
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
    hintStyle: TextStyle(color: Color(0xff9E9E9E)),
    fillColor: Color(0xffFFFFFF),
    focusColor: Color(0xffFFFFFF),
    filled: true,
    border: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xffD1DAD6), width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xff969c9a), width: 0.7),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xffD1DAD6), width: 0.5),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),

    counterStyle: TextStyle(fontSize: 12, height: 0.8),
  ),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(color: Color(0xffD1DAD6), width: 2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  ),
  iconTheme: IconThemeData(color: Color(0xff6A6A6A)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
  dividerTheme: DividerThemeData(
    color: Color(0xffD1DAD6),
    //#D1DAD6
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Color(0xff161F1B),
    selectionColor: Color(0xff00A767),
    selectionHandleColor: Color(0xff00A767),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xffF6F7F9),
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Color(0xff3A4640),
    selectedItemColor: Color(0xff14A662),
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xffF6F7F9),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: Color(0xffD1DAD6), width: 1),
    ),
    elevation: 10,
    shadowColor: Color(0xff13B568),
    labelTextStyle: WidgetStateProperty.all(
      TextStyle(fontSize: 15, fontWeight: FontWeight.w400,color: Colors.black),
    ),
  ),
  // Color(0xff272727)
  splashFactory: NoSplash.splashFactory,
);
