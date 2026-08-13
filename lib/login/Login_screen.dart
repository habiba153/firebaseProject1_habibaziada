import 'package:flutter/material.dart';



class LoginScreen extends StatelessWidget {
  const  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [

              Text("Login to your account",
                style: TextStyle(fontSize: 32,
                fontWeight:FontWeight.w600,
                color: Color(0xff1A1A1A),
                ),
                textAlign: TextAlign.center,



              ),
              // SizedBox(height: 10,),

              Text("It’s great to see you again.",
              style: TextStyle(
                fontSize: 16,
                fontWeight:FontWeight.w400,
                color: Color(0xff808080),
              ),
              textAlign:TextAlign.left,
              ),

              SizedBox(height: 20,),

              Text("User Name",

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff1A1A1A)
                ),


              ),
              SizedBox(height: 5,),

              TextFormField(decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xffE6E6E6)
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.indigoAccent
                  ),



                ),
                hintText: "Enter User Name",


              ),),
              SizedBox(height: 20,),

              Text("Password",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff1A1A1A)

              ),),
              SizedBox(height: 5,),

              TextFormField(decoration: InputDecoration(
                suffixIcon: Icon(Icons.visibility_off_rounded),

                hintText: "Enter Your Password",

                filled: true,
                fillColor:Colors.white,

                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xffE6E6E6)
                  )
                ),

                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.indigoAccent
                  )
                ),


              ),),


              SizedBox(height: 20,),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => Scaffold(),));
                },
                child: ElevatedButton(onPressed: () {

                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff3669C9),
                  fixedSize: Size.fromHeight(50),
                ),
                  child: Text("Sign in",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffFFFFFF)
                
                  ),),
                ),
              ),
              SizedBox(height: 200,),

              Row( mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  Text("Don’t have an account?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff808080),


                  ),),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => Scaffold( ),));
                    },
                    child: Text("Join",
                      style: TextStyle(
                        fontWeight:FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xff1A1A1A),
                        decoration: TextDecoration.underline
                    
                      ),
                    ),
                  ),
                ],
              )













            ],
          ),
        ),
      ),
    );
  }
}
