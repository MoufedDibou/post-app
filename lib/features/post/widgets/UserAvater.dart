import 'package:flutter/material.dart';
import 'package:postapp/common/util/app_colors.dart';
import 'package:postapp/common/util/app_dimensions.dart';
import 'package:postapp/common/util/app_styles.dart';
    
class UserAvater extends StatelessWidget {
  final String? name;
  final String? timeAgo;
  final String? avatar;
  const UserAvater({ Key? key, this.name, this.timeAgo, this.avatar }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        height: 40,
        color: AppColors.wtColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
               radius: 20,
          backgroundImage: NetworkImage(avatar!),
             
             ),
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name ?? "user" ,style: font14Black500W(context),),
                Text(timeAgo ??'22h ago' ,style: font12Grey500W(context),),
              ],
             ),
              SizedBox(width: 110,),
              Icon(Icons.more_vert)
            ],
          ),
        ),
        
      ),
    );
  }
}