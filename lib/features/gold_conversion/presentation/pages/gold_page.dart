import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gold_calculator/features/gold_conversion/presentation/widgets/change_two.dart';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors_gold.dart';
import '../manger/gold/gold_bloc.dart';
import '../widgets/change_badge.dart';

class GoldPage extends StatefulWidget {
  const GoldPage({super.key});

  @override
  State<GoldPage> createState() => _GoldPageState();
}

class _GoldPageState extends State<GoldPage> {
  final TextEditingController weightController = TextEditingController();
  String? selectedType;
  String formatPrice(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
    );
    return '$intPart.${parts[1]}';
  }
  String getGoldDescription(String type) {
    switch (type) {
      case '24K':
        return 'نقاء 99.9%';
      case '22K':
        return 'نقاء 91.6%';
      case '21K':
        return 'نقاء 87.5%';
      case '18K':
        return 'نقاء 75.0%';
      case '14k':
        return 'نقاء 58.3%';
      default:
        return '';
    }
  }
  String getGoldCategory(String type) {
    switch (type) {
      case '24K':
        return 'سبائك وذهب نقي';
      case '22K':
        return 'مشغولات فاخرة';
      case '21K':
        return 'الأكثر مبيعاً';
      case '18K':
        return 'مجوهرات عصرية';
      case '18K':
        return 'أقتصادي';
      default:
        return '';
    }
  }
  String formatApiTime(String timestamp){
    final dataTime=DateTime.parse(timestamp);
    final formattedTime=DateFormat('HH:mm:ss').format(dataTime.toUtc());
    return ' $formattedTime UTC ';
  }

  @override
  void dispose() {
    weightController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: RefreshIndicator(
        onRefresh: () async{
          context.read<GoldBloc>() .add(GetAllGold()) ;
          },
        child: Scaffold(
          backgroundColor: AppColorsGold.background,
          appBar: AppBar(
            toolbarHeight: 160.h,
            backgroundColor: AppColorsGold.background,
            leading: Icon(
              Icons.refresh,
              color: AppColorsGold.scondery,
              fontWeight: FontWeight.w100,
              size: 30,
            ),
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'أسعار الذهب \nوالعملات',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColorsGold.white,
                    fontFamily: 'ReadexPro',
                    fontSize: 22.sp,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.45,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'تحديث فوري مباشر',
                  style: TextStyle(
                    color: AppColorsGold.scondery,
                    fontSize: 12.sp,
                    letterSpacing: 1.2,
                    fontFamily: 'ReadexPro',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            actions: [
              Container(
                padding: EdgeInsets.only(
                  top: 15.h,
                  bottom: 10.h,
                  right: 10.w,
                  left: 40.w,
                ),
                decoration: BoxDecoration(
                  color: Color(0xff181C24),
                  borderRadius: BorderRadius.circular(40.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'السوق \nمفتوح',
                      style: TextStyle(
                        fontFamily: 'ReadexPro',
                        color: AppColorsGold.green,
                        height: 1.2,
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(width: 6.h),
                    Icon(Icons.circle, color: AppColorsGold.green, size: 10),
                  ],
                ),
              ),
              SizedBox(width: 15.w),
              Padding(
                padding: EdgeInsetsGeometry.only(right: 10),
                child: Icon(
                  Icons.notifications_outlined,
                  color: AppColorsGold.primary,
                ),
              ),
            ],
          ),
          body: Padding(
            padding: EdgeInsets.all(10),
            child: BlocBuilder<GoldBloc, GoldState>(
              builder: (context, state) {
                if (state is GoldLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: AppColorsGold.primary,
                    ),
                  );
                }
                else if (state is GoldErrorState) {
                  return Center(child: Text(state.massage,style: TextStyle(color: AppColorsGold.primary),));
                }
                else if (state is GoldSuccessState) {
                  final gold21 = state.goldModel.data.firstWhere(
                    (element) => element.type.contains('21'),
                    orElse: () => state.goldModel.data.first,
                  );
                  final selectedGold = state.goldModel.data.firstWhere(
                    (e) => e.type == (selectedType ?? gold21.type),
                    orElse: () => gold21,
                  );
                  final total =
                      (double.tryParse(weightController.text) ?? 0) *
                      selectedGold.priceUsd;
                  final sortedGold =state.goldModel.data;

                  sortedGold.sort((a, b) {
                    return b.priceUsd.compareTo(a.priceUsd);
                  });

                  return
                    Directionality(
                      textDirection: ui.TextDirection.rtl,
                      child: SingleChildScrollView(
                        child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColorsGold.backgrround_container,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'بيانات موثوقة',
                                      style: TextStyle(
                                        color: AppColorsGold.primary,
                                        fontFamily: 'ReadexPro',
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                    SizedBox(width: 4.w),
                                    Icon(
                                      Icons.verified_user_outlined,
                                      color: AppColorsGold.primary,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Text(
                                ' UTC 17:55اليوم ',
                                style: TextStyle(
                                  color: AppColorsGold.white,
                                  fontFamily: 'ReadexPro',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                ':آخر تحديث حي ',
                                style: TextStyle(
                                  color: AppColorsGold.scondery,
                                  fontFamily: 'ReadexPro',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.sp,
                                ),
                              ),
                              Icon(
                                Icons.access_time,
                                color: AppColorsGold.primary,
                                size: 15,
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsetsGeometry.all(15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(
                                color: AppColorsGold.primary.withOpacity(0.55),
                                width: 1.5,
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColorsGold.primary.withOpacity(0.22),
                                  AppColorsGold.background,
                                ],
                                stops: [0.0, 0.5],
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    ChangeBadge(change: gold21.change24H),
                                    Spacer(),
                                    Text(
                                      '21k عيار',
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontFamily: 'ReadexPro',
                                        color: AppColorsGold.scondery,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Container(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 8.w,
                                        vertical: 2.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColorsGold.primary,
                                        borderRadius: BorderRadius.circular(20.r),
                                      ),
                                      child: Text(
                                        'ألعيار الأساسي',
                                        style: TextStyle(
                                          color: AppColorsGold.text,
                                          fontFamily: 'ReadexPro',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    'ذهب عيار 21 (21\nKarat)',
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'ReadexPro',
                                      fontSize: 30.sp,
                                      color: AppColorsGold.white,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      ' (gram) لكل غرام/',
                                      style: TextStyle(
                                        color: AppColorsGold.scondery,
                                        fontFamily: 'ReadexPro',
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                    Text(
                                      'USD ',
                                      style: TextStyle(
                                        color: AppColorsGold.white,
                                        fontFamily: 'ReadexPro',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20.sp,
                                      ),
                                    ),
                                    Text(
                                      gold21.priceUsd.toStringAsFixed(0),
                                      style: TextStyle(
                                        color: AppColorsGold.primary,
                                        fontFamily: 'ReadexPro',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 40.sp,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    'سعر السوق اللحظي للغرام الواحد',
                                    style: TextStyle(
                                      color: AppColorsGold.scondery,
                                      fontFamily: 'ReadexPro',
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical:30,horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                color: AppColorsGold.scondery
                                    .withOpacity(0.1),

                              ),
                              color: AppColorsGold.backgrround_container,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color:  Color(0xFF2A2415),
                                        borderRadius: BorderRadius.circular(8.r),
                                      ),
                                      child: Icon(
                                        Icons.calculate_outlined,
                                        color: Color(0xFFFFC107),
                                        size: 22,
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Column(
                                      children: [
                                        Text(
                                          'حاسبة الذهب',
                                          style: TextStyle(
                                            fontSize: 20.sp,
                                            fontFamily: 'ReadexPro',
                                            fontWeight: FontWeight.bold,
                                            color: AppColorsGold.white,
                                          ),
                                        ),
                                        SizedBox(height: 5.h),
                                        Text(
                                          'احتساب السعر المباشر بالدولار',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 10.sp,
                                            fontFamily: 'ReadexPro',
                                            color: AppColorsGold.scondery,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8.r),
                                        color: AppColorsGold.primary.withOpacity(
                                          0.12,
                                        ),
                                      ),
                                      child: Text(
                                        ' 8 وفق  أسعار الـ API',
                                        style: TextStyle(
                                          color: AppColorsGold.primary,
                                          fontFamily: 'ReadexPro',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'الوزن(بالغرام)',
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'ReadexPro',
                                            color: AppColorsGold.scondery,
                                          ),
                                        ),
                                        SizedBox(height: 8.h),
                                        SizedBox(
                                          width: 165.w,
                                          height: 80.h,
                                          child: TextField(
                                            controller: weightController,
                                            textAlign: TextAlign.center,
                                            onChanged: (value) {
                                              setState(() {});
                                            },
                                            style: TextStyle(
                                              color: AppColorsGold.white,
                                              fontFamily: 'ReadexPro',
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                            ),
                                            decoration: InputDecoration(
                                              hintText: '  ',
                                              hintStyle: TextStyle(
                                                color: Colors.white38,
                                                fontSize: 10.sp,
                                              ),
                                              filled: true,
                                              fillColor: AppColorsGold.background,
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                  10.r,
                                                ),

                                                borderSide: BorderSide(
                                                  color: AppColorsGold.scondery
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(
                                                  10.r,
                                                ),
                                                borderSide: BorderSide(
                                                  color: AppColorsGold.primary
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10.w),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'اختر العيار',
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'ReadexPro',
                                            color: AppColorsGold.scondery,
                                          ),
                                        ),
                                        SizedBox(height: 8.h),
                                        Container(
                                          width: 165.w,
                                          height: 80.h,
                                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                                          decoration: BoxDecoration(
                                            color: AppColorsGold.background,
                                            borderRadius: BorderRadius.circular(10.r),
                                            border: Border.all(
                                              color: AppColorsGold.scondery
                                                  .withOpacity(0.3),

                                            ),
                                          ),
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(

                                              value: selectedType ?? gold21.type,
                                              isExpanded: true,
                                              dropdownColor: AppColorsGold.backgrround_container,
                                              borderRadius: BorderRadius.circular(10.r),
                                              icon: Icon(
                                                Icons.keyboard_arrow_down_rounded,
                                                color: AppColorsGold.scondery,

                                              ),
                                              style: TextStyle(
                                                color: AppColorsGold.white,
                                                fontFamily: 'ReadexPro',
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.sp,

                                              ),
                                              selectedItemBuilder: (context) {
                                                return state.goldModel.data.map((e) {
                                                  return Align(
                                                    alignment: AlignmentDirectional.centerStart,
                                                    child: Text(
                                                      'عيار ${e.type} (${e.priceUsd.toStringAsFixed(0)} USD)',
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  );
                                                }).toList();
                                              },
                                              items: state.goldModel.data.map((e) {
                                                return DropdownMenuItem<String>(
                                                  value: e.type,
                                                  child: Text(
                                                    '${e.type} (${e.priceUsd.toStringAsFixed(0)} USD)',
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (value) {
                                                setState(() => selectedType = value);
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                                  decoration: BoxDecoration(
                                    color: AppColorsGold.background,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(color: AppColorsGold.primary.withOpacity(0.3)),
                                  ),
                                  child:
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,                                children: [
                                      Text(
                                        'القيمة الإجمالية التقديرية:',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'ReadexPro',
                                          color: AppColorsGold.scondery,
                                        ),
                                      ),
                                       Spacer(),
                                      Text(
                                        'USD',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'ReadexPro',
                                          color: AppColorsGold.scondery,
                                        ),
                                      ),
                                      SizedBox(width: 5.w),
                                      Text(
                                        formatPrice(total),
                                        style: TextStyle(
                                          fontSize: 22.sp,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'ReadexPro',
                                          color: AppColorsGold.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),


                              ],
                            ),
                          ),
                          SizedBox(height: 40.h,),
                          Row(
                            children: [
                              Container(
                                width: 4.w,
                                height: 30.h,
                                decoration: BoxDecoration(
                                  color: AppColorsGold.primary,
                                  borderRadius: BorderRadiusGeometry.circular(8),
                                ),
                              ),
                              SizedBox(width: 10.w,),
                              Text('قائمة أسعار العيارات',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'ReadexPro',
                                    color: AppColorsGold.white,
                                    fontSize: 20.sp
                                ),
                              ),
                              Spacer(),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColorsGold.backgrround_container,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                child: Text('العملة: USD',
                                  style: TextStyle(
                                      color: AppColorsGold.scondery,
                                      fontWeight: FontWeight.bold
                                  ),),
                              ),

                            ],
                          ),
                          SizedBox(height: 40.h,),
                          SizedBox(
                            height: 500,
                            child: ListView.builder(

                              itemCount: sortedGold.length,
                              itemBuilder: (context, index) {
                                final item = sortedGold[index];
                                final isPopular = item.type == '21K';
                                return Container(
                                  padding: EdgeInsets.all(20.r),
                                  margin: EdgeInsetsGeometry.only(bottom: 10),
                                  decoration: BoxDecoration(
                                    color: AppColorsGold.backgrround_container,
                                    borderRadius: BorderRadius.circular(20.r),
                                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 55.w,
                                            height: 55.w,
                                            padding: EdgeInsets.all(4.w),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: isPopular
                                                  ? AppColorsGold.primary.withOpacity(0.10)
                                                  : AppColorsGold.backgrround_container,
                                              borderRadius: BorderRadius.circular(12.r),
                                              border: Border.all(
                                                color: isPopular
                                                    ? AppColorsGold.primary
                                                    : Colors.white.withOpacity(0.06),
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  item.type,
                                                  style: TextStyle(
                                                    color: AppColorsGold.primary,
                                                    fontFamily: 'ReadexPro',
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18.sp,
                                                  ),
                                                ),

                                                SizedBox(height: 3.h),

                                                FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  child: Text(
                                                    getGoldCategory(item.type),
                                                    textAlign: TextAlign.center,
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 8.sp,
                                                      fontFamily: 'ReadexPro',
                                                      color: getGoldCategory(item.type) == 'أكثر مبيعاً'
                                                          ? AppColorsGold.primary
                                                          : AppColorsGold.scondery,                                                ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 10.w),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      'عيار ${item.type}',
                                                      style: TextStyle(
                                                        color: getGoldCategory(item.type) == 'أكثر مبيعاً'
                                                            ? AppColorsGold.primary
                                                            : AppColorsGold.scondery,                                                    fontFamily: 'ReadexPro',
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 18.sp,
                                                      ),
                                                    ),
                                                    SizedBox(width: 8.w,),
                                                    Container(
                                                      padding: EdgeInsetsGeometry.symmetric(vertical: 2.h,horizontal: 8.w),
                                                      decoration: BoxDecoration(
                                                        color: AppColorsGold.scondery.withOpacity(0.06),
                                                        borderRadius: BorderRadius.circular(8.r)
                                                      ),
                                                      child: Text(getGoldDescription(item.type),
                                                        style: TextStyle(
                                                            color: AppColorsGold.scondery,
                                                            fontSize: 10.sp,
                                                            fontFamily: 'ReadexPro',
                                                            fontWeight: FontWeight.bold
                                                        ),),
                                                    )

                                                  ],
                                                ),

                                                Text(
                                                  'لكل غرام (gram)',
                                                  style: TextStyle(
                                                    color: AppColorsGold.scondery,
                                                    fontFamily: 'ReadexPro',
                                                    fontSize: 10.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 10.h,),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                                textBaseline: TextBaseline.alphabetic,
                                                children: [
                                                  Text(
                                                    'USD',
                                                    style: TextStyle(
                                                      color: AppColorsGold.primary,
                                                      fontFamily: 'ReadexPro',
                                                      fontSize: 10.sp,
                                                    ),
                                                  ),
                                                  SizedBox(width: 4.w),
                                                  Text(
                                                    item.priceUsd.toStringAsFixed(0),
                                                    style: TextStyle(
                                                      color: AppColorsGold.primary,
                                                      fontFamily: 'ReadexPro',
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 28.sp,
                                                    ),
                                                  ),


                                                ],
                                              ),
                                              SizedBox(height: 4.h),
                                              ChangeTwo(change: item.change24H)
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 40.h,),
                                      Container(
                                        padding: EdgeInsetsGeometry.all(10),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            top: BorderSide(
                                              color: AppColorsGold.scondery.withOpacity(0.09),
                                            )
                                          )
                                        ),
                                        child: Row(
                                          children: [
                                            Text('التغير خلال 24 ساعة:',
                                            style: TextStyle(
                                              fontFamily: 'ReadexPro',
                                              fontWeight: FontWeight.bold,
                                              color: AppColorsGold.scondery,
                                              fontSize: 10.sp
                                            ),),
                                            SizedBox(width: 5.w,),
                                            Text('${item.change24H}',
                                              style: TextStyle(
                                                  fontFamily: 'ReadexPro',
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 10.sp,
                                                  color: AppColorsGold.text_price
                                              ),),
                                            Spacer(),
                                            Text('وقت التحديث:',
                                              style: TextStyle(
                                                  fontFamily: 'ReadexPro',
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColorsGold.scondery,
                                                  fontSize: 10.sp
                                              ),),
                                            SizedBox(width: 5.w,),
                                            Text(
                                              formatApiTime(item.timestamp.toString()),
                                              style: TextStyle(
                                                color: AppColorsGold.white,
                                                fontFamily: 'ReadexPro',
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                        ],
                                        ),
                      ),
                    );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
