
abstract class LoginState {}


// --------------------------
class LoginInitial extends LoginState{}


//------------------------loading-------------------------
class LoginLoading extends LoginState{}



//------------------------success-------------------------
class LoginSuccess extends LoginState{}



//------------------------failure-------------------------
class LoginFailure extends LoginState{

final String errMsg;

LoginFailure(this.errMsg);

}