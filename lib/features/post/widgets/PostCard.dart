import 'package:flutter/material.dart';
import 'package:postapp/common/util/app_colors.dart';
import 'package:postapp/common/util/app_dimensions.dart';
import 'package:postapp/common/util/app_styles.dart';
import 'package:postapp/features/post/domain/models/Post.dart';
import 'package:postapp/features/post/widgets/UserAvater.dart';
    
class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({ Key? key, required this.post }) : super(key: key);

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {

  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 12.0),
      child: InkWell(
        onTap: (){
           setState(() {
      isSelected = !isSelected; 
    });
        },
        child: Container(
            
         decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(
        color: isSelected ? AppColors.secondaryColor : AppColors.gryColor_3,
        width: 2,
      ),
         ),
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserAvater(name: widget.post.userName,timeAgo: widget.post.timeAgo,avatar: widget.post.userAvatar,),
            SizedBox(height: size_10(context),),
            Padding(
              padding: const EdgeInsets.only(left: 8.0,right: 10.0),
              child: Text(widget.post.title,style: font18Black700W(context),),
            ),
             Padding(
              padding: const EdgeInsets.only(left: 8.0,right: 10.0),
              child: Text(widget.post.body,maxLines: 5,softWrap: true,style: font12Grey500W(context),),
            ),
             Padding(
              padding: const EdgeInsets.only(left: 8.0,right: 10.0,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                    Icon(Icons.chat_bubble_outline,size: 20,),
                    SizedBox(width: 10,),
                    Text(widget.post.commentCount.toString(),style: font12Grey500W(context),)
                ],
              ),
            ),

            
          ],
         ),
        
        ),
      ),
    );
  }
}