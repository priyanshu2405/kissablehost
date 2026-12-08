const kEmailPattern = r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

String? validateEmail(String? value) {
  if (value == null) {
    return null;
  } else if (value.isEmpty) {
    return "Please enter email address!";
  } else if (!RegExp(kEmailPattern).hasMatch(value.trim())) {
    return "Please enter valid email address!";
  } else {
    return null;
  }
}


String? validatePassword(String? value, {bool checkPasswordPattern = true}) {
  if (value == null) {
    return null;
  } else if (value.isEmpty) {
    return "Please enter password!";
  } /*else if (!RegExp(kPasswordPattern).hasMatch(value.trim()) && checkPasswordPattern) {
    return "Password length should be 8 character & must contain capital letter, small letter, number & an special character [!,@,#,\\\$,%,^,&,*,_].";
  }*/ else {
    return null;
  }
}
String? validateConfirmPassword(String? value, String password, {bool emptyAllow = false}) {
  if (value == null || emptyAllow) {
    return null;
  } else if (value.isEmpty) {
    return "Please enter confirm password!";
  } else if (value.trim() != password.trim()) {
    return "Confirm password didn't match with password!";
  } else {
    return null;
  }
}


String? validateMobileNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter mobile number!";
  } else if (!RegExp(r'^\d{8,13}$').hasMatch(value.trim())) {
    return "Mobile number must be between 8 to 13 digits!";
  }
  return null;
}

String? validateFirstName(String? value) {
  String pattern = r'^[a-z A-Z]+$';
  RegExp regExp = RegExp(pattern);

  if (value == null || value.isEmpty) {
    return "Please Enter First Name!";
  } else if (!regExp.hasMatch(value.trim())) {
    return "Name must be in alphabet!";
  } else if (value.length < 3) {
    return "minimum 3 character required for first name!";
  }
  return null;
}


String? validateLastName(String? value) {
  String pattern = r'^[a-z A-Z]+$';
  RegExp regExp = RegExp(pattern);

  if (value == null || value.isEmpty) {
    return "Please Enter Last Name!";
  } else if (!regExp.hasMatch(value.trim())) {
    return "Name must be in alphabet!";
  } else if (value.length < 3) {
    return "minimum 3 character required for last name!";
  }
  return null;
}

String? validateOtp(String? value) {
  final RegExp digitOnly = RegExp(r'^\d{6}$');

  if (value == null || value.trim().isEmpty) {
    return "Please enter OTP!";
  } else if (!digitOnly.hasMatch(value.trim())) {
    return "OTP must be exactly 6 digits!";
  }
  return null;
}


String? validateEmptyField(String? value,String? message) {
  if (value == null && value == "") {
    return null;
  } else if (value!.isEmpty) {
    return message!;
  } else {
    return null;
  }
}