
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/light_dart_cubit/states.dart';

class LightDarkCubit extends Cubit<LightDartkStates> {
  LightDarkCubit() : super(LightState());

  onPressed() {
    emit(DarkState());
  }
}
