import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors_gold.dart';

class ChangeBadge extends StatelessWidget {
  const ChangeBadge({super.key, required this.change});
  final double change;
  
  
  @override
  Widget build(BuildContext context) {
    final isUp=change>=0;
    final color=isUp?AppColorsGold.green:AppColorsGold.text_price;
    return Container(
      padding:EdgeInsetsGeometry.symmetric(horizontal: 10.w,vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: color.withOpacity(0.15),
           width: 1.2
        ),
        
        
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUp ? Icons.arrow_drop_up : Icons.arrow_drop_down,
            color: color,
            size: 20,
          ),
          Text(
            '${isUp ? '+' : ''}${change.toStringAsFixed(2)}%',
            style: TextStyle(
              color: color,
              fontFamily: 'ReadexPro',
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(width: 10.w,),
          Text('س24 ',
            style: TextStyle(
              fontSize: 10.sp,
              color: AppColorsGold.scondery,
              fontFamily: 'ReadexPro',
              fontWeight: FontWeight.bold

            ),
          )
        ],
      ),
    );
  }
}
