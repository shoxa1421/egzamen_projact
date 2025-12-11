import 'package:egzamen_lesson/cubit/main_cubit.dart';
import 'package:egzamen_lesson/cubit/main_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        if (state is MainIntialState) {
          return Scaffold(
            body: state.pages[state.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              onTap: (value) {
                context.read<MainCubit>().changePage(value);
              },
              items: [
                BottomNavigationBarItem(
                  
                  icon: SvgPicture.asset('assets/icons/home.svg'),
                   label: 'home',
                   ),
                BottomNavigationBarItem(
                  icon:SvgPicture.asset('assets/icons/shop.svg'),
                  label: 'calender',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/icons/profile.svg'),
                  label: 'profile',
                ),
              ],
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
