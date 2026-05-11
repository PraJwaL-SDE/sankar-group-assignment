import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../services/quote_service.dart';
import '../models/task_model.dart';

enum TaskFilter { all, completed, incomplete }
enum TaskSort { newest, oldest }

class TaskViewModel extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final QuoteService _quoteService = QuoteService();

  Map<String, String>? _quote;
  bool _isQuoteLoading = true;
  String? _quoteError;
  
  TaskFilter _filter = TaskFilter.all;
  TaskSort _sort = TaskSort.newest;

  Map<String, String>? get quote => _quote;
  bool get isQuoteLoading => _isQuoteLoading;
  String? get quoteError => _quoteError;
  TaskFilter get filter => _filter;
  TaskSort get sort => _sort;

  Stream<List<TaskModel>> get tasksStream {
    return _firestoreService.getTasks().map((tasks) {
      // Apply Filter
      List<TaskModel> filteredTasks = List.from(tasks);
      if (_filter == TaskFilter.completed) {
        filteredTasks = filteredTasks.where((t) => t.isCompleted).toList();
      } else if (_filter == TaskFilter.incomplete) {
        filteredTasks = filteredTasks.where((t) => !t.isCompleted).toList();
      }

      // Apply Sort
      filteredTasks.sort((a, b) {
        if (_sort == TaskSort.newest) {
          return b.createdAt.compareTo(a.createdAt);
        } else {
          return a.createdAt.compareTo(b.createdAt);
        }
      });
      
      return filteredTasks;
    });
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSort(TaskSort sort) {
    _sort = sort;
    notifyListeners();
  }

  Future<void> loadQuote() async {
    _isQuoteLoading = true;
    _quoteError = null;
    notifyListeners();
    
    try {
      _quote = await _quoteService.fetchRandomQuote();
      _isQuoteLoading = false;
    } catch (e) {
      _quoteError = "Failed to load quote. Check your connection.";
      _isQuoteLoading = false;
    }
    notifyListeners();
  }

  Future<void> addTask(String title, String description, DateTime dueDate) async {
    await _firestoreService.addTask(title, description, dueDate);
  }

  Future<void> updateTask(String id, String title, String description, DateTime dueDate) async {
    await _firestoreService.updateTask(id, title, description, dueDate);
  }

  Future<void> updateTaskStatus(String id, bool isCompleted) async {
    await _firestoreService.updateTaskStatus(id, isCompleted);
  }

  Future<void> deleteTask(String id) async {
    await _firestoreService.deleteTask(id);
  }
}
