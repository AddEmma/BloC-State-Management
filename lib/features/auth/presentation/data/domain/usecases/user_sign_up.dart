import 'package:bloc_state_management/core/error/failures.dart';
import 'package:bloc_state_management/core/usecases/usecase.dart';
import 'package:bloc_state_management/core/common/entities/user.dart';
import 'package:bloc_state_management/features/auth/presentation/data/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserSignUp implements UseCase<User, UserSingnUpParams> {
  final AuthRepository authRepository;
  const UserSignUp(this.authRepository);

  @override
  Future<Either<Failure, User>> call(UserSingnUpParams params) async {
    return await authRepository.signUpWithEmailPassword(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class UserSingnUpParams {
  final String email;
  final String password;
  final String name;

  UserSingnUpParams({
    required this.email,
    required this.password,
    required this.name,
  });
}
