import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/view/view.dart';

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
      case '/radioWizardScreen':
        return MaterialPageRoute(
          builder: (_) => const RadioWizardScreen(),
        );
      case '/narrationsRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const NarrationsRadioScreen(),
        );
      case '/rwNarrationsDatesAndQuantitiesScreen':
        return MaterialPageRoute(
          builder: (_) => const RWNarrationsDatesAndQuantitiesScreen(),
        );
      case '/hostingRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const HostingRadioScreen(),
        );
      case '/rwHostingProgramsScreen':
        return MaterialPageRoute(
          builder: (_) => const RWHostingProgramsScreen(),
        );
      case '/quickNewsRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const QuickNewsRadioScreen(),
        );
      case '/rwQuickNewsProgramsScreen':
        return MaterialPageRoute(
          builder: (_) => const RWQuickNewsProgramsScreen(),
        );
      case '/sponsorshipRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const SponsorshipRadioScreen(),
        );
      case '/rwSponsorshipProgramsScreen':
        return MaterialPageRoute(
          builder: (_) => const RWSponsorshipProgramsScreen(),
        );
      case '/tvRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const TvRadioScreen(),
        );
      case '/recordingRadioScreen':
        return MaterialPageRoute(
          builder: (_) => const RecordingRadioScreen(),
        );
      case '/outdoorStreamingScreen':
        return MaterialPageRoute(
          builder: (_) => const OutdoorStreamingScreen(),
        );
      case '/tvWizardScreen':
        return MaterialPageRoute(
          builder: (_) => const TvWizardScreen(),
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
