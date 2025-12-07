import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/login.bloc.dart';
import 'package:mapharma/bloc/passwordvisibility.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/pages/homepages/Homepage.dart';
import 'package:mapharma/pages/authpages/registerPage.dart';
import 'package:mapharma/pages/homepages/basecheckconnexion.dart';
import 'package:mapharma/tools/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:mapharma/tools/eclipse.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with NetworkAwareState{
  final _formKey = GlobalKey<FormState>();
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginPasswordController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: thirdColor,
      body: SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipPath(
                clipper: BottomCurveClipper(),
                child: Image.asset(
                  "assets/images/login.jpg",
                  fit: BoxFit.cover,
                  width: MediaQuery.of(context).size.width,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 40),
                child: SizedBox(
                  child: Image.asset("assets/images/logo_pur.png", 
                    fit: BoxFit.fitHeight,
                    height: 60, 
                  ),
                ),
              ),
              Container(
                    padding: const EdgeInsets.only(left: 40),
                    child: const Text(
                          "Connexion",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Gendy',
                            color: fourthColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 40),
                    child: const Text(
                          "Heureux de vous revoir",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'GTWalsheimProLight',
                            color: fourthColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                ),
                Container(
                  padding: const EdgeInsets.only(top: 32, left: 40),
                    child:  Column(
                      children: [
                        Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                Padding(
                                  padding:const EdgeInsets.only(right: 40, bottom: 7),
                                  child: TextFormField(
                                    controller: loginEmailController,
                                    keyboardType: TextInputType.emailAddress,
                                    style: const TextStyle(
                                      color: fourthColor,
                                    ),
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xFFF2F2F2),
                                      border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                      labelText: 'Email',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Entrer votre Email';
                                      }
                                      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                                      if (!emailRegex.hasMatch(value)) {
                                        return 'Entrer un Email Valide';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
                                  builder: (context, state){
                                    if(state is PasswordNotVisibleState || state is PasswordVisibilityInitialState){
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 40, top: 8),
                                        child: TextFormField(
                                          obscureText: state.visibily,
                                          style: const TextStyle(
                                            color: fourthColor,
                                          ),
                                          controller: loginPasswordController,
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: const Color(0xFFF2F2F2),
                                            border: const OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                            labelText: 'Mot de passe',
                                            suffixIcon: IconButton(
                                              icon: const Icon(
                                                CupertinoIcons.eye_fill,
                                                color: Colors.grey,
                                              ),
                                              onPressed: () {
                                                context.read<PasswordVisibilityBloc>().add(PasswordVisibleEvent());
                                              },
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'Entrer Mot de Passe';
                                            }
                                            if (value.length <= 8) {
                                              return 'Le mot de passe doit contenir au moins 8 caractères';
                                            }
                                            return null;
                                          },
                                        ),
                                      );
                                    }
                                    else if(state is PasswordVisibleState){
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 40, top: 8),
                                        child: TextFormField(
                                          obscureText: state.visibily,
                                          style: const TextStyle(
                                            color: fourthColor,
                                          ),
                                          controller: loginPasswordController,
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: const Color(0xFFF2F2F2),
                                            border: const OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                            labelText: 'Mot de passe',
                                            suffixIcon: IconButton(
                                              icon: const Icon(
                                                CupertinoIcons.eye_slash_fill,
                                                color: Colors.grey,
                                              ),
                                              onPressed: () {
                                                context.read<PasswordVisibilityBloc>().add(PasswordNotVisibleEvent());
                                              },
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'Entrer Mot de Passe';
                                            }
                                            if (value.length < 8) {
                                              return 'Le mot de passe doit contenir au moins 8 caractères';
                                            }
                                            return null;
                                          },
                                        ),
                                      );

                                    }
                                    else{
                                      return Container();
                                    }
                                  },
                                ),
                              ],)
                        ),
                        
                      ],
                    ),
                ),
                Container(
                  padding:const  EdgeInsets.only(top: 20,left: 40,),
                  child: TextButton(
                    onPressed: () {
                      
                    },
                    child: const Text(
                      "Mot de passe oublié?",
                      style: TextStyle(
                        fontFamily: "GTWalsheimProCondensedLight",
                        color: primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: primaryColor,
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                    top: 20,
                    left: 40,
                    right: 40,
                  ),
                  child: ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()){
                              final bloc = context.read<LoginBloc>();
                                if (await hasConnection()) {
                                  if (!mounted) return;
                                  bloc.add(SendLoginRequest(
                                    email: loginEmailController.text,
                                    password: loginPasswordController.text,
                                  ));
                                }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Formulaire Invalide'),
                                  backgroundColor: Colors.red,
                                  duration: Durations.long4 ,
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16), // Bord arrondi
                            ),
                          ),
                          child: Center(
                              child: BlocBuilder<LoginBloc, LoginState>(
                                builder:(context, state) {
                                  if(state is LoginLoadingState){
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const CircularProgressIndicator(
                                          color: fourthColor,
                                        ),
                                    );
                                  }

                                  if(state is LoginSuccessState ){
                                    print("etat success");
                                    String token_recu="";
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.login.message.isNotEmpty
                                              ? state.login.message
                                              : 'Succès'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    });
                                    //j'enregistre ici le token sur le telephone pour le stocker localement
                                    state.login.accessToken.isNotEmpty ? token_recu =state.login.accessToken : token_recu="";
                                    if(token_recu.isNotEmpty && token_recu!=""){
                                        storage.write(key: 'access_token', value: token_recu);

                                        // Stocker la date/heure actuelle au format ISO8601
                                        String now = DateTime.now().toIso8601String();
                                        print(now);
                                        storage.write(key: 'token_saved_at', value: now);
                                    }
                                    final navi=Navigator.of(context);
                                    // Délai avant la navigation pour laisser le temps au SnackBar de s'afficher
                                    Future.delayed(const Duration(seconds: 1), () {
                                      if (!mounted) return;
                                      navi.pushReplacement(
                                        MaterialPageRoute(builder: (context) => const Homepage()),
                                      );
                                    });

                                    print("on navigue vers la home page");
                                  
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                    
                                  }

                                  if(state is LoginErrorState){
                                    print("etat error");
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    });
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                  }
                                  
                                  if (state is LoginInitialState){
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                  }

                                  return Container();

                                },
                              ),
                            ),
                        ),
                ),
                Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          child: const Text(
                            "Se connecter avec",
                            style: TextStyle(
                              color: Color(0xFF757575),
                              fontFamily: 'GTWalsheimProCondensedLight',
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.only(top: 10, right: 3),
                              child: ElevatedButton(
                                onPressed: (){

                                }, 
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: thirdColor,
                                  elevation: 0,
                                  padding: EdgeInsets.zero,  // Supprime le padding par défaut
                                  minimumSize: Size.zero,  // Évite que le bouton ait une taille minimale par défaut
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Image.asset("assets/images/google-icon.png", height: 48,),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(top: 10, left: 3),
                              child: ElevatedButton(
                                onPressed: (){

                                },  
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: thirdColor,
                                  elevation: 0,
                                  padding: EdgeInsets.zero,  // Supprime le padding par défaut
                                  minimumSize: Size.zero,  // Évite que le bouton ait une taille minimale par défaut
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Image.asset("assets/images/facebook-icon.png", height: 48,),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ), 
                Container(
                  padding: const EdgeInsets.only(top: 15,left: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text(
                        "Pas de Compte?",
                        style: TextStyle(
                          fontFamily: "GTWalsheimProCondensedLight",
                          color: Colors.black,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Registerpage(),));
                        },
                        child: const Text(
                          "S'inscrire",
                          style: TextStyle(
                            fontFamily: "GTWalsheimProCondensedLight",
                            color: primaryColor,
                            decoration: TextDecoration.underline,
                            decorationColor: primaryColor,  // Couleur du souligné
                            decorationThickness: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
            ],
          ),
      ),
    );
  }
}