import 'package:flutter/material.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/task_item_widget.dart';

class TaskListWidget extends StatelessWidget {
  const TaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    this.emptyMessge,
    required this.onDelete, required this.onEdit,
  });

  final Function(bool?, int?) onTap;
  final Function(int?) onDelete;
  final Function onEdit;

  final List<TaskModel> tasks;
  final String? emptyMessge;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? Center(
            child: Text(
              emptyMessge ?? "No data",
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.normal),
            ),
          )
        : ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.only(bottom: 50),
            itemCount: tasks.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: TaskItemWidget(
                  onEdit: ()=> onEdit(),

                  onDelete: (int id) {
                    onDelete(id);
                  },
                  model: tasks[index],
                  index: index,
                  onTap: onTap,
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 5);
            },
          );
  }
}
