import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  /// 1
  /// The desired theme
  brightness: Brightness.light,

  /// 2
  /// It defines the visual density of user interface components
  visualDensity: const VisualDensity(vertical: 0.5, horizontal: 0.5),

  ///  3
  ///  It is MaterialColor. That’s why it will contain color shades
  ///  from 50 to 900. PrimarySwatch is used to configure default values
  ///  for several fields including primaryColor, primaryColorBrightness,
  ///  primaryColorLight, primaryColorDark, taggableActiveColor, accentColor,
  ///  colorScheme, secondaryHeaderColor, textSelectionColor,backgroundColor
  ///  and buttonColor
  primarySwatch: const MaterialColor(
    0xFFFBBB33,
    <int, Color>{
      50: Color(0xFFFFFFFF),
      100: Color(0xFFFBBB33),
      200: Color(0xFFEA9F00),
      300: Color(0xFF022342),
      400: Color(0xffF5E0C3),
      500: Color(0xffEDD5B3),
      600: Color(0xffDEC29B),
      700: Color(0xffC9A87C),
      800: Color(0xffB28E5E),
      900: Color(0xff936F3E)
    },
  ),

  /// 4
  /// This is the background color of major parts of the app like toolbar`s,
  /// tab bars, appbar, and many more.
  primaryColor: Colors.white,

  /// 6
  /// This is a lighter version of primaryColor.
  primaryColorLight: const Color(0xFFFBBB33),

  /// 7
  /// This is a darker version of primaryColor.
  primaryColorDark: const Color(0xFFEA9F00),

  /// 8
  /// This sets the default fontFamily for any TextStyle.fontFamily that
  /// isn’t set directly in the textTheme, primaryTextTheme, or accentTextTheme.
  fontFamily: 'AwanZaman',

  /// 9
  ///
  splashFactory: InkSplash.splashFactory,

  /// 10
  /// This is default color of MaterialType.canvas
  /// (Rectangle using default theme canvas color)
  canvasColor: const Color(0xFF022342),

  /// 11
  ///
  shadowColor: const Color(0xffE09E45),

  /// 12
  ///It is the background color of the Scaffold widgets.
  scaffoldBackgroundColor: const Color(0xFFFAFAFA),

  /// 13
  /// It is the default color for BottomAppBar color.
  /// This can be overridden by specifying color in BottomAppBar
  /// e.g. BottomAppBar(color:#color);
  bottomAppBarColor: const Color(0xFF022342),

  /// 14
  /// This is the color of Material when used as a Card
  /// i.e. default color for Card widgets.
  cardColor: const Color(0xaaF5E0C3),

  /// 15
  /// This is color of Dividers and PopMenuDividers also used between ListTiles,
  /// between rows in DataTables and so forth.
  dividerColor: const Color(0xFF334557),

  /// 16
  /// This is a focus color used to indicate that a component has input focus.
  focusColor: const Color(0xFFFBBB33),

  /// 17
  /// The hover color is used to indicate when a pointer is hovering over
  /// a component or widgets.
  hoverColor: const Color(0xFFFBBB33),

  /// 18
  /// The highlight color is used to show if something is selected.
  /// The highlight color is used during ink splash_screen animations or to indicate
  /// an item in a menu is selected.
  highlightColor: const Color(0xFFFBBB33),

  /// 19
  /// The splash_screen color is visible when we tap on ink.
  /// It is the color of ink splashes.
  splashColor: const Color(0xFFFBBB33),

  /// 20
  /// This special object defines the appearance of ink splashes produced by
  /// Inkwell and InkResponse.
  /// This is a much-advanced way to handle ink splashes. We will cover
  /// in any other article.
  // splashFactory: ,

  /// 21
  /// The selectedRowColor is used to highlight selected rows.
  selectedRowColor: Colors.grey,

  /// 22
  /// The color used for widgets that are inactive (but enabled) state.
  /// For example, an unchecked checkbox. Usually contrasted
  /// with the accent color.
  unselectedWidgetColor: Colors.grey.shade400,

  /// 23
  /// The color used for widgets that are inoperative and the user
  /// can’t interact with it regardless of its state
  /// For eg. it is the color of the disabled checkbox
  /// which may be checked or unchecked.
  disabledColor: Colors.grey.shade200,

  /// 24
  /// This provides default configurations of button widgets,
  /// like RaisedButton, FlatButton. We can provide a theme
  /// to all buttons through buttonTheme.
  buttonTheme: const ButtonThemeData(
    hoverColor: Color(0xFFFBBB33),
    focusColor: Color(0xFFFBBB33),
    disabledColor: Color(0xFFFBBB33),
    buttonColor: Color(0xFFFBBB33),
    textTheme: ButtonTextTheme.primary,
  ),

  /// 25
  /// This provides default configurations of ToggleButton widgets.
  /// We can provide a theme to all types of toggle buttons
  /// with toggleButtonsTheme.
  toggleButtonsTheme: const ToggleButtonsThemeData(),

  /// 26
  /// This is the color of the header of a PaginatedDataTable when
  /// there are any selected rows.
  secondaryHeaderColor: Colors.grey,

  /// 27
  /// selectionColor: This is the color of text selections of text fields
  /// such as TextFields.
  /// cursorColor: This is the color of the cursor of Material Styled
  /// text fields such as TextField.
  /// selectionHandleColor: This is the color of the handles used to adjust
  /// what part of the text is currently selected.
  textSelectionTheme: const TextSelectionThemeData(
    selectionColor: Colors.white,
    cursorColor: Colors.white,
    selectionHandleColor: Colors.white,
  ),

  /// 28
  /// This is a color that contrasts with the primary color.
  /// It is used to show the remaining parts of a progress bar.
  backgroundColor: const Color(0xFFFBBB33),

  /// 29
  /// This is the background color of dialog elements.
  dialogBackgroundColor: const Color(0xFF022342),

  /// 30
  /// This is an indicator color of a selected tab in the tab bar.
  indicatorColor: const Color(0xFFFBBB33),

  /// 31
  /// This is the color of hint texts or placeholder text color in TextFields.
  hintColor: Colors.grey,

  /// 32
  /// The color to use for input validation errors e.g. in TextField fields.
  errorColor: Colors.red,

  /// 33
  /// This color is used to highlight the active states of toggleable widgets
  /// like Switch, Radio, and Checkbox.
  toggleableActiveColor: const Color(0xFFFBBB33),

  /// 34
  /// Text with color that contrasts with the card and canvas colors.
  textTheme: const TextTheme(
    /// Extremely large text.
    headline1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 30.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Very, very large text.
    headline2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 26.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Very large text.
    headline3: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 24.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Large text.
    headline4: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for large text in dialogs (e.g., the month and year
    /// in the dialog shown by showDatePicker).
    headline5: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 18.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for the primary text in app bars and dialogs
    /// (e.g., AppBar.title and AlertDialog.title).
    headline6: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for the primary text in lists
    subtitle1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// For medium emphasis text that's a little smaller than subtitle1.
    subtitle2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 12.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for emphasizing text that would otherwise be bodyText2.
    bodyText1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 15.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// The default text style for Material.
    bodyText2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for auxiliary text associated with images.
    caption: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 10.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for text on ElevatedButton, TextButton and OutlinedButton.
    button: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),

    /// The smallest style.
    overline: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 17.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.0,
    ),
  ),

  /// 35
  /// This is a text theme that contrasts with the primary color.
  primaryTextTheme: const TextTheme(
    /// Extremely large text.
    headline1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 30.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Very, very large text.
    headline2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 26.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Very large text.
    headline3: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Large text.
    headline4: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for large text in dialogs (e.g., the month and year
    /// in the dialog shown by showDatePicker).
    headline5: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 18.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for the primary text in app bars and dialogs
    /// (e.g., AppBar.title and AlertDialog.title).
    headline6: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for the primary text in lists
    subtitle1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 14.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// For medium emphasis text that's a little smaller than subtitle1.
    subtitle2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for emphasizing text that would otherwise be bodyText2.
    bodyText1: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 15.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// The default text style for Material.
    bodyText2: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 14.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for auxiliary text associated with images.
    caption: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 10.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// Used for text on ElevatedButton, TextButton and OutlinedButton.
    button: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),

    /// The smallest style.
    overline: TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 17.0,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      height: 1.0,
    ),
  ),

  /// 36
  /// The default InputDecoration values for InputDecorator,
  /// TextField, and TextFormField are based on this theme.
  inputDecorationTheme: InputDecorationTheme(
    labelStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    floatingLabelStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    helperStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    helperMaxLines: 2,
    hintStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Color(0xFF707070),
      height: 1.2,
    ),
    errorStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
      color: Colors.red,
      height: 1.2,
    ),
    errorMaxLines: 2,
    isDense: false,
    contentPadding: const EdgeInsets.all(8.0),
    isCollapsed: false,
    iconColor: const Color(0xFFFBBB33),
    prefixStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    prefixIconColor: const Color(0xFFFBBB33),
    suffixStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    suffixIconColor: const Color(0xFFFBBB33),
    counterStyle: const TextStyle(
      fontFamily: 'AwanZaman',
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      height: 1.2,
    ),
    filled: false,
    fillColor: const Color(0xFF022342),
    focusColor: Colors.white,
    hoverColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.0),
      borderSide: BorderSide(
        color: const Color(0xFFFBBB33).withOpacity(0.2),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.0),
      borderSide: BorderSide(
        color: const Color(0xFFFBBB33).withOpacity(0.5),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.0),
      borderSide: BorderSide(
        color: const Color(0xFFFBBB33).withOpacity(0.2),
      ),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.0),
      borderSide: BorderSide(
        color: const Color(0xFFFBBB33).withOpacity(0.1),
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9.0),
      borderSide: const BorderSide(
        color: Colors.red,
      ),
    ),
  ),

  /// 37
  /// This is an icon theme that contrasts with the card and canvas colors.
  iconTheme: const IconThemeData(color: Color(0xFFFBBB33)),

  /// 38
  /// This is an icon theme that contrasts with the primary Color.
  primaryIconTheme: const IconThemeData(
    color: Color(0xFFFBBB33),
    size: 40,
  ),

  /// 39
  /// The colors and shapes used to render Slider.
  /// This value can be obtained by SliderTheme.of .
  sliderTheme: const SliderThemeData(),

  /// 40
  /// A theme for customizing the size, shape and color of tab bar indicator.
  tabBarTheme: const TabBarTheme(),

  /// 41
  /// cA theme for customizing the visual properties of Tooltips.
  /// This value can be obtained by TooltipTheme.of .
  tooltipTheme: const TooltipThemeData(),

  /// 42
  /// The colors and styles used to render Card.
  /// This value can be obtained by CardTheme.of .
  cardTheme: const CardTheme(),

  /// 43
  /// The colors and styles used to render Chips.
  /// This value can be obtained by ChipTheme.of .
  chipTheme: const ChipThemeData(
      backgroundColor: Color(0xff936F3E),
      disabledColor: Color(0xaaF5E0C3),
      shape: StadiumBorder(),
      brightness: Brightness.light,
      labelPadding: EdgeInsets.all(8),
      labelStyle: TextStyle(color: Colors.white),
      padding: EdgeInsets.all(8),
      secondaryLabelStyle: TextStyle(color: Colors.white),
      secondarySelectedColor: Colors.white38,
      selectedColor: Colors.white),

  /// 44
  /// The platform the material widgets should adapt to target.
  /// This should be used in order to style UI elements according to platform conventions.
