class TaskModel {
  final int id;
  final String taskName;
  final String taskDescription;
   bool is_High_Priority;
  bool WorkIsDone;

  TaskModel({
    required this.id,
    required this.taskName,
    required this.taskDescription,
    required this.is_High_Priority,
    this.WorkIsDone = false,

  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json["id"],
      taskName: json["taskName"],
      is_High_Priority: json["is_High_Priority"],
      taskDescription: json["taskDescription"],
      WorkIsDone: json["WorkIsDone"] ==null ? false:json["WorkIsDone"],
    );
  }

  Map<String, dynamic> Tojson() {
    return {
      "id": id,
      "taskName": taskName,
      "taskDescription": taskDescription,
      "is_High_Priority": is_High_Priority,
      "WorkIsDone": WorkIsDone,
    };
  }
}
