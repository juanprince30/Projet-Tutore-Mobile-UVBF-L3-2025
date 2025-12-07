import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/bloc/cart.bloc.dart';
import 'package:mapharma/bloc/checkboxchecked.bloc.dart';
import 'package:mapharma/bloc/deconnexion.bloc.dart';
import 'package:mapharma/bloc/login.bloc.dart';
import 'package:mapharma/bloc/passwordcomparaison.bloc.dart';
import 'package:mapharma/bloc/passwordconfirmationvisibility.bloc.dart';
import 'package:mapharma/bloc/passwordvisibility.bloc.dart';
import 'package:mapharma/bloc/rechercherphoto.bloc.dart';
import 'package:mapharma/bloc/refresh.bloc.dart';
import 'package:mapharma/bloc/register.bloc.dart';
import 'package:mapharma/bloc/reservation.boc.dart';
import 'package:mapharma/pages/splashcreen.dart';
import 'package:mapharma/tools/color.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';


final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
late FlutterSecureStorage storage;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  storage = FlutterSecureStorage();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp, // Verrouille en portrait haut
  ]).then((_) {
    runApp(const RootApp());
  });
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=> LoginBloc()),
        BlocProvider(create: (context)=> RegisterBloc()),
        BlocProvider(create: (context)=> PasswordVisibilityBloc()),
        BlocProvider(create: (context)=> CheckboxCheckedBloc()),
        BlocProvider(create: (context)=> PasswordComparaisonBloc()),
        BlocProvider(create: (context)=> PasswordConfirmationVisibilityBloc()),
        BlocProvider(create: (context)=> AcceuilBloc()),
        BlocProvider(create: (context)=> RefreshBloc()),
        BlocProvider(create: (context)=> RechercherPhotoBloc()),
        BlocProvider(create: (context)=> DeconnexionBloc()),
        BlocProvider(create: (context)=> CartBloc()),
        BlocProvider(create: (context)=> ReservationBloc()),
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      title: 'Ma pharma',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      home: const SplashScreen(),
    );
  }
}
