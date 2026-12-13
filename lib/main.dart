import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'features/gold_conversion/data_gold/data_source/remote_data_source_gold.dart';
import 'features/gold_conversion/presentation/manger/gold/gold_bloc.dart' show GoldBloc, GetAllGold;
import 'features/gold_conversion/presentation/pages/gold_page.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 1542),
      minTextAdapt: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => GoldBloc(remoteDataSourceGold: RemoteDataSourceGold())..add(GetAllGold()),),
        ],
        child: Builder(
            builder: (context) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                home: GoldPage(),
              );
            }
        ),
      ),
    );
  }
}
