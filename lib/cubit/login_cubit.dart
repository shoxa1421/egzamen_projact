import 'package:bloc/bloc.dart';
import 'package:egzamen_lesson/cubit/login_state.dart';
import 'package:egzamen_lesson/service/storage_service.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());
  Future<void> login({required String email, required String password}) async {
    emit(LoginLoadingState());
  await  Future.delayed(Duration(seconds: 3));
    try {
      if (email.isNotEmpty && password.isNotEmpty) {
        StorageService.writeData(key: 'email', data: email);
        StorageService.writeData(key: 'password', data: password);
        emit(LoginSuccessState());
      } else {
        
        emit(LoginErrorState());
       
      }
    } catch (e) {
      emit(LoginErrorState());
    }
  }
}
