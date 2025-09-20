// abstract class VerificationState {}

// /// الحالة الابتدائية
// class VerificationInitial extends VerificationState {}

// /// أثناء تحميل (API Call)
// class VerificationLoadingState extends VerificationState {}

// /// لما إرسال الكود (Send Code) ينجح
// class SendCodeSuccessState extends VerificationState {}

// /// لو فشل إرسال الكود
// class SendCodeFailureState extends VerificationState {
//   final String error;
//   SendCodeFailureState(this.error);
// }

// /// لما التحقق من OTP ينجح
// class OtpVerifySuccessState extends VerificationState {}

// /// لما OTP يكون غلط
// class OtpVerifyFailureState extends VerificationState {
//   final String error;
//   OtpVerifyFailureState(this.error);
// }

// /// لما إعادة تعيين كلمة المرور تنجح
// class ResetPasswordSuccessState extends VerificationState {}

// /// لما إعادة تعيين كلمة المرور تفشل
// class ResetPasswordFailureState extends VerificationState {
//   final String error;
//   ResetPasswordFailureState(this.error);
// }