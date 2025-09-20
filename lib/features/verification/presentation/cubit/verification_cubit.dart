// import 'package:bookia/features/verification/presentation/cubit/verifcation_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class VerificationCubit extends Cubit<VerificationState> {
//   VerificationCubit() : super(VerificationInitial());

//   /// 🟢 إرسال الكود إلى الإيميل
//   Future<void> sendCode(String email) async {
//     emit(VerificationLoadingState());
//     try {
//       // هنا تستدعي API الخاصة بإرسال الكود
//       await Future.delayed(Duration(seconds: 2)); // محاكاة طلب

//       // لو نجح
//       emit(SendCodeSuccessState());
//     } catch (e) {
//       emit(SendCodeFailureState('Failed to send code to email'));
//     }
//   }

//   /// 🟡 التحقق من الـ OTP
//   Future<void> verifyOtp(String email, String otp) async {
//     emit(VerificationLoadingState());
//     try {
//       // هنا تستدعي API الخاصة بالتحقق
//       await Future.delayed(Duration(seconds: 2)); // محاكاة طلب

//       if (otp == "1234") {
//         emit(OtpVerifySuccessState());
//       } else {
//         emit(OtpVerifyFailureState(" Code is incorrect "));
//       }
//     } catch (e) {
//       emit(OtpVerifyFailureState("  Verification failed"));
//     }
//   }

//   /// 🔴 إعادة تعيين كلمة المرور
//   Future<void> resetPassword(String email, String newPassword) async {
//     emit(VerificationLoadingState());
//     try {
//       // هنا تستدعي API الخاصة بإعادة تعيين الباسورد
//       await Future.delayed(Duration(seconds: 2)); // محاكاة طلب

//       emit(ResetPasswordSuccessState());
//     } catch (e) {
//       emit(ResetPasswordFailureState("  Reset password failed"));
//     }
//   }
// }