import 'package:flutter/material.dart';
import '../../domain/models/TodoModel.dart';


class TodoUiItem extends StatelessWidget {

  final TodoModel item;
  final void Function(TodoModel) onClickDelete;
  final void Function(TodoModel) onClickCheckbox;

  const TodoUiItem({
    super.key,
    required this.item,
    required this.onClickDelete,
    required this.onClickCheckbox,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        color: item.isCompleted ? Color(0xFFF79E89) : Color(0xFFF76C6A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                      flex: 1,
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            decoration: item.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                            color: Colors.white
                        ),
                      )
                  ),
                  Checkbox(
                    value: item.isCompleted,
                    onChanged: (_) => onClickCheckbox(item.copyWith(isCompleted: !item.isCompleted)),
                    checkColor: const Color(0xFFFF6B6B),
                    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return const Color(0xFFFF6B6B); // disabled colors
                      }
                      if (states.contains(WidgetState.selected)) {
                        return Colors.white; // checkedBoxColor
                      }
                      return const Color(0xFFFF6B6B); // uncheckedBoxColor
                    }),
                    side: WidgetStateBorderSide.resolveWith((states) {
                      if (states.contains(WidgetState.disabled)) {
                        return const BorderSide(color: Color(0xFFFF6B6B)); // disabled border
                      }
                      return const BorderSide(color: Colors.white); // normal border
                    }),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                      flex: 1,
                      child: Text(
                        item.description,
                        style: TextStyle(
                            fontSize: 14,
                            decoration: item.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                            color: Colors.white
                        ),
                      )
                  ),
                  IconButton(
                      onPressed: () => onClickDelete(item),
                      icon: Icon(
                          Icons.delete,
                          color: Colors.white
                      )
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

