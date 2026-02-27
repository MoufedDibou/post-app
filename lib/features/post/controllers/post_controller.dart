import 'package:flutter/foundation.dart';
import 'package:postapp/api/api_client.dart';
import 'package:postapp/common/util/App_strings.dart';
import 'package:postapp/features/post/domain/models/Post.dart';



class PostProviderController with ChangeNotifier {
  List<Post> _posts = [];
  bool _isLoading = false;
  String _error = '';
  

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String get error => _error;
  

  PostProviderController() {
       loadPosts();
     }

  
  Future<void> loadPosts() async {
    _isLoading = true;
      _error = '';
      notifyListeners();

    try {
      
        final apiPosts = await ApiClient.fetchPosts();
      
      
      
      _posts = apiPosts.map((json) => Post.fromJson(json)).toList();
      
      
      
      
    } catch (e) {
      
      _error = AppStrings.NoConnection;
      
      
    
      
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  
  Future<void> refresh() async {
    await loadPosts();
  }

 
 
}