class ApiUrls {
  static const String _baseUrl = "http://72.60.83.59:5000";
  // static const String _baseUrl = "http://10.0.30.163:5000";
  static const String loginUrl = "$_baseUrl/api/v1/auth/login";
  static const String registerUrl = "$_baseUrl/api/v1/users/register";
  static const String resetPasswordUrl =
      "$_baseUrl/api/v1/users/reset-password/send-otp";
  static const String verifyPhoneUrl =
      "$_baseUrl/api/v1/users/reset-password/verify-otp";
  static const String setNewPassword =
      '$_baseUrl/api/v1/users/reset-password/update';
  static const String setGoal = '$_baseUrl/api/v1/users/update-profile';

  static const String getProfile = '$_baseUrl/api/v1/users/me';
  static const String getCompleted =
      '$_baseUrl/api/v1/users/chapter-answer/count';
  static const String getAnswered = '$_baseUrl/api/v1/answers/me';
  static const String getScoreAndPercentage =
      '$_baseUrl/api/v1/lessons/my-checkPoint/';
  static const String getChallenges =
      '$_baseUrl/api/v1/users/daily-challenge/me';
  static const String changePassword = '$_baseUrl/api/v1/users/change-password';
  static const String getChapters = '$_baseUrl/api/v1/users/chapters/for-user';
  static const String getBookmarkList =
      '$_baseUrl/api/v1/questions/save-question/me';
  static const String addBookMark = '$_baseUrl/api/v1/questions/save-question';
  static const String getPercentage = '$_baseUrl/api/v1/users/progress/me';
  static const String getReview = '$_baseUrl/api/v1/answers/review/me';
  static const String chaptersComplete =
      '$_baseUrl/api/v1/users/chapters/complete';
  static const String getMySaveQuestion =
      '$_baseUrl/api/v1/questions/save-question/me';
  static const String updateProfile = '$_baseUrl/api/v1/users/update-profile';
  static const String getNotification = '$_baseUrl/api/v1/weekChallenges';
  static const String toggle = '$_baseUrl/api/v1/weekChallenges/';
  static const String deleteAccount = '$_baseUrl/api/v1/users/';
  static const String getCheckPoint =
      '$_baseUrl/api/v1/chapters/my-checkPoint/';
  static const String getFinalCheckPoint =
      '$_baseUrl/api/v1/lessons/final/checkPoint/me';
  static const String sendCertificate =
      '$_baseUrl/api/v1/certificates/send-certificate-request';

  static const String blockUnblockUser =
      '$_baseUrl/api/v1/users/block/for-week';

  static const String calculateWeekChallenges =
      '$_baseUrl/api/v1/weekChallenges/calculate';








}
