class Post {
  final int id;
  final String title;
  final String body;
  final String userName;
  final String userAvatar;
  final int commentCount;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userName,
    required this.userAvatar,
    required this.commentCount,
    required this.createdAt,
  });

  
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'بدون عنوان',
      body: json['body'] ?? 'بدون محتوى',
      userName: json['userName'] ?? 'مستخدم',
      userAvatar: json['userAvatar'] ?? '',
      commentCount: json['commentCount'] ?? 0,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

 
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userName': userName,
      'userAvatar': userAvatar,
      'commentCount': commentCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // كيفية حساب الوقت
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);
    
    if (difference.inMinutes < 60) {
      return 'ago ${difference.inMinutes} minute';
    } else if (difference.inHours < 24) {
      return 'ago ${difference.inHours} hour';
    } else {
      return 'ago ${difference.inDays} day';
    }
  }
}