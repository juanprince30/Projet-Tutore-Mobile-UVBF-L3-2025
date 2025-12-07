import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/acceuil.bloc.dart';
import 'package:mapharma/bloc/refresh.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/model/cart.mOdel.dart';
import 'package:mapharma/pages/homepages/accueilpage.dart';
import 'package:mapharma/pages/homepages/basecheckconnexion.dart';
import 'package:mapharma/pages/homepages/reservationpage.dart';
import 'package:mapharma/pages/homepages/payerpage.dart';
import 'package:mapharma/pages/homepages/pharmacypage.dart';
import 'package:mapharma/pages/homepages/reservationpage_vide.dart';
import 'package:mapharma/pages/onboardingpages/onboarding.dart';
import 'package:mapharma/tools/color.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage>  with NetworkAwareState{
  List<Cart> cart=[];
  int pageIndex = 0;
  bool hasReservation = false;
  final PageController _pageController = PageController();
  
  Future<String?> get_token()async{
    String? accessToken = await storage.read(key: 'access_token');
    return accessToken;
  }

  void _checkAndRefreshTokenIfNeeded() async {
    if (await hasConnection()) {
      if (!mounted) return;
      String? accessToken = await storage.read(key: 'access_token');
      String? tokenSavedAt = await storage.read(key: 'token_saved_at');

      if (accessToken == null || accessToken.isEmpty || tokenSavedAt == null) {
        return;
      }

      DateTime savedDate = DateTime.parse(tokenSavedAt);
      Duration difference = DateTime.now().difference(savedDate);

      if (difference.inMinutes >= 60) {
        if (!mounted) return;
        context.read<RefreshBloc>().add(SendRefreshRequest(accessToken: accessToken));
      } else {
        // Le token est encore valide => on lance directement la seconde fonction
        _loadAccessToken();
      }
                                  
    }
  
}



  void onPageChanged(int index) {
    setState(() {
      pageIndex = index;
    });
  }

  void onBottomNavTapped(int index) {
    setState(() {
      pageIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

 @override
  void initState() {
    super.initState(); // toujours appeler super.initState()
    _checkAndRefreshTokenIfNeeded();
  }

  void _loadAccessToken() async {
    String? accessToken = await get_token();
    if (!mounted) return;
    context.read<AcceuilBloc>().add(SendAcceuilRequest(token: accessToken));
  }

  @override
  Widget build(BuildContext context) {
    final navi=Navigator.of(context);
    return MultiBlocListener(
      listeners: [
          BlocListener<RefreshBloc, RefreshState>(
            listener: (context, state) async {
              if (state is RefreshSuccessState) {
                // Nouveau token reçu
                await storage.write(key: 'access_token', value: state.refresh.accessToken);
                await storage.write(key: 'token_saved_at', value: DateTime.now().toIso8601String());
          
                _loadAccessToken();
              }
          
              if (state is RefreshErrorState) {
                
                if (!mounted) return;
                navi.pushReplacement(
                  MaterialPageRoute(builder: (context) => const Onboarding()),
                );
              }
            },
          ),
          BlocListener<AcceuilBloc, AcceuilState>(
            listener: (context, state) {
              if (state is AcceuilSuccessState) {
                if (state.reservation.isEmpty) {
                  setState(() {
                    hasReservation = false;
                  });
                } else {
                  setState(() {
                    hasReservation = true;
                  });
                }
              }
            },
          ),
        
      ],
        
        
        child: SafeArea(
          child: Scaffold(
            backgroundColor: fifthColor,
            body: PageView(
              controller: _pageController,
              onPageChanged: onPageChanged,
              children: [
                Accueilpage(),
                Pharmacypage(),
                hasReservation ? const Reservationpage() : const ReservationpageVide(),
                Payerpage(),
              ],
            ),
            bottomNavigationBar: BottomAppBar(
              notchMargin: 5,
              shape: const CircularNotchedRectangle(),
              color: thirdColor,
              child: SizedBox(
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    MaterialButton(
                      minWidth: 30,
                      onPressed: () {
                        onBottomNavTapped(0);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.home,
                            size: 28,
                            color: pageIndex == 0 ? primaryColor : Colors.grey,
                          ),
                          Text(
                            'Accueil',
                            style: TextStyle(
                              color: pageIndex == 0 ? primaryColor : Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    MaterialButton(
                      minWidth: 30,
                      onPressed: () {
                        onBottomNavTapped(1);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search,
                            size: 28,
                            color: pageIndex == 1 ? primaryColor : Colors.grey,
                          ),
                          Text(
                            'Pharmacies',
                            style: TextStyle(
                              color: pageIndex == 1 ? primaryColor : Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    MaterialButton(
                      minWidth: 30,
                      onPressed: () {
                        onBottomNavTapped(2);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.confirmation_number,
                            size: 28,
                            color: pageIndex == 2 ? primaryColor : Colors.grey,
                          ),
                          Text(
                            'Historiques',
                            style: TextStyle(
                              color: pageIndex == 2 ? primaryColor : Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    MaterialButton(
                      minWidth: 30,
                      onPressed: () {
                        onBottomNavTapped(3);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_cart,
                            size: 28,
                            color: pageIndex == 3 ? primaryColor : Colors.grey,
                          ),
                          Text(
                            'Achats',
                            style: TextStyle(
                              color: pageIndex == 3 ? primaryColor : Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
  }
}
