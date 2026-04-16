import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:snippet_coder_utils/ProgressHUD.dart';
import 'package:snippet_coder_utils/hex_color.dart';
import 'package:todolist/model/Users.dart';
import 'package:hive/hive.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:todolist/model/JwtToken.dart';
//import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}
Future<JWTToken> generateJWTToken(String? email, String? password) async {
  final response = await http.post(
    Uri.parse('https://65716d68d61ba6fcc0127ce0.mockapi.io/api/register/User'),
    body: {
      'email': email,
      'password': password,
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return JWTToken.fromJson(data);
  } else {
    throw Exception('Error: ${response.statusCode}');
  }
}

class _LoginViewState extends State<LoginView> {

  late Box<User> users;
  late final jwtTokenBox = Hive.openBox<JWTToken>('jwt_tokens');
  @override
  void initState() {
    super.initState();
    users = Hive.box<User>('users');
  }
  bool isAPIcallProcess = false;
  bool hidePassword = true;
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  String? email;
  String? password;


 Future<void> loginUser() async {
    if (globalFormKey.currentState?.validate() ?? false) {
      try {
        // Check if the user with the provided email exists
        final user = users.values.firstWhere(
          (user) => user.email == email,
          orElse: () => throw Exception('User does not exist.'),
        );

        // Check if the provided password matches the stored password
        if (user.password != password) {
          throw Exception('Incorrect password.');
        }

        user.toDoLists = HiveList(Hive.box<ToDoList>('toDoLists'));
//final token = await generateJWTToken(email,password);
        // final token = await FlutterSecureStorage().read(key: "jwt_token");
        Navigator.of(context).pushReplacementNamed('/Dashboard');
      } catch (e) {
        // Handle login error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(' $e'),
            backgroundColor:
                Colors.red, // Set the background color of the SnackBar
          ),
        );
        print('Login error: $e');

      }
    }

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#FFA500"),
        body: ProgressHUD(
          inAsyncCall: isAPIcallProcess,
          key: UniqueKey(),
          opacity: 0.4,
          child: Form(
            key: globalFormKey,
            child: _loginUI(context),
          ),
        ),
      ),
    );
  }

  Widget _loginUI(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Colors.white,
                  ]),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(500),
                bottomRight: Radius.circular(500),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "TO\nDO\nLIST",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(
                      Icons.check_box,
                      color: Colors.orange,
                      size: 50.0,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextFormField(
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          setState(() {
                            email = value;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.person,color: Colors.amber,),
                          enabledBorder: OutlineInputBorder(),

                        ),
                        cursorColor: Colors.amber,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        keyboardType: TextInputType.text,
                        obscureText: hidePassword,
                        onChanged: (value) {
                          setState(() {
                            password = value;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock,color: Colors.amber,),
                          enabledBorder: OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                                  color: Colors.orange[200],
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 5,),
                       Align(
                        alignment: Alignment.bottomRight,
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(color: Colors.black54, fontSize: 14,),
                            children: <TextSpan>[
                              TextSpan(
                                text: 'forget password?',
                                recognizer: TapGestureRecognizer()
                                ..onTap =(){
                                  print('password forget');
                                }
                              )
                            ],
                             ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          minimumSize: Size(350, 50),
                        ),
                        onPressed: loginUser,
                        child: const Text('SIGN IN'),
                      ),
                      const SizedBox(height: 10,),
                     RichText(
                          text: TextSpan(
                            style: const TextStyle(color: Colors.black, fontSize: 14,),
                            children: <TextSpan>[
                             const TextSpan(text: "Don't Have account? "),
                              TextSpan(
                                text: 'Sign Up',
                                style:const TextStyle(
                                  color: Colors.amber,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                ..onTap =(){
                                  print('sign up');
                                  Navigator.pushNamed(context, "/register");
                                }
                              )
                            ],
                             ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//login