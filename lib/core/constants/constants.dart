class AppConstants {
  // API Endpoints
  static const String postsEndpoint = '/posts';
  static const String commentsEndpoint = '/comments';
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  
  // Method Channel
  static const String commentsChannel = 'com.example.sidetool/comments';
  static const String getCommentsMethod = 'getComments';
  
  // App Title
  static const String appTitle = 'Posts App';
  
  // UI Text Constants
  static const String loadingMessage = 'Loading...';
  static const String loadingCommentsMessage = 'Loading comments...';
  static const String loadingPostsMessage = 'Loading posts...';
  static const String searchHintText = 'Search posts...';
  
  // Error Messages
  static const String errorTitle = 'Oops! Something went wrong';
  static const String retryButtonText = 'Try Again';
  static const String commentsErrorTitle = 'Couldn\'t load comments';
  static const String commentsErrorMessage = 'We couldn\'t load the comments for this post. Please try again.';
  static const String postsErrorMessage = 'We couldn\'t load the posts. Please check your connection and try again.';
  
  // Like Button
  static const String likeTooltip = 'Like';
  static const String unlikeTooltip = 'Unlike';
  static const String likeSemanticLabel = 'Like this post';
  static const String unlikeSemanticLabel = 'Unlike this post';
  static const String likeHintText = 'Double tap to like this post';
  static const String unlikeHintText = 'Double tap to unlike this post';
  static const String likeAction = 'like';
  static const String unlikeAction = 'unlike';
  
  // Post Details
  static const String postDetailsTitle = '📄 Post Details';
  static const String postsTitle = '📝 Posts';
  static const String commentsTitle = 'Comments';
  static const String commentsLabel = 'comments';
  static const String postsLabel = 'posts';
  
  // Empty State
  static const String noCommentsTitle = 'No comments yet';
  static const String noCommentsMessage = 'Be the first to share your thoughts!';
  static const String noPostsTitle = 'No posts available';
  static const String noPostsMessage = 'Pull down to refresh';
  static const String noPostsFoundTitle = 'No posts found for "';
  static const String noPostsFoundMessage = 'Try adjusting your search terms';
  
  // Post Info Labels
  static const String postIdLabel = 'Post #';
  static const String userIdLabel = 'User #';
  static const String postIdPrefix = 'Post ID: ';
  static const String userIdPrefix = 'User ID: ';
  
  // API Error Messages
  static const String failedToLoadPostsMessage = 'Failed to load posts: ';
  static const String networkErrorMessage = 'Network error: ';
  static const String unexpectedErrorMessage = 'Unexpected error: ';
  static const String nativePlatformErrorMessage = 'Native platform error: ';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Post Detail Screen
  static const String postDetailsAppBarTitle = 'Post Details';
  static const String commentsFeatureTitle = 'Comments Feature';
  static const String commentsFeatureMessage = 'Comments functionality will be implemented in the comments feature module.';
  static const String noCommentsAvailable = 'No comments available';
  static const String likesLabel = 'likes';
  
  // User Info
  static const String userPrefix = 'User ';
  static const String postPrefix = 'Post #';
  static const String userAvatarPrefix = 'U';
  
  // Search
  static const String clearSearchTooltip = 'Clear search';
  
  // Comment
  static const String unknownUserFallback = '?';
} 