import Foundation
import Flutter

class CommentsService: NSObject {
    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "com.example.sidetool/comments", binaryMessenger: registrar.messenger())
        let instance = CommentsService()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
}

extension CommentsService: FlutterPlugin {
    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getComments":
            guard let args = call.arguments as? [String: Any],
                  let postId = args["postId"] as? Int else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments", details: nil))
                return
            }
            
            getComments(postId: postId, result: result)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    private func getComments(postId: Int, result: @escaping FlutterResult) {
        let urlString = "https://jsonplaceholder.typicode.com/comments?postId=\(postId)"
        
        guard let url = URL(string: urlString) else {
            result(FlutterError(code: "INVALID_URL", message: "Invalid URL", details: nil))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    result(FlutterError(code: "NETWORK_ERROR", message: error.localizedDescription, details: nil))
                    return
                }
                
                guard let data = data else {
                    result(FlutterError(code: "NO_DATA", message: "No data received", details: nil))
                    return
                }
                
                do {
                    let comments = try JSONSerialization.jsonObject(with: data, options: [])
                    if let commentsArray = comments as? [[String: Any]] {
                        result(comments)
                    } else {
                        result(FlutterError(code: "INVALID_JSON_FORMAT", message: "Invalid JSON format", details: nil))
                    }
                } catch {
                    result(FlutterError(code: "JSON_ERROR", message: "Failed to parse JSON", details: nil))
                }
            }
        }
        
        task.resume()
    }
} 
