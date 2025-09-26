import 'package:hive/hive.dart';
part 'task_entity.g.dart';

@HiveType(typeId: 1)
class TaskEntity {
  @HiveField(0)
  final String task;
  @HiveField(1)
  final bool isFinished;
  @HiveField(2)
  final String id;

  TaskEntity({
    required this.task,
    required this.isFinished,
    required this.id,
  });

  TaskEntity copyWith({String? task, bool? isFinished, String? id}) =>
      TaskEntity(
        id: id ?? this.id,
        task: task ?? this.task,
        isFinished: isFinished ?? this.isFinished,
      );
}
