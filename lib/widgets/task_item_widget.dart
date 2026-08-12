import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';

import '../core/enums/task_item_action_enum.dart';
import '../core/services/preferences.dart';
import '../core/theme/theme_controller.dart';
import '../core/widgets/custom_check_box.dart';
import '../core/widgets/custom_text_form_field.dart';
import '../models/task_model.dart';

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({
    super.key,
    required this.model,
    required this.index,
    required this.onTap,
    required this.onDelete,
    required this.onEdit,
  });

  final Function(bool?, int?) onTap;
  final Function(int) onDelete;
  final Function onEdit;

  final TaskModel model;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      padding: EdgeInsets.only(left: 4, right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.primaryContainer,
        border: themeController.isDark()
            ? Border.all(color: Colors.transparent)
            : Border.all(color: Color(0xffD1DAD6)),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 16),
            child: CustomCheckBox(
              value: model.WorkIsDone,
              onChanged: (value) {
                onTap(value, index);
              },
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  model.taskName,
                  style: model.WorkIsDone
                      ? Theme.of(context).textTheme.titleLarge
                      : Theme.of(context).textTheme.titleMedium,
                ),
                if (model.WorkIsDone == false &&
                    model.taskDescription.trim() != "")
                  Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    model.taskDescription,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
              ],
            ),
          ),
          PopupMenuButton<taskItemActionsEnum>(
            constraints: BoxConstraints(maxWidth: 200, minWidth: 200),
            icon: Icon(
              Icons.more_vert,
              color: themeController.isDark()
                  ? (model.WorkIsDone == true
                        ? Color(0xffC6C6C6)
                        : Color(0xffA0A0A0))
                  : (model.WorkIsDone == false
                        ? Color(0xff3a4640)
                        : Color(0xff6A6A6A)),
            ),

            // color:themeController.isDark()?:,
            onSelected: (value) async {
              switch (value) {
                case taskItemActionsEnum.Mark_as_Done:
                  onTap(!model.WorkIsDone, index);

                case taskItemActionsEnum.edit:
                  final result = await _showButtonSheet(context, model);
                  if (result == true) {
                    onEdit();
                  } else {
                  }
                case taskItemActionsEnum.delete:
                  _showAlertDialog(context);

                  break;
              }
            },
            itemBuilder: (context) => taskItemActionsEnum.values.map((e) {
              return PopupMenuItem<taskItemActionsEnum>(
                value: e,

                child: Text("${e.name}"),
              );
            }).toList(),

            // PopupMenuItem(
            //   value: taskItemActionsEnum.edit,
            //
            //   child: Text("Edit"),
            // ),
            // PopupMenuItem(
            //   value: taskItemActionsEnum.delete,
            //   child: Text("delete"),
            // ),
          ),

          // IconButton(
          //   onPressed: () {},
          //
          // ),
        ],
      ),
    );
  }

  Future<bool?> _showButtonSheet(BuildContext context, TaskModel model) {
    TextEditingController taskNameController = TextEditingController(
      text: model.taskName,
    );
    TextEditingController taskDescriptionController = TextEditingController(
      text: model.taskDescription,
    );
    GlobalKey<FormState> key = GlobalKey<FormState>();
    bool High_Priority = model.is_High_Priority;
    return showModalBottomSheet<bool>(
      // isScrollControlled: true,

      // isDismissible: false,
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder: (context) {
        return StatefulBuilder(
          
          builder: (BuildContext context, void Function(void Function()) setState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Form(
                  key: key,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 16),
                              CustomTextFormField(
                                titleText: "Task Name *",
                                controller: taskNameController,
                                hintText: "Finish UI design for login screen",
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "please enter Task Name";
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 20),

                              CustomTextFormField(
                                titleText: "Task Description",
                                controller: taskDescriptionController,
                                maxlines: 5,
                                hintText:
                                    "Finish onboarding UI and hand off to devs by Thursday.",
                              ),
                              SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "High Priority",
                                    style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 16),



                                  ),

                                  Switch(
                                    value: High_Priority,
                                    onChanged: (value) {
                                      setState(() {
                                        High_Priority = value;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.edit, fontWeight: FontWeight.w500),
                        label: Text(
                          "Edit Task",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            40,
                          ),
                          //

                          //
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),

                        onPressed: () async {
                          key.currentState?.validate();
                          if (key.currentState?.validate() ?? false) {
                            final tasksjs = PreferencesManager().getString(
                              "tasks",
                            );
                            List<dynamic> listTasks = [];
                            if (tasksjs != null) {
                              listTasks = jsonDecode(tasksjs);
                            }
                            if (taskNameController.text.trim().isNotEmpty) {
                              TaskModel newModel = TaskModel(
                                id: model.id,
                                taskName: taskNameController.text,
                                taskDescription: taskDescriptionController.text,
                                is_High_Priority: High_Priority,
                                WorkIsDone: model.WorkIsDone
                              );
                              final item = listTasks.firstWhere(
                                (e) => e['id'] == model.id,
                              );
                              // final int index = listTasks.indexOf(item);
                              // todo
                              // bool isDone = listTasks[index]['WorkIsDone'];                              // todo
                              // newModel.WorkIsDone=isDone;
                              listTasks[index] = newModel.Tojson();
                              final task_incode = jsonEncode(listTasks);
                              await PreferencesManager().setString(
                                "tasks",
                                task_incode,
                              );
                              Navigator.of(context).pop(true);
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  _showAlertDialog(context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Task", style: TextStyle(fontSize: 20)),
          content: Text(
            "Are you sure you want to delete this task?",
            style: TextStyle(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Cancel",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(fontSize: 14),
              ),
            ),
            TextButton(
              onPressed: () {
                onDelete(model.id);
                Navigator.pop(context);
              },
              child: Text("Delete"),
              style: TextButton.styleFrom(foregroundColor: Color(0xffc34646)),
            ),
          ],
        );
      },
    );
  }
}
