import 'dart:developer';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:todofirst/src/features/domain/entities/task_entity.dart';

abstract class CachLocalDb {
  Future<void> init();
  void addTask({required TaskEntity task});
  Future<void> toggleTaskCompletion(String taskId);
  Box getAllTasks();
}

class CachLocal extends CachLocalDb {
  late Box boxTasks;
  @override
  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskEntityAdapter());
    boxTasks = await Hive.openBox<TaskEntity>('taskBox');
  }

  @override
  void addTask({required TaskEntity task}) async {
    await boxTasks.put('Key_${task.id}', task);
    log('added task : ${task.id}');
  }

  Future<void> toggleTaskCompletion(String taskId) async {
    final TaskEntity? task = await boxTasks.get(taskId);
    if (task != null) {
      final updatedTask = TaskEntity(
        id: task.id,
        task: task.task,
        isFinished: !task.isFinished, // Toggle completion
      );
      await boxTasks.put('Key_$taskId', updatedTask);
    }
  }

  @override
  Box getAllTasks() {
    return boxTasks;
    // return boxTasks.values.cast<TaskEntity>().toList();
  }
}
