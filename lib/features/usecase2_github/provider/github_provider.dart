import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../data/github_db.dart';
import '../model/github_repo_model.dart';
import '../service/github_service.dart';

final githubServiceProvider = Provider((ref) => GithubService());

final githubRepoProvider =
    StateNotifierProvider<
      GithubRepoNotifier,
      AsyncValue<List<GithubRepoModel>>
    >((ref) {
      return GithubRepoNotifier(ref.read(githubServiceProvider));
    });

class GithubRepoNotifier
    extends StateNotifier<AsyncValue<List<GithubRepoModel>>> {
  final GithubService service;

  GithubRepoNotifier(this.service) : super(const AsyncLoading()) {
    fetchRepos();
  }

  int page = 1;

  List<GithubRepoModel> oldData = [];

  Future<void> fetchRepos() async {
    try {
      final repos = await service.fetchRepos(page);

      for (final repo in repos) {
        await GithubDb.insertRepo(repo.toMap());
      }

      oldData.addAll(repos);

      state = AsyncData(oldData);

      page++;
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}
