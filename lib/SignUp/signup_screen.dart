import 'package:firebase_project1/SignUp/register_cubit.dart';
import 'package:firebase_project1/SignUp/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --------------------blocProvider------------------
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(backgroundColor: Colors.white,
        body: BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (context, state) {
            if(state is RegisterSuccess){
              ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,

                content: Text('Account Created successfully',style: TextStyle(color: Colors.white),),
              ),
            );
            }
            if(state is RegisterFailure){
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                  backgroundColor: Colors.green,

                  content: Text(state.errMsg,style: TextStyle(color: Colors.white),),
                ),
              );
            }
          },
          builder: (context, state) {
            // -----------------instance--------
            final cubit=context.read<RegisterCubit>();


            // ----------------loading---------
            if(state is RegisterLoading){
              return Center(child: CircularProgressIndicator(),);
            }
            // ----------------------------------------------------




            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Text("Create an account",
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff1A1A1A)
                      ),
                      textAlign: TextAlign.left,

                    ),
                    SizedBox(height: 10,),

                    Text("Let’s create your account.",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff808080)
                      ),
                      textAlign: TextAlign.left,


                    ),
                    SizedBox(height: 20,),

                    // TEXT FORM FIELDS
                    // ---------------------------------------------------------------------
                    // 1
                    Text("Email",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),

                    // -------------------------------emailField-----------
                    TextFormField(
                      controller: cubit.emailControl,
                      decoration: InputDecoration(
                        hintText: "Enter your Email",
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color(0xffE6E6E6)
                            )
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Colors.indigoAccent
                            )
                        )

                    ),),

                    SizedBox(height: 20,),




                    // 2
                    Text("Password",
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Color(0xff1A1A1A)
                      ),
                    ),
                    // ------------------------password field---------------

                    TextFormField(
                      controller: cubit.passwordControl,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        filled: true,
                        fillColor: Colors.white,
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
                        suffixIcon: Icon(Icons.visibility_off_outlined)


                    ),),
                    SizedBox(height: 20,),


                    // -----------------------------------------------------------------------------------------------
                    SizedBox(height: 20,),

                    ElevatedButton(
                        onPressed: () {cubit.signUp();}, style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff3669C9),
                        fixedSize: Size(525, 50)

                    ), child: Text("Create Account",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffFFFFFF),
                      ),

                    )
                    ),
                    SizedBox(height: 20,),

                    Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text("Already have an account?",

                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color(0xff808080)
                          ),
                        ),

                        GestureDetector(
                          onTap: () {

                          },
                          child: Text(" Log In",

                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: Color(0xff1A1A1A)
                              )
                          ),
                        ),

                      ],
                    )


                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
