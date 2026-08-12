import 'package:flutter/material.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/widgets/task_item_widget.dart';

class SlaverTaskListWidget extends StatelessWidget {
  const SlaverTaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    this.emptyMessge, required this.onDelete, required this.onEdit,
  });

  final Function(bool?, int?) onTap;
  final Function(int?) onDelete;
  final Function onEdit;

  final List<TaskModel> tasks;
  final String? emptyMessge;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? SliverToBoxAdapter(
            child: Center(
              child: Text(
                emptyMessge ?? "No data",
                  style:Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.normal)
              ),
            ),
          )
        : SliverPadding(
            padding: EdgeInsets.only(bottom: 80),
            sliver: SliverList.separated(
              itemCount: tasks.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: TaskItemWidget(
                    model: tasks[index], index: index, onTap:onTap,onDelete: (int id){
onDelete(id);
                  },
                  onEdit: ()=> onEdit(),
                  )
                  //
                 // here
                  //
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 5);
              },
            ),
          );
  }
}
