import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:todofirst/src/core/const/colors.dart';
import 'package:todofirst/src/core/const/size_config.dart';
import 'package:todofirst/src/core/locator/locator.dart';
import 'package:todofirst/src/features/data/data_source/localdb/tasks_local_db.dart';
import 'package:todofirst/src/features/domain/entities/task_entity.dart';
import 'package:uuid/uuid.dart';

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  final TextEditingController controller = TextEditingController();
  final FocusNode myFocusNode = FocusNode();
  // final CachLocal localDb = CachLocal();
  List<TaskEntity> tasks = [];
  @override
  void initState() {
    super.initState();
    // initialize();
  }

  // void initialize() async {
  //   tasks = await locator<CachLocalDb>().getAllTasks();
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                  width: SizeConfig.screenWidth - 100.rW,
                  height: 50.rH,
                  child: TextFormField(
                    focusNode: myFocusNode,
                    controller: controller,
                    decoration: InputDecoration(
                        focusedBorder: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: BorderSide(
                                color: MyColors.porderColor, width: 3.5)),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: MyColors.porderColor, width: 3.5))),
                    style: TextStyle(),
                  )),
              InkWell(
                onTap: () {
                  setState(() {
                    locator<CachLocalDb>().addTask(
                        task: TaskEntity(
                            task: controller.text,
                            isFinished: false,
                            id: Uuid().v4()));
                    controller.clear();
                    myFocusNode.unfocus();
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: MyColors.primaryColor),
                  child: Icon(
                    Icons.add_rounded,
                    weight: 10,
                    color: MyColors.onsecondary,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              // shrinkWrap: true,
              itemCount: locator<CachLocalDb>().getAllTasks().length,
              itemBuilder: (context, index) {
                TaskEntity task =
                    locator<CachLocalDb>().getAllTasks().getAt(index);
                return TaskItem(task: task);
              },
            ),
          )
        ],
      ),
    );
  }
}

class TaskItem extends StatefulWidget {
  const TaskItem({super.key, required this.task});
  final TaskEntity task;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            border: Border.all(color: MyColors.porderColor),
            borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Checkbox(
                  value: widget.task.isFinished,
                  onChanged: (value) {
                    // setState(() {
                    //   // Update UI immediately for better user experience
                    //   widget.task = TaskEntity(
                    //     id: widget.task.id,
                    //     task: widget.task.task,
                    //     isFinished: !widget.task.isFinished,
                    //   );
                    // });

                    // Update database in background
                    locator<CachLocalDb>()
                        .toggleTaskCompletion(widget.task.id)
                        .catchError((error) {
                      // Revert the change if database update fails
                      // setState(() {
                      //   widget.task = TaskEntity(
                      //     id: widget.task.id,
                      //     task: widget.task.task,
                      //     isFinished: !widget.task.isFinished, // Revert back
                      //   );
                      // });
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(
                      //       content: Text('Failed to update task: $error')),           
                      // );
                    });
                    log('${widget.task.isFinished.toString()}');
                  },
                ),
                Text(
                  widget.task.task,
                  style: TextStyle(),
                )
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.clear))
          ],
        ),
      ),
    );
  }
}
