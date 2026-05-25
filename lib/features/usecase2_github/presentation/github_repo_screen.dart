import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/github_provider.dart';

class GithubRepoScreen extends ConsumerWidget {
  const GithubRepoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repoState = ref.watch(githubRepoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Github Repositories')),
      body: repoState.when(
        data: (repos) {
          return NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                  scrollInfo.metrics.maxScrollExtent) {
                ref.read(githubRepoProvider.notifier).fetchRepos();
              }

              return true;
            },
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: repos.length,
              itemBuilder: (context, index) {
                final repo = repos[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: CachedNetworkImageProvider(
                                repo.ownerAvatar,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(repo.ownerName),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          repo.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          repo.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange),
                            const SizedBox(width: 5),
                            Text(repo.stars.toString()),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
        error: (e, _) => Center(child: Text(e.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
