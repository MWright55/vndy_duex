import 'dart:ui';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

//import 'package:flutter_dotenv/flutter_dotenv.dart';
//import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vndy_duex/screens/authenticate/vndy_forgot.dart';
import 'package:vndy_duex/screens/authenticate/vndy_login.dart';
import 'package:vndy_duex/screens/authenticate/vndy_signup.dart';
import 'package:vndy_duex/screens/delete_account_screen.dart';
import 'package:vndy_duex/screens/edit_product_screen.dart';
import 'package:vndy_duex/screens/edit_product_screen_OG.dart';
import 'package:vndy_duex/screens/faq_screen.dart';

//import 'package:vndy_duex/screens/delete_account_screen.dart';
//import 'package:vndy_duex/screens/faq_screen.dart';
import 'package:vndy_duex/screens/no_internet.dart';
import 'package:vndy_duex/screens/product_checkout_screen.dart';

//import 'package:vndy_duex/screens/review_purchase_screen.dart';
import 'package:vndy_duex/screens/purchased_products_screen.dart';
import 'package:vndy_duex/screens/review_purchase_screen.dart';
import 'package:vndy_duex/screens/search_products_screen.dart';

//import 'package:vndy_duex/screens/vndy_postImage.dart';
import 'package:vndy_duex/wrapper/wrapper.dart';
import "package:provider/provider.dart";
import 'package:vndy_duex/services/auth.dart';
import 'package:vndy_duex/wrapper/wrapper.dart';
import 'package:vndy_duex/wrapper/wrapper.dart';
import 'firebase_options.dart';
import 'home/home.dart';
import 'home/homeUser.dart';
import 'models/user.dart';
import 'package:vndy_duex/screens/product_detail_screen.dart';
import 'package:vndy_duex/providers/products_provider.dart';
import 'package:vndy_duex/providers/shippments_provider.dart';
import 'package:vndy_duex/providers/orders.dart';
import 'package:vndy_duex/providers/connectivity.dart';
import 'package:vndy_duex/screens/user_products_screen.dart';

//import 'package:vndy_duex/screens/edit_product_screen.dart';
//import 'package:vndy_duex/screens/product_checkout_screen.dart';
import 'package:vndy_duex/screens/vndy_feed.dart';
import 'package:vndy_duex/screens/profile_screen.dart';

//import 'package:new_version_plus/new_version_plus.dart';
import 'package:vndy_duex/providers/resources.dart' as Resources;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  print('📦 Firebase apps: ${Firebase.apps}');
  print('🌐 Firebase DB URL: ${FirebaseDatabase.instance.databaseURL}');

  await dotenv.load(fileName: "assets/.env");

  // if (kIsWeb)
  //   await Firebase.initializeApp(
  //     options: FirebaseOptions(apiKey: Resources.FB_API_KEY, appId: Resources.FB_APP_ID, messagingSenderId: '', projectId: Resources.FB_PROJECT_ID, databaseURL: Resources.FB_DB_URL),
  //   );
  // else
  //   await Firebase.initializeApp();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  //

  ///Update for user in .env
  //Stripe.publishableKey = 'pk_test_51IN2IzCOjsikW1onkwL3obNwntKNNuXe7YbIaEFRCd1Pf2xytb1zSK284sOsyST18WeEnj63QzwIFuWnaQD396US004mW2vVqP';

  Stripe.publishableKey = dotenv.env['STRIPE_PUB']!;

  Stripe.merchantIdentifier = 'VNDY Test Application';
  await Stripe.instance.applySettings();

  runApp(MyApp());
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    // etc.
  };
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Shippments()),
        ChangeNotifierProvider(create: (_) => Orders()),
        ChangeNotifierProvider(create: (_) => Products()),
        ChangeNotifierProvider(create: (_) => User(uid: '')),
        ChangeNotifierProvider(create: (_) => ConnectivityProvider()),
      ],
      //return ChangeNotifierProvider.value(
      // create: (ctx) => Products(),
      //value: Products(),
      //child: StreamProvider<User?>.value(
      //child: StreamProvider<User>.value(
      //value: AuthService().user,
      //initialData: null,
      child: MaterialApp(
        scrollBehavior: MyCustomScrollBehavior(),
        title: 'VNDY',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: GoogleFonts.bebasNeue().fontFamily,
          colorScheme: ColorScheme(
            brightness: Brightness.light,
            primary: Colors.black,
            onPrimary: Colors.white,
            secondary: Colors.white,
            onSecondary: Colors.black,
            error: Colors.red,
            onError: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
            tertiary: Colors.deepOrange,
          ),
        ),

        debugShowCheckedModeBanner: false,
        //* Login Options **//
        home: Wrapper(),
        //home: VndyLogin(),
        //home: Home(),
        //home: HomeUser(),
        //* Login Options **//
        routes: {
          VndyLogin.id: (context) => VndyLogin(),
          VndySignup.id: (context) => VndySignup(),
          VndyForgot.id: (context) => VndyForgot(),
          ProductDetailScreen.routeName: (context) => ProductDetailScreen(),
          UserProductsScreen.routeName: (context) => UserProductsScreen(),
          EditProductScreen.routeName: (context) => EditProductScreen(),
          //EditProductScreenOG.routeName: (context) => EditProductScreenOG(),
          //VndyPostImageScreen.routeName: (context) => VndyPostImageScreen(),
          ProductCheckoutScreen.routeName: (context) => ProductCheckoutScreen(),
          PurchasedProductsScreen.routeName: (context) => PurchasedProductsScreen(),
          SearchProductsScreen.routeName: (context) => SearchProductsScreen(),
          VndyFeed.routeName: (context) => VndyFeed(),
          ReviewPurchaseScreen.routeName: (context) => ReviewPurchaseScreen(),
          ProfileScreen.routeName: (context) => ProfileScreen(),
          FAQScreen.routeName: (context) => FAQScreen(),
          NoInternetScreen.routeName: (context) => NoInternetScreen(),
          DeleteAccountScreen.routeName: (context) => DeleteAccountScreen(),
        },
      ),
    );
    //  );
  }
}
