import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/models/task_model.dart';

import '../core/services/preferences.dart';

class AddNewTask extends StatefulWidget {
  AddNewTask({super.key});

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  //todo: dispose
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController taskDescriptionController =
      TextEditingController();
  bool High_Priority = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("New Task"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Form(
            key: _key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [


                        SizedBox(height: 8),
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
                          titleText:"Task Description" ,
                          controller: taskDescriptionController,
                          maxlines: 5,
                          hintText:
                              "Finish onboarding UI and hand off to devs by Thursday.",
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  icon: Icon(Icons.add, fontWeight: FontWeight.w500),
                  label: Text(
                    "Add Task",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 40),
                    //

                    //
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),

                  onPressed: () async {
                    _key.currentState?.validate();
                    if (_key.currentState?.validate() ?? false) {
                      Navigator.of(context).pop(true);
                    }
                    // if()


                    final tasksjs = PreferencesManager().getString("tasks");
                    List<dynamic> ListTasks = [];
                    if (tasksjs != null) {
                      ListTasks = jsonDecode(tasksjs);
                    }
                    if (taskNameController.text.trim().isNotEmpty) {
                      TaskModel model = TaskModel(
                        id: ListTasks.length + 1,
                        taskName: taskNameController.text,
                        taskDescription: taskDescriptionController.text,
                        is_High_Priority: High_Priority,
                      );

                      ListTasks.add(model.Tojson());
                      final task_incode = jsonEncode(ListTasks);
                      await PreferencesManager().setString("tasks", task_incode);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
