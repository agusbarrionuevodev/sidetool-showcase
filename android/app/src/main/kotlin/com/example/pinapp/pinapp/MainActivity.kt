package com.example.pinapp.pinapp

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import com.example.pinapp.CommentsService

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val commentsService = CommentsService()
        commentsService.onAttachedToEngine(flutterEngine.dartExecutor.binaryMessenger)
    }
}
