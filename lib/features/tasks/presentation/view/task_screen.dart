import 'package:azodha/core/di/injection.dart';
import 'package:azodha/features/tasks/domain/entities/task_entity.dart';
import 'package:azodha/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:azodha/features/tasks/presentation/widgets/task_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  static String get routeName => "/task";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => getIt<TaskBloc>(), child: const TaskScreen());
  }
}

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TaskBloc>().add(const TaskEvent.fetchTasks());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
        actions: [
          IconButton(
            onPressed: () => context.read<TaskBloc>().add(const TaskEvent.clearCache()),
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear Cache',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocConsumer<TaskBloc, TaskState>(
          listener: (context, state) {
            /// If listener have multiple states to listen, we should consider to move it to a separate method for more cleaner code.
            state.whenOrNull(
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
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
                    ElevatedButton(onPressed: () => context.read<TaskBloc>().add(const TaskEvent.fetchTasks()), child: const Text("Retry")),
                  ],
                ),
              ),
              success: (tasks, searchQuery) {
                return Column(
                  children: [
                    const SizedBox(height: 12),
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search tasks...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      onChanged: (value) {
                        context.read<TaskBloc>().add(TaskEvent.searchTasks(value));
                      },
                    ),
                    const SizedBox(height: 16),
                    if (tasks.isEmpty && (searchQuery ?? '').isNotEmpty) ...[
                      Expanded(child: Center(child: Text("No results found"))),
                    ] else ...[
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            context.read<TaskBloc>().add(const TaskEvent.fetchTasks());
                            _searchController.clear();
                          },
                          child: ListView.separated(
                            itemCount: tasks.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              return TaskItemWidget(task: tasks[index]);
                            },
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => _showAddTaskDialog(context), child: const Icon(Icons.add)),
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
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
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
