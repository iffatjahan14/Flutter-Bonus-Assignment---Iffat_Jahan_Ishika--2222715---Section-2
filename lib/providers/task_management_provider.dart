import 'package:flutter/material.dart';
import '../models/card_data_model.dart';

class TaskManagementProvider with ChangeNotifier {
  List<CardDataModel> tasks = [
    CardDataModel(title: "Task A", subtitle: "First task"),
    CardDataModel(title: "Task B", subtitle: "Second task", icon: Icons.star),
    CardDataModel(title: "Task C", subtitle: "Third task"),
  ];

  void addTaskAuto() {
    tasks.add(
      CardDataModel(
        title: "Task ${tasks.length + 1}",
        subtitle: "Auto generated task",
        icon: Icons.task,
      ),
    );
    notifyListeners();
  }
}