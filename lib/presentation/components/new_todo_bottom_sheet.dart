import 'package:flutter/material.dart';
import 'package:todo_flutter/domain/models/TodoModel.dart';
import 'package:todo_flutter/presentation/components/custom_text_field.dart';

Future<void> showNewTodoBottomSheet({
  required BuildContext context,
  TodoModel? item,
  required void Function(String title, String description) onSubmit,
}) async {
  final titleController = TextEditingController(text: item?.title ?? '');
  final descriptionController = TextEditingController(
    text: item?.description ?? '',
  );
  bool isButtonEnabled =
      (item != null && item.title.isNotEmpty && item.description.isNotEmpty);

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Color(0xFFF79E89),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                CustomTextField(
                  value: titleController.text,
                  label: "Title",
                  singleLine: true,
                  onValueChange: (value) {
                    titleController.text = value;
                    setState(() {
                      isButtonEnabled =
                          titleController.text.isNotEmpty &&
                          descriptionController.text.isNotEmpty;
                    });
                  },
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  value: descriptionController.text,
                  label: 'Description',
                  singleLine: false,
                  onValueChange: (value) {
                    descriptionController.text = value;
                    setState(() {
                      isButtonEnabled =
                          titleController.text.isNotEmpty &&
                          descriptionController.text.isNotEmpty;
                    });
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFFFF6B6B),
                  ),
                  onPressed:
                      isButtonEnabled
                          ? () {
                            onSubmit(
                              titleController.text.trim(),
                              descriptionController.text.trim(),
                            );
                            Navigator.pop(context);
                          }
                          : null,
                  child: Text(item == null ? 'Add' : 'Update'),
                ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
      );
    },
  );
}
