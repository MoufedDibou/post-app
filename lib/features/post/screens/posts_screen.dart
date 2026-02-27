import 'package:flutter/material.dart';
import 'package:postapp/common/util/App_strings.dart';
import 'package:postapp/common/util/app_colors.dart';
import 'package:postapp/common/util/app_dimensions.dart';
import 'package:postapp/common/util/app_styles.dart';
import 'package:postapp/features/post/controllers/post_controller.dart';
import 'package:postapp/features/post/widgets/Header.dart';
import 'package:postapp/features/post/widgets/PostCard.dart';
import 'package:provider/provider.dart';
    
class PostsScreen extends StatefulWidget {
  const PostsScreen({Key? key}) : super(key: key);

  @override
  _PostsScreenState createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child: Consumer<PostProviderController>(
          builder: (context, provider, child) {
          if (provider.isLoading && provider.posts.isEmpty) {
            return _buildLoadingState();
          }

          if (provider.error.isNotEmpty) {
            return _buildErrorState(provider);
          }
          return Container(
            color: AppColors.wtColor,
            child: Stack(
              children:[ 
                SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                     Header(numberOfPosts: provider.posts.length,providerController: provider,),
                     SizedBox(height: size_10(context),),
                     Container(
                      height: height_media(context) /1.2,
                       child: ListView.builder(
                        itemCount: provider.posts.length,
                        
                        itemBuilder: (context,index){
                         final post = provider.posts[index];
                          return PostCard(post: post,);
                        }),
                     ),
                   
                    ],
                  ),
                ),
              ),
                Positioned(
                bottom: 20,
                right: 20,
                child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(), 
            padding: EdgeInsets.all(20), 
            backgroundColor: AppColors.secondaryColor,
            foregroundColor: AppColors.wtColor,
            elevation: 8, 
          ),
          child: Icon(Icons.add, size: 20),
                ),
              ),
              ]
            ),
          );
  }),
      ),
    );
  }
}

  // حالة التحميل
  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          const Text(AppStrings.LoadingPosts),
        ],
      ),
    );
  }


   // حالة الخطأ
  Widget _buildErrorState(PostProviderController provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              provider.error.isNotEmpty ? Icons.error : Icons.wifi_off,
              size: 64,
              color: provider.error.isNotEmpty ? AppColors.redColor : AppColors.secondaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              provider.error,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: provider.error.isNotEmpty ? AppColors.redColor : AppColors.secondaryColor,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: provider.refresh,
              child: const Text(AppStrings.TryAgain),
            ),
          ],
        ),
      ),
    );
  }