// platform: TargetPlatform.android,

  /// 45
  /// This is used to configure hit test size of certain Material widgets.
  materialTapTargetSize: MaterialTapTargetSize.padded,

  /// 46
  /// This is toggle for semi-transparent overlay color on Material
  /// surfaces that is used to indicate elevation for dark themes.
  /// If true then a semi-transparent version of colorScheme.onSurface
  /// will be applied on top of color of Material widgets when their Material.
  /// color is colorScheme.surface.
  /// If false then the surface color will be used unmodified.
  applyElevationOverlayColor: true,

  /// 47
  /// Default MaterialPageRoute transition per TargetPlatform.
  pageTransitionsTheme: const PageTransitionsTheme(),

  /// 48
  /// This is a theme for customizing the color, elevation, brightness,
  /// iconTheme, and textTheme of AppBar.
  appBarTheme: const AppBarTheme(
      color: Color(0xFF022342),
      elevation: 0,
      centerTitle: true,
      toolbarTextStyle: TextStyle(
        fontFamily: 'AwanZaman',
        fontSize: 30.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.4,
      ),
      titleTextStyle: TextStyle(
        fontFamily: 'AwanZaman',
        fontSize: 30.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.4,
      ),
      iconTheme: IconThemeData(
        color: Colors.white,
        size: 30,
      )),

  /// 49
  /// A theme for customizing the shape, elevation, and color of a BottomAppBar.
  bottomAppBarTheme: const BottomAppBarTheme(),

  /// 50
  /// A set of thirteen colors that can be used to configure the
  /// properties of most components.
  colorScheme: ColorScheme(
    /// Theme.of(context).colorScheme.brightness
    brightness: Brightness.light,

    /// Theme.of(context).colorScheme.primary
    primary: const Color(0xFFFBBB33),

    /// Theme.of(context).colorScheme.onPrimary
    onPrimary: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.primaryContainer
    primaryContainer: const Color(0xFF707070),

    /// Theme.of(context).colorScheme.onPrimaryContainer
    onPrimaryContainer: const Color(0xFF707070),

    /// Theme.of(context).colorScheme.secondary
    secondary: const Color(0xFFEA9F00),

    /// Theme.of(context).colorScheme.onSecondary
    onSecondary: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.secondaryContainer
    secondaryContainer: const Color(0xFFEA9F00),

    /// Theme.of(context).colorScheme.onSecondaryContainer
    onSecondaryContainer: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.tertiary
    tertiary: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.onTertiary
    onTertiary: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.tertiaryContainer
    tertiaryContainer: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.onTertiaryContainer
    onTertiaryContainer: const Color(0xFFF9F6EE),

    /// Theme.of(context).colorScheme.error
    error: Colors.red,

    /// Theme.of(context).colorScheme.onError
    onError: Colors.red,

    /// Theme.of(context).colorScheme.errorContainer
    errorContainer: Colors.red,

    /// Theme.of(context).colorScheme.onErrorContainer
    onErrorContainer: Colors.red,

    /// Theme.of(context).colorScheme.background
    background: const Color(0xFFFAFAFA),

    /// Theme.of(context).colorScheme.onBackground
    onBackground: const Color(0xFF022342),

    /// Theme.of(context).colorScheme.surface
    surface: Colors.white.withOpacity(0.5),

    /// Theme.of(context).colorScheme.onSurface
    onSurface: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.surfaceVariant
    surfaceVariant: Colors.white.withOpacity(0.5),

    /// Theme.of(context).colorScheme.onSurfaceVariant
    onSurfaceVariant: Colors.white.withOpacity(0.5),

    /// Theme.of(context).colorScheme.outline
    outline: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.shadow
    shadow: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.inverseSurface
    inverseSurface: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.onInverseSurface
    onInverseSurface: const Color(0xFFFFFFFF),

    /// Theme.of(context).colorScheme.inversePrimary
    inversePrimary: const Color(0xFFFFFFFF),
  ),

  /// 51
  /// A theme for customizing the colors, shape, elevations and behavior of a SnackBar
  snackBarTheme: const SnackBarThemeData(),

  /// 52
  /// A theme for customizing shape of Dialog.
  dialogTheme: const DialogTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    contentTextStyle: TextStyle(color: Colors.white),
    titleTextStyle: TextStyle(color: Colors.white),
  ),

  /// 53
  /// A theme for customizing the shape, elevation, and color of FloatingActionButton.
  floatingActionButtonTheme: const FloatingActionButtonThemeData(),

  /// 54
  /// A theme for customizing the background color, elevation, textStyles,
  /// and iconThemes of a NavigationRail.
  navigationRailTheme: const NavigationRailThemeData(),

  /// 55
  /// A theme for customizing the color, elevation, and shape of a bottom sheet.
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: Color(0xFFFBBB33),
  ),

  /// 56
  /// A theme for customizing the color, shape, elevation, and text style of popup menus.
  popupMenuTheme: const PopupMenuThemeData(),

  /// 57
  /// A theme for customizing the color and textStyles of a MaterialBanner.
  bannerTheme: const MaterialBannerThemeData(),

  /// 58
  /// A theme for customizing the color, thickness, and indents of Dividers, VerticalDividers etc.
  dividerTheme: const DividerThemeData(
    color: Color(0xFF334557),
  ),

  /// 59
  /// A theme for customizing the appearance and layout of ButtonBar widgets.
  buttonBarTheme: const ButtonBarThemeData(),
);

