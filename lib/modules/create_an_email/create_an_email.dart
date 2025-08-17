import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../login_screen/login_screen.dart';

class CreateAnEmail extends StatefulWidget {
  const CreateAnEmail({super.key});

  @override
  State<CreateAnEmail> createState() => _CreateAnEmailState();
}

class _CreateAnEmailState extends State<CreateAnEmail> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        leading: IconButton(onPressed: ()
        {
          Navigator.pop(context,
              MaterialPageRoute(builder: (context)=>login_screen())
          );
        },
          icon: Icon(Icons.arrow_back_ios_sharp),
          color: Colors.white,
        ),
        backgroundColor:Colors.green[700],
        title: Text(
          "Let's Get Start",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 80.0,
        ),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children:
              [
                Text(
                  'Create a new account',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30.0,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 15.0,),
                TextFormField(
                  style: TextStyle(
                    color: Colors.black,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'EMAIL',
                    labelStyle: TextStyle(
                        color: Colors.grey
                    ),
                    prefixIcon: Icon(Icons.email,color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.green, //
                        width: 2.0,
                      ),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(
                  height: 30.0,
                ),
                TextFormField(
                  obscureText: _obscureText,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    labelText: 'PASSWORD',
                    labelStyle: TextStyle(
                        color: Colors.grey
                    ),
                    prefixIcon: Icon(Icons.password,color: Colors.grey),
                    suffixIcon:IconButton(
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                      icon: Icon(
                          _obscureText ? CupertinoIcons.eye : CupertinoIcons.eye_slash
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.green, //
                        width: 2.0,
                      ),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(
                  height: 30.0,
                ),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green[700],
                      ),
                      width: double.infinity,
                      child: MaterialButton(
                        splashColor: Colors.green[900],
                        onPressed: ()
                        {
                          Navigator.pop(
                            context,
                            MaterialPageRoute(builder: (context)=>login_screen())
                          );
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}