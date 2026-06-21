import 'package:flutter/material.dart';
import '../main.dart';
import '../models/tarefa.dart';
import '../storage.dart';
import '../widgets/dialog_tarefa.dart';

class TaskListScreen extends StatefulWidget {
  final DateTime date;
  const TaskListScreen({super.key, required this.date});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  static const _months = [
    'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
    'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ'
  ];

  void _addTask(String title) {
    setState(() {
      AppRepository.instance.addTask(Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        date: widget.date,
      ));
    });
  }

  void _toggleTask(Task task) =>
      setState(() => AppRepository.instance.toggleCompleted(task));

  void _removeTask(Task task) =>
      setState(() => AppRepository.instance.removeTask(task));

  @override
  Widget build(BuildContext context) {
    final tasks = AppRepository.instance.tasksForDate(widget.date);
    final dateLabel =
        '${widget.date.day.toString().padLeft(2, '0')} ${_months[widget.date.month - 1]} ${widget.date.year}';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: AppColors.orange),
        ),
        title: Text(
          dateLabel,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            fontSize: 14,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(color: AppColors.divider, height: 1),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => AddTaskDialog(onAdd: _addTask),
          );
        },
        child: Container(
          width: 52,
          height: 52,
          color: AppColors.orange,
          child: const Icon(Icons.add, color: Colors.black, size: 28),
        ),
      ),
      body: tasks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    '—',
                    style: TextStyle(
                        color: AppColors.textSecondary, fontSize: 32),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'NENHUMA TAREFA',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      letterSpacing: 3,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: tasks.length,
              separatorBuilder: (_, __) =>
                  Divider(color: AppColors.divider, height: 1),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Dismissible(
                  key: Key(task.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    color: AppColors.orangeDim,
                    child: const Text(
                      'REMOVER',
                      style: TextStyle(
                        color: AppColors.orange,
                        letterSpacing: 2,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  onDismissed: (_) => _removeTask(task),
                  child: Container(
                    color: AppColors.background,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 18),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => _toggleTask(task),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: task.completed
                                  ? AppColors.orange
                                  : Colors.transparent,
                              border: Border.all(
                                color: task.completed
                                    ? AppColors.orange
                                    : AppColors.textSecondary,
                                width: 1.5,
                              ),
                            ),
                            child: task.completed
                                ? const Icon(Icons.check,
                                    color: Colors.black, size: 14)
                                : null,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            task.title,
                            style: TextStyle(
                              color: task.completed
                                  ? AppColors.textSecondary
                                  : AppColors.textPrimary,
                              decoration: task.completed
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              fontSize: 14,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _removeTask(task),
                          child: const Text(
                            '×',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
