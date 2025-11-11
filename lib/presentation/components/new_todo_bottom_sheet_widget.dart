import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_flutter/presentation/viewmodel/TodoViewModel.dart';

import '../../domain/models/TodoModel.dart';
import 'custom_text_field.dart';

class NewTodoBottomSheet extends StatefulWidget {
  final TodoModel? item;

  const NewTodoBottomSheet({super.key, this.item});

  @override
  State<NewTodoBottomSheet> createState() => _NewTodoBottomSheetState();
}

class _NewTodoBottomSheetState extends State<NewTodoBottomSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.item?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.item?.description ?? '',
    );

    _isButtonEnabled =
        _titleController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() {
      _isButtonEnabled =
          _titleController.text.isNotEmpty &&
          _descriptionController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewmodel = context.read<TodoViewModel>();
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          CustomTextField(
            controller: _titleController,
            label: "Title",
            singleLine: true,
            onValueChange: (value) {
              _titleController.text = value;
              _titleController.selection = TextSelection.collapsed(
                offset: value.length,
              );
              _onChanged();
            },
          ),
          const SizedBox(height: 12),
          CustomTextField(
            controller: _descriptionController,
            label: 'Description',
            singleLine: false,
            onValueChange: (value) {
              _descriptionController.text = value;
              _descriptionController.selection = TextSelection.collapsed(
                offset: value.length,
              );
              _onChanged();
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
                _isButtonEnabled
                    ? () {
                      final newTodo = TodoModel(
                        id: DateTime.now().millisecondsSinceEpoch,
                        title: _titleController.text.trim(),
                        description: _descriptionController.text.trim(),
                      );
                      viewmodel.addTodo(newTodo);
                      Navigator.pop(context);
                    }
                    : null,
            child: Text(widget.item == null ? 'Add' : 'Update'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
