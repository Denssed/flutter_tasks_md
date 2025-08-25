import '../../domain/entities/task.dart';

abstract class TaskEvent {
  const TaskEvent();
}

// Cargar todas las tareas
class LoadTasks extends TaskEvent {}

// Agregar nueva tarea
class AddTask extends TaskEvent {
  final String title;
  final String? description;
  final bool isCompleted;
  
  const AddTask({
    required this.title,
    this.description,
    this.isCompleted = false,
  });
  
  @override
  List<Object> get props => [title, description ?? '', isCompleted];
}

// Cambiar estado de completado
class ToggleTaskCompletion extends TaskEvent {
  final String taskId;
  
  const ToggleTaskCompletion(this.taskId);
  
  @override
  List<Object> get props => [taskId];
}

// Eliminar tarea
class DeleteTask extends TaskEvent {
  final String taskId;
  
  const DeleteTask(this.taskId);
  
  @override
  List<Object> get props => [taskId];
}