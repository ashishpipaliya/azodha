import 'package:azodha/core/di/injection.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  static String get routeName => "/task";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TaskBloc>(),
      child: const TaskScreen(),
    );
  }
}

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(const TaskEvent.fetchTasks());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tasks")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocConsumer<TaskBloc, TaskState>(
          listener: (context, state) {
            /// If listener have multiple states to listen, we should consider to move it to a separate method for more cleaner code.
            state.whenOrNull(
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message), backgroundColor: Colors.red),
                );
              },
            );
          },
          builder: (context, state) {
            /// We can use switch expressions as well instead of state.when or state.maybeWhen.
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<TaskBloc>().add(
                        const TaskEvent.fetchTasks(),
                      ),
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
              success: (tasks) => RefreshIndicator(
                onRefresh: () async {
                  context.read<TaskBloc>().add(const TaskEvent.fetchTasks());
                },
                child: ListView.separated(
                  itemCount: tasks.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return Dismissible(
                      key: ValueKey(task.id ?? index.toString()),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        color: Colors.red,
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        if (task.id != null) {
                          context.read<TaskBloc>().add(
                            TaskEvent.deleteTask(task.id!),
                          );
                        }
                      },
                      child: ListTile(
                        title: Text(
                          task.title ?? "",
                          style: TextStyle(
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        visualDensity: VisualDensity.compact,
                        tileColor: Theme.of(
                          context,
                        ).colorScheme.surfaceContainer,
                        contentPadding: EdgeInsets.zero,
                        leading: Checkbox(
                          value: task.completed,
                          onChanged: (_) {
                            context.read<TaskBloc>().add(
                              TaskEvent.toggleComplete(task),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('New Task'),
          content: TextField(
            controller: titleController,
            decoration: const InputDecoration(hintText: 'Enter task title'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final title = titleController.text.trim();
                if (title.isNotEmpty) {
                  final newTask = TaskEntity(id: null, title: title);
                  context.read<TaskBloc>().add(TaskEvent.addTask(newTask));
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
