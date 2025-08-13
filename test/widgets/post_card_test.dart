import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinapp/features/posts/widgets/post_card.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_bloc.dart';
import 'package:pinapp/features/posts/screens/bloc/likes/like_state.dart';
import 'package:pinapp/features/posts/domain/entities/post_entity.dart';
import 'package:pinapp/core/constants/constants.dart';

void main() {
  group('PostCard Widget Test', () {
    late PostEntity testPost;
    late LikeBloc likeBloc;

    setUp(() {
      testPost = const PostEntity(
        id: 1,
        userId: 1,
        title: 'Test Post Title',
        body: 'Test post body content.',
      );
      likeBloc = LikeBloc();
    });

    tearDown(() {
      likeBloc.close();
    });

    Widget createTestWidget({LikeState? initialLikeState}) {
      if (initialLikeState != null) {
        likeBloc.emit(initialLikeState);
      }
      
      return MaterialApp(
        home: Scaffold(
          body: BlocProvider<LikeBloc>(
            create: (context) => likeBloc,
            child: PostCard(
              post: testPost,
              onTap: () {},
              onLikeToggle: () {},
            ),
          ),
        ),
      );
    }

    testWidgets('displays post title and body', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Test Post Title'), findsOneWidget);
      expect(find.text('Test post body content.'), findsOneWidget);
    });

    testWidgets('shows like button with correct state', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget(
        initialLikeState: LikeLoaded({1: false}, {1: 5}),
      ));

      expect(find.byType(IconButton), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border), findsOneWidget);
      expect(find.text('5 ${AppConstants.likesLabel}'), findsOneWidget);
    });

    testWidgets('shows filled heart when liked', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget(
        initialLikeState: LikeLoaded({1: true}, {1: 10}),
      ));

      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.text('10 ${AppConstants.likesLabel}'), findsOneWidget);
    });

    testWidgets('responds to tap interactions', (WidgetTester tester) async {
      bool cardTapped = false;
      bool likeTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider<LikeBloc>(
              create: (context) => likeBloc,
              child: PostCard(
                post: testPost,
                onTap: () => cardTapped = true,
                onLikeToggle: () => likeTapped = true,
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(Card));
      await tester.pump();
      expect(cardTapped, true);

      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(likeTapped, true);
    });
  });
} 