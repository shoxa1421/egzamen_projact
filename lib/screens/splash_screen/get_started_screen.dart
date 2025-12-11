import 'package:egzamen_lesson/cubit/get_started_cubit.dart';
import 'package:egzamen_lesson/cubit/get_started_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10),
            ),
            fixedSize: Size(345, 50),
            backgroundColor: Color(0xff006EE9),
          ),
          onPressed: () {
            pageController.nextPage(
              duration: Duration(milliseconds: 500),
              curve: Curves.linear,
            );
            if (pageController.page?.toInt() == 2){
              Navigator.pushReplacementNamed(context, '/login');
            }
          },
          child: Text(
            'Get Started',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ),
      ),
      
      body: BlocBuilder<GetStartedCubit, GetStartedState>(
        builder: (context, state) {
          if (state is GetStartedInitialState) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 46),
              child: PageView.builder(
                controller: pageController,
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28),
                        child: Image.asset(state.data[index]['image']),
                      ),
                      SizedBox(height: 24),
                      Text(
                        state.data[index]['title'],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 36.95),
                        child: Text(
                          state.data[index]['description'],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff4a4646),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Spacer(),
                    ],
                  );
                },
              ),
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
