import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/services/preferences.dart';
import '../core/theme/theme_controller.dart';
import '../models/task_model.dart';
import '../widgets/task_list_widget.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<TaskModel> todoTasks = [];

  bool isLoading = true;

  void initState() {
    super.initState();
    _loadTask();
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context).scaffoldBackgroundColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text(
            "To Do Tasks",
              style: Theme.of(context).textTheme.labelSmall

          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: isLoading == true
                ? Center(
                    child: CircularProgressIndicator(color:themeController.isDark()
                        ? Colors.white:Colors.black),
                  )
                : TaskListWidget(
                    tasks: todoTasks,
                    onTap: (bool? value, int? index) async {
                      setState(() {
                        todoTasks[index!].WorkIsDone = value ?? false;
                      });

                      final allData =  PreferencesManager().getString("tasks");
                      if (allData != null) {
                        List<TaskModel> allDataList =
                            (jsonDecode(allData) as List)
                                .map((element) => TaskModel.fromJson(element))
                                .toList();
                        final newIndex = allDataList.indexWhere(
                          (e) => e.id == todoTasks[index!].id,
                        );
                        allDataList[newIndex].WorkIsDone =
                            todoTasks[index!].WorkIsDone;
                        await  PreferencesManager().setString(
                          "tasks",
                          jsonEncode(
                            allDataList.map((e) => e.Tojson()).toList(),
                          ),
                        );
                        _loadTask();
                      }
                    },
                    emptyMessge: "No Tasks Found",
              onDelete: (int ? id){
                _deleteTask(id);

              },
              onEdit:()=>_loadTask()
              ,
                  ),
          ),
        ),
      ],
    );
  }

  void _loadTask() async {
    setState(() {
      isLoading = true;
    });

    // await Future.delayed(Duration(milliseconds: 200));
    final finaltask =  PreferencesManager().getString("tasks");
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;

      setState(() {
        todoTasks = taskAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .where((element) => element.WorkIsDone == false)
            .toList();
      });
    }

    setState(() {
      isLoading = false;
    });
  }
  _deleteTask(int? id)async{
    List<TaskModel> tasks=[];
    if(id==null)return;

    final finaltask = PreferencesManager().getString("tasks");

    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;
      tasks=taskAfterDecode.map((e)=>TaskModel.fromJson(e)).toList();
      tasks.removeWhere((e)=>e.id==id);


      setState(() {
        todoTasks.removeWhere((tasks)=>tasks.id==id);

      });
      final updateTask=tasks.map((e)=>e.Tojson()).toList();
      PreferencesManager().setString("tasks", jsonEncode(updateTask));
    }
  }
}
