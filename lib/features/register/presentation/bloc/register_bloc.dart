import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:slay_queen/core/storage/auth_storage.dart';
import 'package:slay_queen/features/register/domain/usecases/registrasi_user_usecase.dart';
import 'register_event.dart';
import 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUserUseCase registerUser;
  final AuthStorage authStorage;

  RegisterBloc(this.registerUser, this.authStorage)
    : super(const RegisterState()) {
    on<RegisterSubmitted>(_onRegisterSubmitted);
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<RegisterState> emit,
  ) async {
    emit(
      state.copyWith(
        status: RegisterStatus.loading,
        errorMessage: null,
        isSuccess: false,
      ),
    );

    final result = await registerUser(
      email: event.email,
      password: event.password,
      
    );

   
    final isSuccess = result.isRight();

    if (isSuccess) {
   
      final user = result.getOrElse(() => throw Exception('Unexpected error'));

      // Await async operation
      await authStorage.saveAuthState(userId: user.uid, email: user.email);

      // Check if emitter is still active before emitting
      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: RegisterStatus.success,
            user: user,
            isSuccess: true,
          ),
        );
      }
    } else {
      // Extract failure from Left
      final failure = result.fold(
        (l) => l,
        (r) => throw Exception('Unexpected success'),
      );

      if (!emit.isDone) {
        emit(
          state.copyWith(
            status: RegisterStatus.failure,
            errorMessage: failure.message,
            isSuccess: false,
          ),
        );
      }
    }
  }
}
