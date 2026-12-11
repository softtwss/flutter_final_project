import '../../core/api/api_exception.dart';
import 'auth_repository.dart';

class DemoAuthRepository implements AuthRepository {
  DemoAuthRepository({this.fail = false});

  bool fail;

  @override
  Future<String> signIn(String email, String password) async {
    if (fail) {
      throw const NoConnectionException();
    }

    if (!email.contains('@') || password.length < 8) {
      throw const UnauthorizedException();
    }

    return 'wonderwall-demo-user01';
  }
}
