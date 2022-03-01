import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/view/auth_screens/forget_password/bloc/forget_password_bloc.dart';
import 'src/view/auth_screens/forget_password/widgets/forget_password_screen.dart';
import 'src/view/auth_screens/register/bloc/register_bloc.dart';
import 'src/view/auth_screens/register/widgets/register_screen.dart';
import 'src/view/auth_screens/reset_password/bloc/reset_password_bloc.dart';
import 'src/view/auth_screens/reset_password/widgets/reset_password_screen.dart';
import 'src/view/auth_screens/sign_in/bloc/sign_in_bloc.dart';
import 'src/view/auth_screens/sign_in/widgets/sign_in_screen.dart';
import 'src/view/auth_screens/verification/bloc/verification_bloc.dart';
import 'src/view/auth_screens/verification/widgets/verification_screen.dart';
import 'src/view/categories_screen/widgets/categories_screen.dart';
import 'src/view/drawer_screens/about_us_screen/widgets/about_us_screen.dart';
import 'src/view/drawer_screens/advertising_plan_screen/widgets/advertising_plan_screen.dart';
import 'src/view/drawer_screens/notifications_screen/widgets/notifications_screen.dart';
import 'src/view/drawer_screens/settings_screen/bloc/settings_bloc.dart';
import 'src/view/drawer_screens/settings_screen/widgets/settings_screen.dart';
import 'src/view/drawer_screens/usage_policy_screen/widgets/usage_policy_screen.dart';
import 'src/view/home_page/bloc/home_page_bloc.dart';
import 'src/view/home_page/orders_screen/order_details_screen/widgets/order_details_screen.dart';
import 'src/view/home_page/widgets/home_page.dart';
import 'src/view/indoor_wizard/bloc/indoor_wizard_bloc.dart';
import 'src/view/indoor_wizard/widgets/indoor_wizard_screen.dart';
import 'src/view/indoor_wizard/widgets/idw_campaign_places_screen.dart';
import 'src/view/indoor_wizard/widgets/idw_campaign_items_screen.dart';
import 'src/view/offers_screen/widgets/offers_screen.dart';
import 'src/view/outdoor_wizard/grid_outdoor_wizard/bloc/grid_outdoor_wizard_bloc.dart';
import 'src/view/outdoor_wizard/grid_outdoor_wizard/widgets/godw_campaign_date_screen.dart';
import 'src/view/outdoor_wizard/grid_outdoor_wizard/widgets/godw_campaign_items_screen.dart';
import 'src/view/outdoor_wizard/grid_outdoor_wizard/widgets/godw_campaign_places_Screen.dart';
import 'src/view/outdoor_wizard/one_ad_outdoor_wizard/bloc/one_ad_outdoor_wizard_bloc.dart';
import 'src/view/outdoor_wizard/one_ad_outdoor_wizard/widgets/oaodw_campaign_date_screen.dart';
import 'src/view/outdoor_wizard/one_ad_outdoor_wizard/widgets/oaodw_campaign_items_screen.dart';
import 'src/view/outdoor_wizard/one_ad_outdoor_wizard/widgets/oaodw_campaign_places_screen.dart';
import 'src/view/outdoor_wizard/one_ad_outdoor_wizard/widgets/oaodw_review_screen.dart';
import 'src/view/outdoor_wizard/widgets/outdoor_wizard_screen.dart';
import 'src/view/splash_screen/bloc/splash_screen_bloc.dart';
import 'src/view/splash_screen/widgets/splash_screen.dart';

class AppRouter {
  ///splash_screen
  final _splashScreenBloc = SplashScreenBloc();

  ///auth

  final _registerBloc = RegisterBloc();
  final _signInBloc = SignInBloc();
  final _verificationBloc = VerificationBloc();
  final _forgetPasswordBloc = ForgetPasswordBloc();
  final _resetPasswordBloc = ResetPasswordBloc();

  /// homePage
  final _homePageBloc = HomePageBloc();

  /// settingsScreen
  final _settingsScreenBloc = SettingsBloc();

