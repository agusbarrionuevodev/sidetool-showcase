import 'package:flutter/services.dart';
import 'package:pinapp/core/services/models/comment.dart';
import 'package:pinapp/core/constants/constants.dart';

class NativeService {
  static const MethodChannel _channel = MethodChannel(AppConstants.commentsChannel);

  Future<List<Comment>> getComments(int postId) async {
    try {
      final List<dynamic> result = await _channel.invokeMethod(AppConstants.getCommentsMethod, {
        'postId': postId,
      });
      
      return result.map((json) {
        final Map<String, dynamic> convertedJson = Map<String, dynamic>.from(json);
        return Comment.fromJson(convertedJson);
      }).toList();
    } on PlatformException catch (e) {
      throw Exception('${AppConstants.nativePlatformErrorMessage}${e.message}');
    } catch (e) {
      throw Exception('${AppConstants.unexpectedErrorMessage}$e');
    }
  }
} 