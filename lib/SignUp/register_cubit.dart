import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project1/SignUp/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitial());

  //   --------------------------object fireAuth---------------
  final fireAuth = FirebaseAuth.instance;

  // ------------------------controller----------------------------------

  TextEditingController emailControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();
  // -----------------------------------------------------------------------
  Future<void> signUp() async {
    emit(RegisterLoading());
    try {
      await fireAuth.createUserWithEmailAndPassword(
        email: emailControl.text,
        password: passwordControl.text,
      );
      emit(RegisterSuccess());
    //   -----------------------------------handleErrors------------------------
    } on FirebaseAuthException catch (e) {
      emit(RegisterFailure(e.toString()));
    } catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }
}
