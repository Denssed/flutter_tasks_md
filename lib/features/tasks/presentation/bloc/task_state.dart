import '../../domain/entities/task.dart';

abstract class TaskState {
  const TaskState();
}

// Estado inicial
class TaskInitial extends TaskState {}

// Estado de carga
class TaskLoading extends TaskState {}

// Estado con datos
class TaskLoaded extends TaskState {
  final List<Task> tasks;
  
  const TaskLoaded(this.tasks);
  
  @override
  List<Object> get props => [tasks];
}

// Estado de error
class TaskError extends TaskState {
  final String message;
  
  const TaskError(this.message);
  
  @override
  List<Object> get props => [message];
}

// Estado de operación exitosa
class TaskOperationSuccess extends TaskState {
  final String message;
  
  const TaskOperationSuccess(this.message);
  
  @override
  List<Object> get props => [message];
}