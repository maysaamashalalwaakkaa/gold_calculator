import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../data_gold/data_source/remote_data_source_gold.dart';
import '../../../data_gold/models/gold_model.dart';


part 'gold_event.dart';
part 'gold_state.dart';

class GoldBloc extends Bloc<GoldEvent, GoldState> {
  final RemoteDataSourceGold remoteDataSourceGold;
  GoldBloc({required this.remoteDataSourceGold}) : super(GoldInitial()) {
   on<GetAllGold>(
     (event, emit) async {
       print('-بدا طلب البيانات');
       emit(GoldLoadingState());
       try{
         final data= await remoteDataSourceGold.getGold();
         emit(GoldSuccessState(data));
         print(' - وصلت البيانات بنجاح');

       }
       on Exception catch(e){
         print(' - حصل خطأ: $e');

         emit(GoldErrorState(e.toString()));
       }

     },
   );
  }
}
