
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project1/login/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit():super(LoginInitial());

  //   ---------------------object firebaseAuth----------------------------------------------
final fireAuth=FirebaseAuth.instance;
// -----------------------------------------------------------------------------------------















}