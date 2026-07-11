class Urls {
  static String baseURL = 'https://task-manager-api.ostad.live/api/v1';
  static String signUpURL = '$baseURL/Registration';
  static String loginURL = '$baseURL/Login';
  static String addTaskURL = '$baseURL/createTask';
  static String updateProfileURL = '$baseURL/ProfileUpdate';
  static String deleteTaskURL(String id) => '$baseURL/deleteTask/$id';
  static String getAllTaskCountURL = '$baseURL/taskStatusCount';
  static String getAllTaskURL(String status) =>
      '$baseURL/listTaskByStatus/$status';
   static String changeTaskStatusURL(String id, String status) =>
      '$baseURL/updateTaskStatus/$id/$status';
    
  static String recoverVerifyEmail(String email) =>
      '$baseURL/RecoverVerifyEmail/$email';
  static String verifyOTP(String email, otp) =>
      '$baseURL/RecoverVerifyOtp/$email/$otp';
}
