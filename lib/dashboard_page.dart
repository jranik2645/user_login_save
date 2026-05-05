import 'package:flutter/material.dart';
import 'package:system/login_screen.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

    final _key = GlobalKey<FormState>();
   TextEditingController nameClt = TextEditingController();
  TextEditingController emailClt = TextEditingController();
  TextEditingController passwordClt = TextEditingController();

  bool secureText = true;



   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Regisration"),
        backgroundColor: Colors.grey,
        elevation: 0.0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width,
          child: Form(
            key: _key,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    SizedBox(height: 20.0),
                    CircleAvatar(
                      radius: 40.0,
                      backgroundColor: Colors.brown,
                      child: Icon(Icons.person, size: 40.0),
                    ),
                    SizedBox(height: 20.0),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.grey[500],
                      ),
                      child: TextFormField(
                        controller: nameClt,
                        decoration: InputDecoration(
                          hintText: 'Enter your name',
                          contentPadding: EdgeInsets.only(left: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(width: 1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          labelText: 'Name',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Empty Field';
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.grey[500],
                      ),
                      child: TextFormField(
                        controller: emailClt,
                        decoration: InputDecoration(
                          hintText: 'Enter your name',
                          contentPadding: EdgeInsets.only(left: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(width: 1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          labelText: 'Email',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Empty Field';
                          }
                        },
                      ),
                    ),

                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.0),
                        color: Colors.grey[500],
                      ),
                      child: TextFormField(
                        obscureText: secureText,
                        controller: passwordClt,
                        decoration: InputDecoration(
                          hintText: 'Enter your name',
                          contentPadding: EdgeInsets.only(left: 10),
                          suffixIcon: InkWell(
                            onTap: () {
                              setState(() {
                                secureText = !secureText;
                              });
                            },
                            child: Icon(
                              secureText
                                  ? Icons.remove_red_eye_outlined
                                  : Icons.remove_red_eye,
                              color: Colors.brown,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(width: 1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          labelText: 'Password',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Empty Field';
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 3),

                    Row(
                      children: [
                        Text("already have an account?"),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                          child: Text("login"),
                        ),
                      ],
                    ),

                    SizedBox(height: 30.0),

                    Container(
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_key.currentState!.validate()) {
                            _key.currentState!.save();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
                        ),
                        child: Text(
                          "Registration",
                          style: TextStyle(fontSize: 20.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


