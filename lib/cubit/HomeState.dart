import 'package:sneakers_app/models/SneakersModel.dart';

abstract class SneakersState {}

class SneakersLoadingState extends SneakersState {}

class SneakersErrorState extends SneakersState {
  final String errorText;
  SneakersErrorState({
    required this.errorText,
  });
}

class SneakersLoadedState extends SneakersState {
  final List<SneakersModel> data;
  final int index;
  SneakersLoadedState({
    required this.data,
    this.index = -1
  });
}