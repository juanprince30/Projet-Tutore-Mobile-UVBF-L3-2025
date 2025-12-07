import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapharma/bloc/checkboxchecked.bloc.dart';
import 'package:mapharma/bloc/passwordcomparaison.bloc.dart';
import 'package:mapharma/bloc/passwordconfirmationvisibility.bloc.dart';
import 'package:mapharma/bloc/passwordvisibility.bloc.dart';
import 'package:mapharma/bloc/register.bloc.dart';
import 'package:mapharma/main.dart';
import 'package:mapharma/pages/homepages/Homepage.dart';
import 'package:mapharma/pages/authpages/loginpage.dart';
import 'package:mapharma/pages/homepages/basecheckconnexion.dart';
import 'package:mapharma/tools/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:mapharma/tools/eclipse.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> with NetworkAwareState {
  final _formKey = GlobalKey<FormState>();
  TextEditingController registerEmailController = TextEditingController();
  TextEditingController registerPrenomController=TextEditingController();
  TextEditingController registerPasswordController = TextEditingController();
  TextEditingController registerPasswordConfirmController = TextEditingController();
  TextEditingController registerNameController= TextEditingController();
  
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
                          "Inscription",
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
                                  padding: const EdgeInsets.only(right: 40, bottom: 7),
                                  child: TextFormField(
                                    controller: registerNameController,
                                    style: const TextStyle(
                                      color: fourthColor,
                                    ),
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xFFF2F2F2),
                                      border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                      labelText: 'Nom',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Entrer votre Nom';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40, bottom: 7),
                                  child: TextFormField(
                                    controller: registerPrenomController,
                                    style: const TextStyle(
                                      color: fourthColor,
                                    ),
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xFFF2F2F2),
                                      border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                      labelText: 'Prenom',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Entrer votre Prenom';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 40, bottom: 7),
                                  child: TextFormField(
                                    controller: registerEmailController,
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
                                        padding: const EdgeInsets.only(right: 40, top: 8,  bottom: 7),
                                        child: TextFormField(
                                          obscureText: state.visibily,
                                          style: const TextStyle(
                                            color: fourthColor,
                                          ),
                                          controller: registerPasswordController,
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
                                        padding: const EdgeInsets.only(right: 40, top: 8,  bottom: 7),
                                        child: TextFormField(
                                          obscureText: state.visibily,
                                          style: const TextStyle(
                                            color: fourthColor,
                                          ),
                                          controller: registerPasswordController,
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
                                  }
                                ),
                                BlocBuilder<PasswordConfirmationVisibilityBloc, PasswordConfirmationVisibilityState>(
                                  builder: (context, state){
                                    if(state is PasswordConfirmationNotVisibleState || state is PasswordConfirmationVisibilityInitialState){
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 40, top: 8),
                                        child: BlocBuilder<PasswordComparaisonBloc, PasswordComparaisonState>(
                                          builder: (context, secondstate){
                                            if(secondstate is PasswordResultComparaisonEgalState|| secondstate is PasswordComparaisonInitialState){
                                              return TextFormField(
                                                obscureText: state.visibily,
                                                style: const TextStyle(
                                                  color: fourthColor,
                                                ),
                                                controller: registerPasswordConfirmController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: const Color(0xFFF2F2F2),
                                                  border: const OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                                  labelText: 'Confirmation du mot de passe',
                                                  suffixIcon: IconButton(
                                                    icon: const Icon(
                                                      CupertinoIcons.eye_fill,
                                                      color: Colors.grey,
                                                    ),
                                                    onPressed: () {
                                                      context.read<PasswordConfirmationVisibilityBloc>().add(PasswordConfirmationVisibleEvent());
                                                    },
                                                  ),
                                                ),
                                                onChanged: (value) {
                                                  context.read<PasswordComparaisonBloc>().add(PasswordResultComparaisonEvent(passwordI: registerPasswordController.text, passwordII: registerPasswordConfirmController.text));
                                                },
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'Confirmer le Mot de Passe';
                                                  }
                                                  return null;
                                                },
                                              );
                                            }
                                            else{
                                              return Container();
                                            }
                                          },
                                        ),
                                      );
                                    }
                                    else if(state is PasswordConfirmationVisibleState){
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 40, top: 8),
                                        child: BlocBuilder<PasswordComparaisonBloc, PasswordComparaisonState>(
                                          builder: (context, secondstate){
                                            if(secondstate is PasswordResultComparaisonEgalState|| secondstate is PasswordComparaisonInitialState){
                                              return TextFormField(
                                                obscureText: state.visibily,
                                                style: const TextStyle(
                                                  color: fourthColor,
                                                ),
                                                controller: registerPasswordConfirmController,
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: const Color(0xFFF2F2F2),
                                                  border: const OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                                  labelText: 'Confirmation du mot de passe',
                                                  suffixIcon: IconButton(
                                                    icon: const Icon(
                                                      CupertinoIcons.eye_slash_fill,
                                                      color: Colors.grey,
                                                    ),
                                                    onPressed: () {
                                                      context.read<PasswordConfirmationVisibilityBloc>().add(PasswordConfirmationNotVisibleEvent());
                                                    },
                                                  ),
                                                ),
                                                onChanged: (value) {
                                                  context.read<PasswordComparaisonBloc>().add(PasswordResultComparaisonEvent(passwordI: registerPasswordController.text, passwordII: registerPasswordConfirmController.text));
                                                },
                                                validator: (value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'Confirmer le Mot de Passe';
                                                  }
                                                  return null;
                                                },
                                              );
                                            }
                                            else{
                                              return Container();
                                            }
                                          },
                                        ),
                                      );
                                    }
                                    else{
                                      return Container();
                                    }
                                  }
                                ),
                              ],)
                        ),
                        
                      ],
                    ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20,left: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      BlocBuilder<CheckboxCheckedBloc, CheckboxCheckedState>(
                        builder: (context, state){
                          if(state is CheckboxIsNotCheckState || state is CheckboxCheckedInitialState){
                            return Checkbox(
                              value:state.checked, 
                              onChanged: (bool? value){
                                context.read<CheckboxCheckedBloc>().add(CheckboxIsCheckEvent());
                              },
                            );
                          }
                          else if(state is CheckboxIsCheckState){
                            return Checkbox(
                              value:state.checked, 
                              onChanged: (bool? value){
                                context.read<CheckboxCheckedBloc>().add(CheckboxIsNotCheckEvent());
                              },
                            );
                          }
                          else{
                            return Container();
                          }
                        }
                      ),
                      SizedBox(
                        child: Column(
                          children: [
                            RichText(
                              text: TextSpan(
                                text: 'J\'ai lu et accepté les ',
                                style: const TextStyle(color: fourthColor, fontSize: 14,fontFamily: "GTWalsheimProCondensedLight",),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: 'Conditions \nd\'utilisation et politique de confidentialité',
                                    style: const TextStyle(
                                      color: primaryColor, 
                                      fontFamily: "GTWalsheimProCondensedLight",
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    recognizer: TapGestureRecognizer()..onTap = () {
                                      
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(
                    top: 20,
                    left: 40,
                    right: 40,
                  ),
                  child: BlocBuilder<CheckboxCheckedBloc, CheckboxCheckedState>(
                    builder: (context, firststate){
                      return BlocBuilder<PasswordComparaisonBloc, PasswordComparaisonState>(
                        builder: (context, secondstate){
                          if(secondstate is PasswordResultComparaisonEgalState|| secondstate is PasswordComparaisonInitialState){
                            if(firststate is CheckboxIsNotCheckState || firststate is CheckboxCheckedInitialState){
                              return ElevatedButton(
                                onPressed: () async{
                                  if(firststate.checked==false){
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Veuillez accepter les conditions d'utilisations"),
                                          backgroundColor: Colors.red,
                                          duration: Durations.long4 ,
                                        ),
                                      );
                                  } 
                                  else if (_formKey.currentState!.validate() && secondstate.message.isEmpty){
                                    final bloc = context.read<RegisterBloc>();
                                    if (await hasConnection()) {
                                      if (!mounted) return;
                                        bloc.add(SendRegisterRequest(
                                          email: registerEmailController.text,
                                          password: registerPasswordController.text,
                                          name: registerNameController.text,
                                          passwordConfirmation: registerPasswordConfirmController.text,
                                          prenom: registerPrenomController.text,
                                        ));
                                    }
                                  }
                                  else if(secondstate.message.isNotEmpty){
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(secondstate.message),
                                          backgroundColor: Colors.red,
                                          duration: Durations.long4 ,
                                        ),
                                      );
                                  }
                                  else {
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
                                  elevation: 5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16), // Bord arrondi
                                  ),
                                ),
                                child: Center(
                                    child: BlocBuilder<RegisterBloc, RegisterState>(
                                      builder:(context, state){
                                        if(state is RegisterLoadingState){
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const CircularProgressIndicator(
                                                color: fourthColor,
                                              ),
                                          );
                                        }
                                        if(state is RegisterSuccessState){
                                          print("etat success");
                                          String token_recu="";
                                          WidgetsBinding.instance.addPostFrameCallback((_) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(state.register.message.isNotEmpty
                                                    ? state.register.message
                                                    : 'Succès'),
                                                backgroundColor: Colors.green,
                                              ),
                                            );
                                          });
                                          //j'enregistre ici le token sur le telephone pour le stocker localement
                                          state.register.accessToken.isNotEmpty ? token_recu =state.register.accessToken : token_recu="";
                                          if(token_recu.isNotEmpty && token_recu!=""){
                                              storage.write(key: 'access_token', value: token_recu);

                                              // Stocker la date/heure actuelle au format ISO8601
                                              String now = DateTime.now().toIso8601String();
                                              print(now);
                                              storage.write(key: 'token_saved_at', value: now);
                                          }
                                          // Délai avant la navigation pour laisser le temps au SnackBar de s'afficher
                                          Future.delayed(const Duration(seconds: 1), () {
                                            Navigator.of(context).pushReplacement(
                                              MaterialPageRoute(builder: (context) => const Homepage()),
                                            );
                                          });

                                          print("on navigue vers la home page");
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const Text(
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        
                                        }
                                        if(state is RegisterErrorState){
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
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        }
                                        if(state is RegisterInitialState){
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const Text(
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        }
                                        return Container();
                                      }
                                    ),
                                  ),
                              );
                            }
                            else if(firststate is CheckboxIsCheckState){
                              return ElevatedButton(
                                onPressed: () async {
                                  if(firststate.checked==false){
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Veuillez accepter les conditions d'utilisations"),
                                          backgroundColor: Colors.red,
                                          duration: Durations.long4 ,
                                        ),
                                      );
                                  } 
                                  else if (_formKey.currentState!.validate() && secondstate.message.isEmpty){
                                    final bloc = context.read<RegisterBloc>();
                                    print("email: ${registerEmailController.text}");
                                    print("password: ${registerPasswordController.text}");
                                    print("name: ${registerNameController.text}");
                                    print("password_confirmation: ${registerPasswordConfirmController.text}");
                                    print("prenom: ${registerPrenomController.text}");
                                    if (await hasConnection()) {
                                      if (!mounted) return;
                                        bloc.add(SendRegisterRequest(
                                          email: registerEmailController.text,
                                          password: registerPasswordController.text,
                                          name: registerNameController.text,
                                          passwordConfirmation: registerPasswordConfirmController.text,
                                          prenom: registerPrenomController.text,
                                        ));
                                    }
                                  }
                                  else if(secondstate.message.isNotEmpty){
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(secondstate.message),
                                          backgroundColor: Colors.red,
                                          duration: Durations.long4 ,
                                        ),
                                      );
                                  }
                                  else {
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
                                  elevation: 5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Center(
                                    child: BlocBuilder<RegisterBloc, RegisterState>(
                                      builder:(context, state){
                                        if(state is RegisterLoadingState){
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const CircularProgressIndicator(
                                                color: fourthColor,
                                              ),
                                          );
                                        }
                                        if(state is RegisterSuccessState){
                                          print("etat success");
                                          String token_recu="";
                                          WidgetsBinding.instance.addPostFrameCallback((_) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(state.register.message.isNotEmpty
                                                    ? state.register.message
                                                    : 'Succès'),
                                                backgroundColor: Colors.green,
                                              ),
                                            );
                                          });
                                          //j'enregistre ici le token sur le telephone pour le stocker localement
                                          state.register.accessToken.isNotEmpty ? token_recu =state.register.accessToken : token_recu="";
                                          if(token_recu.isNotEmpty && token_recu!=""){
                                              storage.write(key: 'access_token', value: token_recu);

                                              // Stocker la date/heure actuelle au format ISO8601
                                              String now = DateTime.now().toIso8601String();
                                              print(now);
                                              storage.write(key: 'token_saved_at', value: now);
                                          }
                                          // Délai avant la navigation pour laisser le temps au SnackBar de s'afficher
                                          Future.delayed(const Duration(seconds: 1), () {
                                            Navigator.of(context).pushReplacement(
                                              MaterialPageRoute(builder: (context) => const Homepage()),
                                            );
                                          });

                                          print("on navigue vers la home page");
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const Text(
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        
                                        }
                                        if(state is RegisterErrorState){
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
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        }
                                        if(state is RegisterInitialState){
                                          return Container(
                                            margin: const EdgeInsets.all(5),
                                            child: const Text(
                                              'S\'inscrire',
                                              style: TextStyle(
                                                color: fourthColor,
                                                fontFamily: 'Gendy',
                                                fontSize: 16,
                                                ),
                                            ),
                                          );
                                        }
                                        return Container();
                                      }
                                    ),
                                  ),
                              );
                            }
                            else{
                              return Container();
                            }
                          }
                          else{
                            return Container();
                          }
                        }
                      );
                    }
                  ),
                ),
                Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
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
                        "Vous avez déjà un compte?",
                        style: TextStyle(
                          fontFamily: "GTWalsheimProCondensedLight",
                          color: Colors.black,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginPage(),));
                        },
                        child: const Text(
                          "Se Connecter",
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