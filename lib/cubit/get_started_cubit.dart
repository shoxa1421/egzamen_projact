import 'package:bloc/bloc.dart';
import 'package:egzamen_lesson/cubit/get_started_state.dart';


class GetStartedCubit extends Cubit<GetStartedState> {
  GetStartedCubit() : super(GetStartedInitialState());
}
