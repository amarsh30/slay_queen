import 'package:equatable/equatable.dart';
import 'package:slay_queen/features/register/domain/entities/user_entity.dart';

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final RegisterStatus status;
  final String? errorMessage;
  final bool isSuccess;
   final UserEntity? user;


  const RegisterState({
    this.status = RegisterStatus.initial,
    this.errorMessage,
    this.isSuccess = false,
    this.user,
  });

  RegisterState copyWith({
    RegisterStatus? status,
    String? errorMessage,
    bool? isSuccess,
    UserEntity? user,
  }) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, isSuccess, user];
}