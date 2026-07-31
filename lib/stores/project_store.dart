import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobx/mobx.dart';
import '../models/project_model.dart';

part 'project_store.g.dart';

class ProjectStore = _ProjectStore with _$ProjectStore;

abstract class _ProjectStore with Store {
  @observable
  ObservableList<ProjectModel> projects = ObservableList<ProjectModel>();

  @observable
  bool isLoading = false;

  @action
  Future<void> fetchProjects() async {
    isLoading = true;
    try {
      final snapshot = await FirebaseFirestore.instance.collection('projects').get();
      final loaded = snapshot.docs
          .map((doc) => ProjectModel.fromFirestore(doc.id, doc.data()))
          .toList();
      projects.clear();
      projects.addAll(loaded);
    } catch (e) {
      print("Error fetching projects: $e");
    } finally {
      isLoading = false;
    }
  }
}