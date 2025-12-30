class ApiEndpoints {
  static final String _baseEndpoint = "http://72.60.83.59:5000";
  // static final String _baseEndpoint = "http://10.0.20.115:5000";

  static final String saveQuestionEndpoint =
      "$_baseEndpoint/api/v1/questions/save-question";

  static final String unsaveQuestionEndpoint =
      "$_baseEndpoint/api/v1/questions/save-question";
  static final String answerEndpoint = "$_baseEndpoint/api/v1/answers";
  static final String updateAnswerEndpoint =
      "$_baseEndpoint/api/v1/answers/update";
  static final String completeLessonEndpoint =
      "$_baseEndpoint/api/v1/users/chapters/complete";
  static final String reportQuestionEndpoint =
      "$_baseEndpoint/api/v1/questions/report-question";
  static final String uploadEndpoint = "$_baseEndpoint/api/v1/upload?upload";
}
