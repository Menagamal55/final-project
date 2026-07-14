import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project4/core/utils/service_locator.dart';
import 'package:project4/feature/auth/cubit/auth_states.dart';
import 'package:project4/feature/auth/data/repo/auth_repo.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());

  final AuthRepo authRepo = locator<AuthRepo>();

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    try {
      final result = await authRepo.login(email, password);

      result.fold(
        (failure) {
          debugPrint('Login failed: $failure');

          emit(
            AuthFailureState(
              errorMessage: failure.toString(),
            ),
          );
        },
        (loginResponse) {
          debugPrint(
            'Login successful: ${loginResponse.accessToken}',
          );

          emit(
            AuthSuccessState(
              'Login successful',
              token: loginResponse.accessToken,
            ),
          );
        },
      );
    } catch (e) {
      debugPrint('Login Exception: $e');

      emit(
        AuthFailureState(
          errorMessage: e.toString(),
        ),
      );
    }
  }


  Future<void> logOut() async {
    emit(AuthLoadingState());

    try {
      final result = await authRepo.logOut();

      result.fold(
        (failure) {
          debugPrint('Logout failed: $failure');

          emit(
            AuthFailureState(
              errorMessage: failure.toString(),
            ),
          );
        },
        (_) {
          debugPrint('Logout successful');

          emit(AuthLoggedOutState());
        },
      );
    } catch (e) {
      debugPrint('Logout Exception: $e');

      emit(
        AuthFailureState(
          errorMessage: e.toString(),
        ),
      );
    }
  }
}