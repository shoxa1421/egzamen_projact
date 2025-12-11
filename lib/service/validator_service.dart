class ValidatorService {
 static String? emailValidator(String? content) {
    if (content == null || content.isEmpty) {
      return 'Enter information';
    } else if (RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(content)==false) {
      return 'Please enter your email address correctly[@gmail.com]';
    }
  }
  static String? passWordValidator(String? content){
    if(content==null|| content.isEmpty){
      return 'Enter information';
    }else if(content.length<8){
      return '8 characters on the bench';
    }
  }
}
