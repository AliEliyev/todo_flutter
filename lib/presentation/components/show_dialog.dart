import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_flutter/domain/models/FilterOption.dart';
import 'package:todo_flutter/presentation/components/filter_dialog.dart';
import 'package:todo_flutter/presentation/viewmodel/TodoViewModel.dart';

Future<void> showFilterDialog({
  required BuildContext context,
}) async {
  await showDialog(
    context: context,
    builder: (BuildContext context) {
     return FilterDialog();
    },
  );
}
