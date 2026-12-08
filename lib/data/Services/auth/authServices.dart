import 'package:get/get.dart';
import '../../network/api/request.dart';
import '../../network/event.dart';
import '../../network/repository.dart';

class AuthRepository extends BaseRepository {
  AuthRepository(/*{required super.dio}*/);

  Stream<DataEvent<dynamic>> login({
    required String email,
    required String password,
    required String fcmToken,
  }) async* {
    final request =
        ApiRequest<dynamic>(RequestType.post, "host-login")
          ..data = {"email": email, "password": password,"device_token":fcmToken}
          ..responseParser = (value) => value;
    yield* processApi(request);
  }


  Stream<DataEvent<dynamic>> verifyOtp({
    required String userId,
    required String otp,
  }) async* {
    final request =
        ApiRequest<dynamic>(RequestType.post, "auth/verify-otp")
          ..data = {"user_id": userId, "otp": otp}
          ..responseParser = (value) => value;
    yield* processApi(request);
  }

  Stream<DataEvent<dynamic>> resendOtp({required String userId}) async* {
    final request =
        ApiRequest<dynamic>(RequestType.post, "auth/resend-otp")
          ..data = {"user_id": userId}
          ..responseParser = (value) => value;
    yield* processApi(request);
  }

  Stream<DataEvent<dynamic>> register({
    required String name,
    required String email,
    required String phoneNo,
    required String password,
    required String confirmPassword,
    required String dob,
    required String gender,
    required String location,
    required String latitude,
    required String longitude,
  }) async* {
    final request = ApiRequest<dynamic>(
      RequestType.post,
      "auth/register",
    )
      ..data = {
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": confirmPassword,
        "dob": dob,
        "phone": phoneNo,
        "gender": gender,
        "location": location,
        "latitude": latitude,
        "longitude": longitude,
      }
      ..responseParser = (value) => value;

    yield* processApi(request);
  }

  Stream<DataEvent<dynamic>> logout() async* {
    final request = ApiRequest<dynamic>(RequestType.post, "logout")
      ..responseParser = (value) => value;
    yield* processApi(request);
  }



// Stream<DataEvent<TermsAndCondition>> getTermAndCondition() async* {
  //   final request = ApiRequest<TermsAndCondition>(
  //       RequestType.get,
  //       "/api/term-conditions"
  //   )..responseParser = (value) => TermsAndCondition.fromJson(value['data']);
  //   yield* processApi(request);
  // }
}
