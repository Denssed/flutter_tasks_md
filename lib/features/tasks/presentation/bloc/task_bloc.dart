import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/toggle_task_completition.dart';
import '../../data/repositories/task_repository_impl.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepositoryImpl _taskRepository;
  
  TaskBloc({required TaskRepositoryImpl taskRepository})
      : _taskRepository = taskRepository,
        super(TaskInitial()) {
    
    // Registrar manejadores de eventos
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
    on<DeleteTask>(_onDeleteTask);
  }

  // Manejador para cargar tareas
  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    try {
      emit(TaskLoading());
      
      final tasks = await _taskRepository.getAllTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError('Error al cargar tareas: $e'));
    }
  }

  // Manejador para agregar tarea
  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    try {
      final task = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        description: event.description,
        isCompleted: event.isCompleted,
      );
      
      await _taskRepository.addTask(task);
      
      // Recargar la lista de tareas
      add(LoadTasks());
      
      emit(TaskOperationSuccess('Tarea agregada exitosamente'));
    } catch (e) {
      emit(TaskError('Error al agregar tarea: $e'));
    }
  }

  // Manejador para cambiar estado de completado
  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletion event, 
    Emitter<TaskState> emit
  ) async {
    try {
      await _taskRepository.toggleTaskCompletion(event.taskId);
      
      // Recargar la lista de tareas
      add(LoadTasks());
      
      emit(TaskOperationSuccess('Estado de tarea actualizado'));
    } catch (e) {
      emit(TaskError('Error al actualizar tarea: $e'));
    }
  }

  // Manejador para eliminar tarea
  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    try {
      await _taskRepository.deleteTask(event.taskId);
      
      // Recargar la lista de tareas
      add(LoadTasks());
      
      emit(TaskOperationSuccess('Tarea eliminada exitosamente'));
    } catch (e) {
      emit(TaskError('Error al eliminar tarea: $e'));
    }
  }
}