package com.example.pinapp

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import kotlinx.coroutines.*
import org.json.JSONArray
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class CommentsService: FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "com.example.sidetool/comments")
        channel.setMethodCallHandler(this)
    }
    
    fun onAttachedToEngine(messenger: io.flutter.plugin.common.BinaryMessenger) {
        channel = MethodChannel(messenger, "com.example.sidetool/comments")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getComments" -> {
                val postId = call.argument<Int>("postId")
                if (postId != null) {
                    getComments(postId, result)
                } else {
                    result.error("INVALID_ARGUMENTS", "Invalid arguments", null)
                }
            }
            else -> {
                result.notImplemented()
            }
        }
    }

    private fun getComments(postId: Int, result: Result) {
        CoroutineScope(Dispatchers.IO).launch {
            try {
                val url = URL("https://jsonplaceholder.typicode.com/comments?postId=$postId")
                val connection = url.openConnection() as HttpURLConnection
                connection.requestMethod = "GET"
                connection.connectTimeout = 10000
                connection.readTimeout = 10000

                val responseCode = connection.responseCode
                if (responseCode == HttpURLConnection.HTTP_OK) {
                    val reader = BufferedReader(InputStreamReader(connection.inputStream))
                    val response = StringBuilder()
                    var line: String?
                    
                    while (reader.readLine().also { line = it } != null) {
                        response.append(line)
                    }
                    reader.close()

                    val jsonArray = JSONArray(response.toString())
                    val commentsList = mutableListOf<Map<String, Any>>()
                    
                    for (i in 0 until jsonArray.length()) {
                        val comment = jsonArray.getJSONObject(i)
                        val commentMap = mapOf(
                            "id" to comment.getInt("id"),
                            "postId" to comment.getInt("postId"),
                            "name" to comment.getString("name"),
                            "email" to comment.getString("email"),
                            "body" to comment.getString("body")
                        )
                        commentsList.add(commentMap)
                    }

                    withContext(Dispatchers.Main) {
                        result.success(commentsList)
                    }
                } else {
                    withContext(Dispatchers.Main) {
                        result.error("HTTP_ERROR", "HTTP Error: $responseCode", null)
                    }
                }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) {
                    result.error("NETWORK_ERROR", e.message, null)
                }
            }
        }
    }
} 