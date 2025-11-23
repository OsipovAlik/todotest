import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:todotest/models/todo.dart';
import 'package:todotest/theme/color_theme.dart';
import 'package:todotest/theme/text_theme.dart';
import 'package:uuid/uuid.dart';
import '../providers/todo_provider.dart';

class CreateTaskBottomSheet extends StatefulWidget {
  final String status; // в какую категорию добавляем: todo, in_progress...

  const CreateTaskBottomSheet({super.key, required this.status});

  @override
  State<CreateTaskBottomSheet> createState() => _CreateTaskBottomSheetState();
}

class _CreateTaskBottomSheetState extends State<CreateTaskBottomSheet> {
  final titleController = TextEditingController();
  String? selectedDate;

  _addTask() {
    if (titleController.text.isEmpty || selectedDate == null) {
      return;
    }

    final model = Todo(
      id: Uuid().v4(),
      title: titleController.text,
      done: false,
      status: widget.status,
    );

    context.read<TodoProvider>().addTodo(model);

    Navigator.pop(context);
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2022),
      lastDate: DateTime(2035),
      initialDate: now,
    );

    if (picked != null) {
      setState(() {
        selectedDate =
            "${picked.day.toString().padLeft(2, '0')}.${picked.month.toString().padLeft(2, '0')}.${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Создание задачи",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.white,
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.close),
              ),
            ],
          ),

          const SizedBox(height: 22),

          TextField(
            controller: titleController,
            decoration: InputDecoration(
              labelStyle: ThemeText.b12,
              labelText: 'Задача',
              hintText: "Введите название задачи",
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
            ),
          ),

          const SizedBox(height: 18),

          TextFormField(
            readOnly: true,
            onTap: () async {
              await _pickDate(context);
            },
            controller: TextEditingController(text: selectedDate ?? ""),
            decoration: InputDecoration(
              labelStyle: ThemeText.b12,
              labelText: "Дата завершения",
              hintText: "Выберите",
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(12),
                child: SvgPicture.asset(
                  'lib/assets/svg/calendar.svg',
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyColors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text("Отмена", style: ThemeText.b16),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _addTask();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text("Применить", style: ThemeText.w16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
