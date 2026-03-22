import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskItemWidget extends StatelessWidget {
  final TaskEntity task;

  const TaskItemWidget({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      /// ValueKey prevent rebuilding of all the items in list and update only for which task.id or task.title changed
      ///
      key: ValueKey(task.id ?? task.title),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        if (task.id != null) {
          context.read<TaskBloc>().add(TaskEvent.deleteTask(task.id!));
        }
      },
      child: ListTile(
        title: Text(task.title ?? "", style: TextStyle(decoration: task.completed ? TextDecoration.lineThrough : null)),
        visualDensity: VisualDensity.compact,
        tileColor: Theme.of(context).colorScheme.surfaceContainer,
        contentPadding: EdgeInsets.zero,
        leading: Checkbox(
          value: task.completed,
          onChanged: (_) {
            context.read<TaskBloc>().add(TaskEvent.toggleComplete(task));
          },
        ),
      ),
    );
  }
}
