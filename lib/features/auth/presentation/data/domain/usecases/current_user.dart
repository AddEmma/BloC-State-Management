import 'package:bloc_state_management/core/error/failures.dart';
import 'package:bloc_state_management/core/usecases/usecase.dart';
import 'package:bloc_state_management/core/common/entities/user.dart';
import 'package:bloc_state_management/features/auth/presentation/data/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class CurrentUser implements UseCase<User, NoParams> {
  final AuthRepository authRepository;
  CurrentUser(this.authRepository);

  @override
  Future<Either<Failure, User>> call(NoParams params) async {
    return await authRepository.currentUser();
  }
}
