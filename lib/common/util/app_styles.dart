import 'package:flutter/material.dart';
import 'package:postapp/common/util/app_colors.dart';
import 'package:postapp/common/util/app_dimensions.dart';


//


//  Black 
TextStyle font18Black700W(
  BuildContext context, {
  double? size,
  double? lineHeight,
}) {
  return TextStyle(
    fontFamily: 'ReadexPro',
    height: lineHeight ?? 1.5,
    fontSize: size ?? size_18(context),
    color: AppColors.bgColor,
    fontWeight: FontWeight.w700,
  );
}

TextStyle font14Black500W(
  BuildContext context, {
  double? size,
  double? lineHeight,
}) {
  return TextStyle(
    fontFamily: 'ReadexPro',
    height: lineHeight ?? 1.5,
    fontSize: size ?? size_14(context),
    color: AppColors.bgColor,
    fontWeight: FontWeight.w500,
  );
}


// Grey
TextStyle font18Grey700W(
  BuildContext context, {
  double? size,
  double? lineHeight,
}) {
  return TextStyle(
    fontFamily: 'ReadexPro',
    height: lineHeight ?? 1.5,
    fontSize: size ?? size_18(context),
    color: AppColors.gryColor_2,
    fontWeight: FontWeight.w700,
  );
}

TextStyle font12Grey500W(
  BuildContext context, {
  double? size,
  double? lineHeight,
}) {
  return TextStyle(
    fontFamily: 'ReadexPro',
    height: lineHeight ?? 1.5,
    fontSize: size ?? size_12(context),
    color: AppColors.gryColor_2,
    fontWeight: FontWeight.w500,
  );
}

