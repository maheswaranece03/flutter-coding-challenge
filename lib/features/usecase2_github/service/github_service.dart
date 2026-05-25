import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/github_repo_model.dart';

class GithubService {
  Future<List<GithubRepoModel>> fetchRepos(int page) async {
    final url =
        'https://api.github.com/search/repositories?q=created:>2025-01-01&sort=stars&order=desc&page=$page';

    final response = await http.get(Uri.parse(url));

    final data = jsonDecode(response.body);

    final List items = data['items'];

    return items.map((each) => GithubRepoModel.fromJson(each)).toList();
  }
}