  /// GODWCampaignDateScreen
  final _gridOutdoorWizardBloc = GridOutdoorWizardBloc();

  /// OAODWCampaignDateScreen
  final _oneAdOutdoorWizardBloc = OneAdOutdoorWizardBloc();

  /// IDWCampaignDateScreen
  final _indoorWizardBloc = IndoorWizardBloc();

  Route onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case '/':
        // case '/splashScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _splashScreenBloc,
            child: const SplashScreen(),
          ),
        );
      case '/register':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _registerBloc,
            child: const RegisterScreen(),
          ),
        );
      case '/signIn':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _signInBloc,
            child: const SignInScreen(),
          ),
        );
      case '/verification':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _verificationBloc,
            child: const VerificationScreen(),
          ),
        );
      case '/forgetPassword':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _forgetPasswordBloc,
            child: const ForgetPasswordScreen(),
          ),
        );
      case '/resetPassword':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _resetPasswordBloc,
            child: const ResetPasswordScreen(),
          ),
        );
      case '/homePage':
        // case '/':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _homePageBloc,
            child: HomePage(),
          ),
        );
      case '/advertisingPlanScreen':
        return MaterialPageRoute(
          builder: (_) => const AdvertisingPlanScreen(),
        );
      case '/notificationsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _homePageBloc,
            child: const NotificationsScreen(),
          ),
        );
      case '/settingsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _settingsScreenBloc,
            child: const SettingsScreen(),
          ),
        );
      case '/aboutUsScreen':
        return MaterialPageRoute(
          builder: (_) => const AboutUsScreen(),
        );
      case '/usagePolicyScreen':
        return MaterialPageRoute(
          builder: (_) => const UsagePolicyScreen(),
        );
      case '/orderDetailsScreen':
        return MaterialPageRoute(
          builder: (_) => OrderDetailsScreen(
            orderNumber: args as int,
          ),
        );
      case '/offersScreen':
        return MaterialPageRoute(
          builder: (_) => const OffersScreen(),
        );
      case '/categoriesScreen':
        return MaterialPageRoute(
          builder: (_) => const CategoriesScreen(),
        );
      case '/outdoorWizardScreen':
        return MaterialPageRoute(
          builder: (_) => const OutdoorWizardScreen(),
        );
      case '/godwCampaignDateScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _gridOutdoorWizardBloc,
            child: const GODWCampaignDateScreen(),
          ),
        );
      case '/godwCampaignPlacesScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _gridOutdoorWizardBloc,
            child: const GODWCampaignPlacesScreen(),
          ),
        );
      case '/godwCampaignItemsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _gridOutdoorWizardBloc,
            child: const GODWCampaignItemsScreen(),
          ),
        );
      case '/oaodwCampaignDateScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _oneAdOutdoorWizardBloc,
            child: const OAODWCampaignDateScreen(),
          ),
        );
      case '/oaodwCampaignPlacesScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _oneAdOutdoorWizardBloc,
            child: const OAODWCampaignPlacesScreen(),
          ),
        );
      case '/oaodwCampaignItemsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _oneAdOutdoorWizardBloc,
            child: const OAODWCampaignItemsScreen(),
          ),
        );
      case '/oaodwReviewScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _oneAdOutdoorWizardBloc,
            child: const OAODWReviewScreen(),
          ),
        );
      case '/indoorWizardScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _indoorWizardBloc,
            child: const IndoorWizardScreen(),
          ),
        );
      case '/idwCampaignPlacesScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _indoorWizardBloc,
            child: const IDWCampaignPlacesScreen(),
          ),
        );
      case '/idwCampaignItemsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _indoorWizardBloc,
            child: const IDWCampaignItemsScreen(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: SafeArea(
              child: Center(
                child: Text('Route Error'),
              ),
            ),
          ),
        );
    }
  }

  void dispose() {
    _splashScreenBloc.close();
    _registerBloc.close();
    _signInBloc.close();
    _verificationBloc.close();
    _forgetPasswordBloc.close();
    _resetPasswordBloc.close();
    _settingsScreenBloc.close();
    _gridOutdoorWizardBloc.close();
  }
}
