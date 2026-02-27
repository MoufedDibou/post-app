import 'package:flutter/material.dart';
import 'package:postapp/features/post/controllers/post_controller.dart';
import 'package:postapp/features/post/screens/posts_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PostProviderController(),
   child: MaterialApp(
      title: 'Posts',
      debugShowCheckedModeBanner: false,
  
      home: PostsScreen()
    )
    );
  }
}

