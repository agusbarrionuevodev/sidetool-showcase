import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/posts/posts_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_bloc.dart';
import 'package:pinapp/features/posts/screens/posts_screen.dart';
import 'package:pinapp/features/posts/domain/usecases/get_posts.dart';
import 'package:pinapp/features/posts/domain/repositories/posts_repository.dart';
import 'package:pinapp/core/theme/app_theme.dart';
import 'package:pinapp/core/constants/constants.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Integration Test', () {
    late GetPostsUseCase getPostsUseCase;

    setUp(() {
      getPostsUseCase = _StubGetPostsUseCase(() async => const <PostEntity>[]);
    });

    Widget createTestApp() {
      return MaterialApp(
        title: AppConstants.appTitle,
        theme: AppTheme.lightTheme,
        home: MultiBlocProvider(
          providers: [
            BlocProvider<LikeBloc>(create: (context) => LikeBloc()),
            BlocProvider<PostsBloc>(create: (context) => PostsBloc(getPostsUseCase)),
          ],
          child: const PostsView(),
        ),
      );
    }

    testWidgets('app launches and displays main screen', (tester) async {
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text(AppConstants.postsTitle), findsOneWidget);
    });

    testWidgets('search functionality works', (tester) async {
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text(AppConstants.searchHintText), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'test search');
      expect(find.text('test search'), findsOneWidget);
    });

    testWidgets('app structure is correct', (tester) async {
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.title, AppConstants.appTitle);
      expect(app.theme, AppTheme.lightTheme);
      
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });
  });
} 

class _StubGetPostsUseCase implements GetPostsUseCase {
  final Future<List<PostEntity>> Function() _impl;
  _StubGetPostsUseCase(this._impl);

  @override
  Future<List<PostEntity>> call() async => _impl();

  @override
  PostsRepository get repository => throw UnimplementedError();
}