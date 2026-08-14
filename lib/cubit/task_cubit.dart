import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:to_do_app/models/task_model.dart';
import 'package:uuid/uuid.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  void addTask(String title) {
    TaskModel model = TaskModel(
      id: Uuid().v4(),
      title: title,
      isCompleted: false,
    );
    if (title != "") {
      emit(UpdateTask(tasksList: List.from(state.tasksList)..add(model)));
    }
  }

  void removeTask(String id) {
    final List<TaskModel> newList = state.tasksList
        .where((task) => task.id != id)
        .toList();

    emit(UpdateTask(tasksList: newList));
  }

  void checkTask(String id) {
    final List<TaskModel> newList = state.tasksList.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      } else {
        return task;
      }
    }).toList();
    emit(UpdateTask(tasksList: newList));
  }

  void editTask() {
    //ToDo: Implement soon!!
  }
}
