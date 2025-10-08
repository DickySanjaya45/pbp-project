import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

// --- Definisi state login ---
abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {}

class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);

  @override
  List<Object?> get props => [message];
}

// --- Cubit untuk login ---
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> login(String username, String password) async {
    emit(LoginLoading());
    await Future.delayed(const Duration(seconds: 1)); // Simulasi loading

    // Validasi input kosong
    if (username.isEmpty || password.isEmpty) {
      emit(LoginFailure('Username dan password tidak boleh kosong'));
      return;
    }

    // Contoh validasi username dan password
    if (username == 'admin' && password == 'admin') {
      emit(LoginSuccess());
    } else {
      emit(LoginFailure('Username atau password salah'));
    }
  }
}
