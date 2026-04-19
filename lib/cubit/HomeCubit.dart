import 'package:bloc/bloc.dart';
import '../services/ApiService.dart';
import 'HomeState.dart';
class SneakersCubit extends Cubit<SneakersState> {
  SneakersCubit() : super(SneakersLoadingState()) {
    callApiService();
  }
  Future<void> callApiService() async {
    try {
      final result = await ApiService.getSneakers();
      emit(SneakersLoadedState(data: result));
    } catch (e) {
      emit(SneakersErrorState(errorText: e.toString()));
    }
  }

  void pickSneakers(int index) async {
    emit(SneakersLoadedState(
        data: (state as SneakersLoadedState).data, index: index));
  }
}