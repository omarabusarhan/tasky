import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasky/screens/add_task_Screen.dart';
import '../core/services/preferences.dart';
import '../core/theme/theme_controller.dart';
import '../models/task_model.dart';
import '../widgets/achieved_tasks.dart';
import '../widgets/hige_priorrity_tasks_widget.dart';
import '../widgets/slaver_task_list_widget.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username = "defult";
  List<TaskModel> tasks = [];
  bool isLoading = true;
  bool DarkMode = false;
  int totalTssks = 0;
  int totaldoneTssks = 0;
  double precent = 0;
  String? user_image_path;

  @override
  void initState() {
    super.initState();
    _loadTask();
    getUserName();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: user_image_path == null
                            ? AssetImage("lib/assist/person.png")
                            : FileImage(File(user_image_path!)),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Good Evening ,${username}.",
                            style: Theme
                                .of(context)
                                .textTheme
                                .titleMedium,
                          ),
                          Text(
                            "One task at a time.One step \ncloser",
                            style: Theme
                                .of(context)
                                .textTheme
                                .titleSmall,


                          ),
                        ],
                      ),
                      Spacer(),
                      ////////////////////////////////////////////

                      ValueListenableBuilder(

                        valueListenable: themeController.themeNotifier,
                        builder: (BuildContext context, value, Widget? child) {
                          value: value == ThemeMode.dark;

                          return IconButton(onPressed: () async {
                          }, icon: Icon(Icons.sunny));
                        //   return IconButton(
                        //     onPressed: () {
                        //       setState(() {
                        //         DarkMode = !DarkMode;
                        //       });
                        //     },
                        //     icon: DarkMode == false
                        //         ? Icon(Icons.wb_sunny_outlined,
                        //         color: Color(0xfffffcfc))
                        //         : SvgPicture.asset("lib/assist/moon.svg"),
                        //   )
                        //   ;
                        },
                      ),

                      ///////////////////////////////
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                      "Yuhuu ,Your work Is ",
                      style: Theme
                          .of(context)
                          .textTheme
                          .displayLarge
                  ),
                  Row(
                    children: [
                      Text(
                          "almost done ! ",
                          style: Theme
                              .of(context)
                              .textTheme
                              .displayLarge
                      ),
                      SvgPicture.asset("lib/assist/hand.svg"),
                    ],
                  ),

                  ///
                  SizedBox(height: 8),
                  AchievedTasks(
                    totaldoneTssks: totaldoneTssks,
                    totalTssks: totalTssks,
                    precent: precent,
                  ),

                  SizedBox(height: 8),
                  HigePriorrityTasks(
                    onTap: (bool? value, int? index) {
                      _doneTask(value, index);
                    },
                    tasks: tasks,
                    refresh: () {
                      _loadTask();
                    },
                  ),

                  SizedBox(height: 14),
                  Text(
                    "My Tasks",
                    style: Theme.of(context).textTheme.labelSmall
                  ),
                  SizedBox(height: 8),
                ],
              )

              ,
            ),
            isLoading == true
                ? SliverToBoxAdapter(
              child: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            )
                : SlaverTaskListWidget(


              tasks: tasks,
              onTap: (bool? value, int? index) {
                _doneTask(value, index);
              },
              onDelete: (int? id){
                _deleteTask(id);
              },
              emptyMessge: "No Data",
                onEdit:()=>_loadTask()

            ),

          ],
        ),
      )


      , floatingActionButton: SizedBox(
      height: 40,
      child: FloatingActionButton.extended(
        onPressed: () async {
          final bool? result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) {
                return AddNewTask();
              },
            ),
          );
          if (result != null && result) _loadTask();
        },


        label: Text("Add New Task",),
        icon: Icon(Icons.add),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    ),
    );
  }

  void getUserName() async {

    setState(() {
      username =PreferencesManager().getString("username");
    });
  }

  void _loadTask() async {
    setState(() {
      isLoading = true;
    });
    // await Future.delayed(Duration(milliseconds: 10));
    user_image_path=PreferencesManager().getString("user_image");

    final finaltask = PreferencesManager().getString("tasks");
    if (finaltask != null) {
      final taskAfterDecode = jsonDecode(finaltask) as List<dynamic>;

      setState(() {
        tasks = taskAfterDecode.map((element) {
          return TaskModel.fromJson(element);
        }).toList();
        _calculatepercent();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  void _calculatepercent() {
    totalTssks = tasks.length;
    totaldoneTssks = tasks
        .where((e) => e.WorkIsDone == true)
        .length;
    precent = totalTssks == 0 ? 0 : totaldoneTssks / totalTssks;
  }

  Future<void> _doneTask(bool? value, int? index) async {
    setState(() {
      tasks[index!].WorkIsDone = value ?? false;
      _calculatepercent();
    });
    final updatedTask = tasks.map((element) => element.Tojson()).toList();

    PreferencesManager().setString("tasks", (jsonEncode(updatedTask)));
  }
  //todo:usama delete this code from here
  Future<void> _deleteTask(int? id) async {
 if(id==null)return;
 setState(() {
   tasks.removeWhere((tasks)=>tasks.id==id);
   _calculatepercent();
 });
 final updatedTask=tasks.map((e)=>e.Tojson()).toList();
 PreferencesManager().setString("tasks", jsonEncode(updatedTask));
  }
//  to here
}
