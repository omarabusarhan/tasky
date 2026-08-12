import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/services/preferences.dart';
import '../core/theme/theme_controller.dart';
import '../models/task_model.dart';
import '../widgets/task_list_widget.dart';

class CompliteTasksScreen extends StatefulWidget {
  const CompliteTasksScreen({super.key});

  @override
  State<CompliteTasksScreen> createState() => _CompliteTasksScreenState();
}

class _CompliteTasksScreenState extends State<CompliteTasksScreen> {
  List<TaskModel> completeTasks = [];

  bool isLoading = true;

  void initState() {
    setState(() {
      _loadTask();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text(
            "Completed Tasks",
            style:Theme.of(context).textTheme.labelSmall

    ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: isLoading == true
                ? Center(
              child: CircularProgressIndicator(color:themeController.isDark()
                  ? Colors.white:Colors.black),
            )
                : TaskListWidget(

                    tasks: completeTasks,
                    onTap: (bool? value, int? index) async {
                      setState(() {
                        completeTasks[index!].WorkIsDone = value ?? true;
                      });

                      final allData = PreferencesManager().getString("tasks");
                      if (allData != null) {
                        List<TaskModel> allDataList =
                            (jsonDecode(allData) as List)
                                .map((element) => TaskModel.fromJson(element))
                                .toList();
                        final newIndex = allDataList.indexWhere(
                          (e) => e.id == completeTasks[index!].id,
                        );
                        allDataList[newIndex].WorkIsDone =
                            completeTasks[index!].WorkIsDone;
                        await PreferencesManager().setString(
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

    // await Future.delayed(Duration(milliseconds: 10));
    final finaltask = PreferencesManager().getString("tasks");
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;

      setState(() {
        completeTasks = taskAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .where((element) => element.WorkIsDone == true)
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
        completeTasks.removeWhere((tasks)=>tasks.id==id);

      });
      final updateTask=tasks.map((e)=>e.Tojson()).toList();
      PreferencesManager().setString("tasks", jsonEncode(updateTask));
    }
  }

}
