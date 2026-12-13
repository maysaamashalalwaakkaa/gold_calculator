import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors_gold.dart';

class ChangeTwo extends StatelessWidget {
  const ChangeTwo({super.key, required this.change});
  final double change;


  @override
  Widget build(BuildContext context) {
    final isUp=change>=0;
    final color=isUp?AppColorsGold.green:AppColorsGold.text_price;
    return Container(
      padding:EdgeInsetsGeometry.symmetric(horizontal: 8.w,vertical: 3.h),
      decoration: BoxDecoration(
        color: Color(0xff93000A).withOpacity(0.2),
        borderRadius: BorderRadius.circular(20.r),



      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(

            '${isUp ? '+' : ''}${change.toStringAsFixed(2)}%',
            textDirection: TextDirection.ltr,
            style: TextStyle(
              color: color,
              fontFamily: 'ReadexPro',
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
          ),
          Icon(
            isUp ? Icons.arrow_drop_up : Icons.arrow_drop_down,
            color: color,
            size: 20,
          ),

        ],
      ),
    );
  }
}
