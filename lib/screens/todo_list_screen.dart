import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:todotest/screens/create_task_bottomsheet.dart';
import 'package:todotest/theme/text_theme.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_item.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();
    final statuses = ["created", "in_progress", "done"];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('ToDo', style: ThemeText.b22b),
                  ElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return Padding(
                            padding: MediaQuery.of(context).viewInsets,
                            child: const CreateTaskBottomSheet(status: "todo"),
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF007D88),
                      minimumSize: Size(48, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: SvgPicture.asset('lib/assets/svg/add.svg'),
                  ),
                ],
              ),
              SizedBox(height: 16),

              Expanded(
                child: ListView(
                  children: ["created", "in_progress", "done"].map((status) {
                    final tasks = provider.todos
                        .where((t) => t.status == status)
                        .toList();
                    if (tasks.isEmpty) return SizedBox.shrink();

                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          dividerColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                        ),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          childrenPadding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 12,
                            top: 20,
                          ),

                          collapsedBackgroundColor: Colors.white,

                          title: Text(
                            status == "created"
                                ? "К выполнению"
                                : status == "in_progress"
                                ? "В работе"
                                : "Выполнено",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1C1C1E),
                            ),
                          ),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFE5E5EA),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  tasks.length.toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.black54,
                              ),
                            ],
                          ),

                          initiallyExpanded: true,

                          children: tasks
                              .map(
                                (todo) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6.0,
                                  ),
                                  child: TodoItem(todo: todo),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
