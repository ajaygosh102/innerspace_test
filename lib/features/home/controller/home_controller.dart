import 'package:app/features/home/model/workspace_model.dart';
import 'package:app/features/home/repository/home_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_controller.freezed.dart';

part 'home_controller.g.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.loading() = HomeStateLoading;

  const factory HomeState.success(List<WorkspaceModel> workspaceModelList) =
      HomeStateSuccess;

  const factory HomeState.error(String error) = HomeStateError;
}

@riverpod
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    getData();
    return const HomeState.loading();
  }

  Future<void> getData({String? keyWord}) async {
    try {
      state = const HomeState.loading();
      final repo = ref.read(homeRepoProvider);
      List<WorkspaceModel> res = await repo.getWorkSpaceData();

      //filtering the list based on the keyword
      List<WorkspaceModel> filtered = [];

      if (keyWord != null && keyWord.isNotEmpty) {
        final query = keyWord.toLowerCase();
        filtered = res.where((workspace) {
          final name = workspace.name?.toLowerCase() ?? '';
          final location = workspace.location?.toLowerCase() ?? '';
          return name.contains(query) || location.contains(query);
        }).toList();
      } else {
        filtered = res;
      }
      state = HomeState.success(filtered);
    } catch (err) {
      state = HomeState.error(err.toString());
    }
  }
}
