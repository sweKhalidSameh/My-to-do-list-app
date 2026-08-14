import 'package:flutter/material.dart';
import 'package:to_do_app/cubit/task_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final TextEditingController controller = TextEditingController();

  Widget _buildTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: "Add task",
          hintStyle: TextStyle(color: Colors.grey),
          filled: true,
          fillColor: const Color.fromARGB(32, 68, 137, 255),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 202, 222, 255),
        appBar: AppBar(
          title: Text(
            "To do list",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 3, 82, 148),
        ),
        body: BlocProvider(
          create: (context) => TaskCubit(),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              return Column(
                children: [
                  SizedBox(height: 20),
                  _buildTextField(),
                  SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.tasksList.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            state.tasksList[index].title,
                            style: TextStyle(
                              decoration: state.tasksList[index].isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          leading: Checkbox(
                            activeColor: Colors.blueAccent,
                            value: state.tasksList[index].isCompleted,
                            onChanged: (value) {
                              context.read<TaskCubit>().checkTask(
                                state.tasksList[index].id,
                              );
                            },
                          ),
                          trailing: IconButton(
                            onPressed: () {
                              context.read<TaskCubit>().removeTask(
                                state.tasksList[index].id,
                              );
                            },
                            icon: Icon(Icons.delete),
                          ),
                        );
                      },
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.bottomEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          iconColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 26),
                        ),
                        onPressed: () {
                          context.read<TaskCubit>().addTask(controller.text);
                          controller.clear();
                        },
                        child: Icon(Icons.add),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
