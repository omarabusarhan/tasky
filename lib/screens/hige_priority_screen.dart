import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/services/preferences.dart';
import '../models/task_model.dart';
import '../widgets/task_list_widget.dart';

class HigePriorityScreen extends StatefulWidget {
  const HigePriorityScreen({super.key});

  @override
  State<HigePriorityScreen> createState() => _HigePriorityScreenState();
}

class _HigePriorityScreenState extends State<HigePriorityScreen> {
  List<TaskModel> HigePriorityTasks = [];

  bool isLoading = true;

  void initState() {
    super.initState();
    _loadTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("High Priority Tasks")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLoading == true
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : TaskListWidget(
                tasks: HigePriorityTasks,
                onTap: (bool? value, int? index) async {
                  setState(() {
                    HigePriorityTasks[index!].WorkIsDone = value ?? false;
                  });

                  final allData = PreferencesManager().getString("tasks");
                  if (allData != null) {
                    List<TaskModel> allDataList = (jsonDecode(allData) as List)
                        .map((element) => TaskModel.fromJson(element))
                        .toList();
                    final newIndex = allDataList.indexWhere(
                      (e) => e.id == HigePriorityTasks[index!].id,
                    );
                    allDataList[newIndex].WorkIsDone =
                        HigePriorityTasks[index!].WorkIsDone;
                    //TODO:why dose it work like this???
                    await PreferencesManager().setString(
                      "tasks",
                      jsonEncode(allDataList.map((e) => e.Tojson()).toList()),
                    );
                    _loadTask();
                  }
                },
                emptyMessge: "No Tasks Found",
                onDelete: (int? id) {
                  _deleteTask(id);
                },
                onEdit: () => _loadTask(),
              ),
      ),
    );
  }

  void _loadTask() async {
    setState(() {
      isLoading = true;
    });

    final finaltask = PreferencesManager().getString("tasks");

    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;

      setState(() {
        HigePriorityTasks = taskAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .where((element) => element.is_High_Priority == true)
            .toList();
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  _deleteTask(int? id) async {
    List<TaskModel> tasks = [];
    if (id == null) return;

    final finaltask = PreferencesManager().getString("tasks");

    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;
      tasks = taskAfterDecode.map((e) => TaskModel.fromJson(e)).toList();
      tasks.removeWhere((e) => e.id == id);

      setState(() {
        HigePriorityTasks.removeWhere((tasks) => tasks.id == id);
      });
      final updateTask = tasks.map((e) => e.Tojson()).toList();
      PreferencesManager().setString("tasks", jsonEncode(updateTask));
    }
  }
}
