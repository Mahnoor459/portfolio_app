// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProjectStore on _ProjectStore, Store {
  late final _$projectsAtom = Atom(
    name: '_ProjectStore.projects',
    context: context,
  );

  @override
  ObservableList<ProjectModel> get projects {
    _$projectsAtom.reportRead();
    return super.projects;
  }

  @override
  set projects(ObservableList<ProjectModel> value) {
    _$projectsAtom.reportWrite(value, super.projects, () {
      super.projects = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_ProjectStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$fetchProjectsAsyncAction = AsyncAction(
    '_ProjectStore.fetchProjects',
    context: context,
  );

  @override
  Future<void> fetchProjects() {
    return _$fetchProjectsAsyncAction.run(() => super.fetchProjects());
  }

  @override
  String toString() {
    return '''
projects: ${projects},
isLoading: ${isLoading}
    ''';
  }
}
