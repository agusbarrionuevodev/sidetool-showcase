import 'package:flutter/material.dart';
import 'package:pinapp/core/navigation/app_routes.dart';
import 'package:pinapp/core/constants/constants.dart';
import 'package:pinapp/core/theme/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.appTitle),
      ),
      body: Padding(
        padding: EdgeInsets.all(context.spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Welcome!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: context.spacing.md),
            Text(
              'Explore posts, see details, and interact with content.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: context.spacing.lg),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.posts),
              icon: const Icon(Icons.article_outlined),
              label: const Text('Browse Posts'),
            ),
          ],
        ),
      ),
    );
  }
}

