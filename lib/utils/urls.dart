class Urls {
  static String baseURL = 'https://task-manager-api.ostad.live/api/v1';
  static String signUpURL = '$baseURL/Registration';
  static String loginURL = '$baseURL/Login';
  static String addTaskUrl = '$baseURL/createTask';
  static String deleteTaskUrl(String id) => '$baseURL/deleteTask/$id';
  static String getAllTaskCountURL = '$baseURL/taskStatusCount';
  static String getAllTaskURL(String status) =>
      '$baseURL/listTaskByStatus/$status';
   static String changeTaskStatusURL(String id, String status) =>
      '$baseURL/updateTaskStatus/$id/$status';
  
}
