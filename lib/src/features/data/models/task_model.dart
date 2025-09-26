import 'package:todofirst/src/features/domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  TaskModel(
      {required super.task, required super.isFinished, required super.id});

  Map<String, dynamic> toMap() => {
        TaskKeys.id: id,
        TaskKeys.task: task,
        TaskKeys.isFinished: isFinished,
      };

  factory TaskModel.fromMap(Map<String, dynamic> map) => TaskModel(
        id: map[TaskKeys.id],
        task: map[TaskKeys.task],
        isFinished: map[TaskKeys.isFinished],
      );
}

class TaskKeys {
  static const String id = 'id';
  static const String task = 'task';
  static const String isFinished = 'is_finished';
}
