import 'package:flutter/material.dart';
import 'package:postapp/common/util/App_strings.dart';
import 'package:postapp/common/util/app_colors.dart';
import 'package:postapp/common/util/app_dimensions.dart';
import 'package:postapp/common/util/app_styles.dart';
import 'package:postapp/features/post/controllers/post_controller.dart';

class Header extends StatelessWidget {
  final int? numberOfPosts;
  PostProviderController providerController;
   Header({super.key, this.numberOfPosts,required this.providerController});

  @override
  Widget build(BuildContext context) {
    return  Container(
                    height: height_media(context) /10 ,
                    decoration: BoxDecoration(
                          color: AppColors.wtColor,
                          border: Border(
                            bottom: BorderSide(
                              width: 1.5,
                              color: AppColors.gryColor_3
                            )
                          )
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top:14.0,left: 8.0,right: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                 Text(AppStrings.Post,style: font18Black700W(context),),
                                 Text(" $numberOfPosts Posts",style: font14Black500W(context),)
                            ],
                          ),
                                
                          InkWell(
                            onTap: () {
                              providerController.refresh();
                            },
                            child: Icon(Icons.cached_sharp,size: 25,)
                            )
                        ],
                      ),
                    ),
                  );
  }
}