ThemeData darkTheme = ThemeData(
  /// 1
  /// The desired theme
  brightness: Brightness.light,

  /// 2
  /// It defines the visual density of user interface components
  visualDensity: const VisualDensity(vertical: 0.5, horizontal: 0.5),

  ///  3
  ///  It is MaterialColor. That’s why it will contain color shades
  ///  from 50 to 900. PrimarySwatch is used to configure default values
  ///  for several fields including primaryColor, primaryColorBrightness,
  ///  primaryColorLight, primaryColorDark, taggableActiveColor, accentColor,
  ///  colorScheme, secondaryHeaderColor, textSelectionColor,backgroundColor
  ///  and buttonColor
  primarySwatch: const MaterialColor(
    0xFFF5E0C3,
    <int, Color>{
      50: Color(0x1aF5E0C3),
      100: Color(0xa1F5E0C3),
      200: Color(0xaaF5E0C3),
      300: Color(0xafF5E0C3),
      400: Color(0xffF5E0C3),
      500: Color(0xffEDD5B3),
      600: Color(0xffDEC29B),
      700: Color(0xffC9A87C),
      800: Color(0xffB28E5E),
      900: Color(0xff936F3E)
    },
  ),

  /// 4
  /// This is the background color of major parts of the app like toolbars,
  /// tab bars, appbar, and many more.
  primaryColor: const Color(0xFFFBBB33),

  /// 6
  /// This is a lighter version of primaryColor.
  primaryColorLight: const Color(0x1aF5E0C3),

  /// 7
  /// This is a darker version of primaryColor.
  primaryColorDark: const Color(0xff936F3E),

  /// 8
  /// This sets the default fontFamily for any TextStyle.fontFamily that
  /// isn’t set directly in the textTheme, primaryTextTheme, or accentTextTheme.
  fontFamily: 'ROBOTO',

  /// 9
  ///
  splashFactory: InkSplash.splashFactory,

  /// 10
  /// This is default color of MaterialType.canvas
  /// (Rectangle using default theme canvas color)
  canvasColor: const Color(0xffE09E45),

  /// 11
  ///
  shadowColor: const Color(0xffE09E45),

  /// 12
  ///It is the background color of the Scaffold widgets.
  scaffoldBackgroundColor: const Color(0xffB5BFD3),

  /// 13
  /// It is the default color for BottomAppBar color.
  /// This can be overridden by specifying color in BottomAppBar
  /// e.g. BottomAppBar(color:#color);
  bottomAppBarColor: const Color(0xff6D42CE),

  /// 14
  /// This is the color of Material when used as a Card
  /// i.e. default color for Card widgets.
  cardColor: const Color(0xaaF5E0C3),

  /// 15
  /// This is color of Dividers and PopMenuDividers also used between ListTiles,
  /// between rows in DataTables and so forth.
  dividerColor: const Color(0x1f6D42CE),

  /// 16
  /// This is a focus color used to indicate that a component has input focus.
  focusColor: const Color(0xFFFBBB33),

  /// 17
  /// The hover color is used to indicate when a pointer is hovering over
  /// a component or widgets.
  hoverColor: const Color(0xffDEC29B),

  /// 18
  /// The highlight color is used to show if something is selected.
  /// The highlight color is used during ink splash_screen animations or to indicate
  /// an item in a menu is selected.
  highlightColor: const Color(0xff936F3E),

  /// 19
  /// The splash_screen color is visible when we tap on ink.
  /// It is the color of ink splashes.
  splashColor: const Color(0xff457BE0),

  /// 20
  /// This special object defines the appearance of ink splashes produced by
  /// Inkwell and InkResponse.
  /// This is a much-advanced way to handle ink splashes. We will cover
  /// in any other article.
  // splashFactory: ,

  /// 21
  /// The selectedRowColor is used to highlight selected rows.
  selectedRowColor: Colors.grey,

  /// 22
  /// The color used for widgets that are inactive (but enabled) state.
  /// For example, an unchecked checkbox. Usually contrasted
  /// with the accent color.
  unselectedWidgetColor: Colors.grey.shade400,

  /// 23
  /// The color used for widgets that are inoperative and the user
  /// can’t interact with it regardless of its state
  /// For eg. it is the color of the disabled checkbox
  /// which may be checked or unchecked.
  disabledColor: Colors.grey.shade200,

  /// 24
  /// This provides default configurations of button widgets,
  /// like RaisedButton, FlatButton. We can provide a theme
  /// to all buttons through buttonTheme.
  buttonTheme: const ButtonThemeData(),

  /// 25
  /// This provides default configurations of ToggleButton widgets.
  /// We can provide a theme to all types of toggle buttons
  /// with toggleButtonsTheme.
  toggleButtonsTheme: const ToggleButtonsThemeData(),

  /// 26
  /// This is the color of the header of a PaginatedDataTable when
  /// there are any selected rows.
  secondaryHeaderColor: Colors.grey,

  /// 27
  /// selectionColor: This is the color of text selections of text fields
  /// such as TextFields.
  /// cursorColor: This is the color of the cursor of Material Styled
  /// text fields such as TextField.
  /// selectionHandleColor: This is the color of the handles used to adjust
  /// what part of the text is currently selected.
  textSelectionTheme: const TextSelectionThemeData(
    selectionColor: Color(0xffB5BFD3),
    cursorColor: Color(0xff936F3E),
    selectionHandleColor: Color(0xff936F3E),
  ),

  /// 28
  /// This is a color that contrasts with the primary color.
  /// It is used to show the remaining parts of a progress bar.
  backgroundColor: const Color(0xFFFBBB33),

  /// 29
  /// This is the background color of dialog elements.
  dialogBackgroundColor: Colors.white,

  /// 30
  /// This is an indicator color of a selected tab in the tab bar.
  indicatorColor: const Color(0xff457BE0),

  /// 31
  /// This is the color of hint texts or placeholder text color in TextFields.
  hintColor: Colors.grey,

  /// 32
  /// The color to use for input validation errors e.g. in TextField fields.
  errorColor: Colors.red,

  /// 33
  /// This color is used to highlight the active states of toggleable widgets
  /// like Switch, Radio, and Checkbox.
  toggleableActiveColor: const Color(0xff6D42CE),

  /// 34
  /// Text with color that contrasts with the card and canvas colors.
  textTheme: const TextTheme(
    headline5: TextStyle(
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.3),
    headline4: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.3),
    headline3: TextStyle(
        fontSize: 22.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.3),
    headline2: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.4),
    headline1: TextStyle(
        fontSize: 26.0,
        fontWeight: FontWeight.w300,
        color: Colors.white,
        height: 1.4),
    subtitle1: TextStyle(
        fontSize: 17.0,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        height: 1.2),
    headline6: TextStyle(
        fontSize: 17.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.3),
    bodyText2: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        color: Colors.white,
        height: 1.2),
    bodyText1: TextStyle(
        fontSize: 15.0,
        fontWeight: FontWeight.w400,
        color: Colors.white,
        height: 1.3),
    caption: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: Colors.white,
        height: 1.2),
  ),

  /// 35
  /// This is a text theme that contrasts with the primary color.
  primaryTextTheme: const TextTheme(),

  /// 36
  /// The default InputDecoration values for InputDecorator,
  /// TextField, and TextFormField are based on this theme.
  inputDecorationTheme: const InputDecorationTheme(),

  /// 37
  /// This is an icon theme that contrasts with the card and canvas colors.
  iconTheme: const IconThemeData(color: Color(0xFFFBBB33)),

  /// 38
  /// This is an icon theme that contrasts with the primary Color.
  primaryIconTheme: const IconThemeData(),

  /// 39
  /// The colors and shapes used to render Slider.
  /// This value can be obtained by SliderTheme.of .
  sliderTheme: const SliderThemeData(),

  /// 40
  /// A theme for customizing the size, shape and color of tab bar indicator.
  tabBarTheme: const TabBarTheme(),

  /// 41
  /// cA theme for customizing the visual properties of Tooltips.
  /// This value can be obtained by TooltipTheme.of .
  tooltipTheme: const TooltipThemeData(),

  /// 42
  /// The colors and styles used to render Card.
  /// This value can be obtained by CardTheme.of .
  cardTheme: const CardTheme(),

  /// 43
  /// The colors and styles used to render Chips.
  /// This value can be obtained by ChipTheme.of .
  chipTheme: const ChipThemeData(
      backgroundColor: Color(0xff936F3E),
      disabledColor: Color(0xaaF5E0C3),
      shape: StadiumBorder(),
      brightness: Brightness.light,
      labelPadding: EdgeInsets.all(8),
      labelStyle: TextStyle(),
      padding: EdgeInsets.all(8),
      secondaryLabelStyle: TextStyle(),
      secondarySelectedColor: Colors.white38,
      selectedColor: Colors.white),

  /// 44
  /// The platform the material widgets should adapt to target.
  /// This should be used in order to style UI elements according to platform conventions.
  platform: TargetPlatform.android,

  /// 45
  /// This is used to configure hit test size of certain Material widgets.
  materialTapTargetSize: MaterialTapTargetSize.padded,

  /// 46
  /// This is toggle for semi-transparent overlay color on Material
  /// surfaces that is used to indicate elevation for dark themes.
  /// If true then a semi-transparent version of colorScheme.onSurface
  /// will be applied on top of color of Material widgets when their Material.
  /// color is colorScheme.surface.
  /// If false then the surface color will be used unmodified.
  applyElevationOverlayColor: true,

  /// 47
  /// Default MaterialPageRoute transition per TargetPlatform.
  pageTransitionsTheme: const PageTransitionsTheme(),

  /// 48
  /// This is a theme for customizing the color, elevation, brightness,
  /// iconTheme, and textTheme of AppBar.
  appBarTheme: const AppBarTheme(),

  /// 49
  /// A theme for customizing the shape, elevation, and color of a BottomAppBar.
  bottomAppBarTheme: const BottomAppBarTheme(),

  /// 50
  /// A set of thirteen colors that can be used to configure the
  /// properties of most components.
  colorScheme: const ColorScheme(
    primary: Color(0xffEDD5B3),
    secondary: Color(0xffC9A87C),
    brightness: Brightness.light,
    background: Color(0xffB5BFD3),
    error: Colors.red,
    onBackground: Color(0xffB5BFD3),
    onError: Colors.red,
    onPrimary: Color(0xffEDD5B3),
    onSecondary: Color(0xffC9A87C),
    onSurface: Color(0xff457BE0),
    surface: Color(0xff457BE0),
  ),

  /// 51
  /// A theme for customizing the colors, shape, elevations and behavior of a SnackBar
  snackBarTheme: const SnackBarThemeData(),

  /// 52
  /// A theme for customizing shape of Dialog.
  dialogTheme: const DialogTheme(),

  /// 53
  /// A theme for customizing the shape, elevation, and color of FloatingActionButton.
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    elevation: 0,
    foregroundColor: Color(0xFFFBBB33),
  ),

  /// 54
  /// A theme for customizing the background color, elevation, textStyles,
  /// and iconThemes of a NavigationRail.
  navigationRailTheme: const NavigationRailThemeData(),

  /// 55
  /// A theme for customizing the color, elevation, and shape of a bottom sheet.
  bottomSheetTheme: const BottomSheetThemeData(),

  /// 56
  /// A theme for customizing the color, shape, elevation, and text style of popup menus.
  popupMenuTheme: const PopupMenuThemeData(),

  /// 57
  /// A theme for customizing the color and textStyles of a MaterialBanner.
  bannerTheme: const MaterialBannerThemeData(),

  /// 58
  /// A theme for customizing the color, thickness, and indents of Dividers, VerticalDividers etc.
  dividerTheme: const DividerThemeData(),

  /// 59
  /// A theme for customizing the appearance and layout of ButtonBar widgets.
  buttonBarTheme: const ButtonBarThemeData(),
);
