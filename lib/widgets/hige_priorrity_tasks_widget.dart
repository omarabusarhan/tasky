import 'package:flutter/material.dart';
import '../core/theme/custom_svg_pic.dart';
import '../core/theme/theme_controller.dart';
import '../core/widgets/custom_check_box.dart';
import '../models/task_model.dart';
import '../screens/hige_priority_screen.dart';
class HigePriorrityTasks extends StatelessWidget {
  const HigePriorrityTasks({
    super.key,

    required this.onTap,
    required this.tasks,
    required this.refresh,
  });

  final Function(bool?, int?) onTap;
  final Function refresh;

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: themeController.themeNotifier.value == ThemeMode.light
            ? Border.all(color: Color(0xffD1DAD6))
            : Border.all(color: Colors.transparent),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "High Priority Tasks",
                    style: TextStyle(fontSize: 15, color: Color(0xff15B86C)),
                  ),
                ),

                ...tasks.reversed.where((e) => e.is_High_Priority).take(4).map((
                  element,
                ) {
                  return Row(
                    children: [
                      CustomCheckBox(
                        value: element.WorkIsDone,
                        onChanged: (bool? value) {
                          final index = tasks.indexWhere(
                            (e) => e.id == element.id,
                          );
                          onTap(value, index);
                        },
                      ),

                      Expanded(
                        child: Text(
                          "${element.taskName}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,

                          style: element.WorkIsDone
                              ? Theme.of(context).textTheme.titleLarge
                              : Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: !tasks.isEmpty
                ? EdgeInsets.only(bottom: 8, right: 12)
                : EdgeInsets.only(bottom: 5, right: 12),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                // Color(0xff282828)
                border:themeController.isDark()
                    ? Border.all(color: Color(0xff6E6E6E)):Border.all(color: Color(0xffD1DAD6)),

                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                onPressed: () async {
                  // final result =
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => HigePriorityScreen(),
                    ),
                  );
                  refresh();
                },
                icon:
                CustomSvgPic(
                  path:"lib/assist/sahem.svg",
                  width: 14,
                  height: 14,
                ),
                // SvgPicture.asset(
                //   "lib/assist/sahem.svg",
                //   height: 14,
                //   width: 14,
                //   colorFilter: ColorFilter.mode(
                //     Theme.of(context).colorScheme.secondary,
                //     BlendMode.srcIn,
                //   ),
                // ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
