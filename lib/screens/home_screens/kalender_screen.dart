import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class KalenderScreen extends StatelessWidget {
  const KalenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              alignment: Alignment.center,
              width: 96,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xff006ee9),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add,color: Colors.white,),
                     Text('Add Task',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                    ),
                ],
              ),
            ),
          ),
        ],
        toolbarHeight: 60,
        title: Row(
          children: [
            SvgPicture.asset('assets/icons/shop.svg',width: 20,height: 20,color: Color(0xff006ee9),),
          SizedBox(width: 3,),
            Text('Feb, 2022',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                  ),
          ],
        ),
      ),
      body:  ListView(
        children: [
          Column(
            children: [
                   SizedBox(height: 30,),
              SizedBox(
                height: 71,
                child: ListView.builder(
                  itemCount: 16,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (conrext,inddex){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal:10 ),
                      child: Container(
                        
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.blueAccent,
                     
                        ),
                        
                      ),
                    );
                  }),
              ),
                SizedBox(height: 30,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 52),
                  child: Row(
                    children: [
                       Text(
                    'Priority Task',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff006ee9),
                    ),
                  ),
                  Spacer(),
                      Text(
                    'Daily Task',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff474747),
                    ),
                  ),
                    ],
                  ),
                ),
               SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 164,
                  decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      border: Border.all(  color: Color.fromARGB(255, 240, 240, 240),)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal:23,vertical: 17 ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/icon.svg'),
                               SizedBox(width: 5,),
                               Text(
                      'UI Design',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff006ee9),
                      ),
                    ),
                    Spacer(),
                    SvgPicture.asset('assets/icons/n.svg'),
                          ],
                        ),
                      SizedBox(height: 12,),
                         Text(
                      'User interface (UI) design is the process designers use to build interfaces in software or computerized devices, focusing on looks or style. Designers aim to create interfaces which users find easy to use and pleasurable. UI design refers to graphical user interfaces and other forms e.g., voice-controlled interfaces.',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff4a4646),
                      ),
                    ),
                     ],
                    ),
                  ),
                ),
                  SizedBox(height: 20,),
                       Container(
                  width: double.infinity,
                  height: 164,
                  decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      border: Border.all(  color: Color.fromARGB(255, 240, 240, 240),)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal:23,vertical: 17 ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/icon.svg'),
                               SizedBox(width: 5,),
                               Text(
                      'Laravel Task',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff006ee9),
                      ),
                    ),
                    Spacer(),
                    SvgPicture.asset('assets/icons/n.svg'),
                          ],
                        ),
                      SizedBox(height: 12,),
                         Text(
                      'Laravel is a web application framework with expressive, elegant syntax. We believe development must be an enjoyable, creative experience to be truly fulfilling. Laravel attempts to take the pain out of developmentby easing common tasks used in the majority of web projects, such as authentication.',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff4a4646),
                      ),
                    ),
                     ],
                    ),
                  ),
                ),
               SizedBox(height: 20,),
                       Container(
                  width: double.infinity,
                  height: 164,
                  decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      border: Border.all(  color: Color.fromARGB(255, 240, 240, 240),)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal:23,vertical: 17 ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/icon.svg'),
                               SizedBox(width: 5,),
                               Text(
                      '',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff006ee9),
                      ),
                    ),
                    Spacer(),
                    SvgPicture.asset('assets/icons/n.svg'),
                          ],
                        ),
                      SizedBox(height: 12,),
                         Text(
                      'Image editing encompasses the processes of altering images, whether they are digital photographs, traditional photo-chemical photographs, or illustrations. Traditional analog image editing is known as photo retouching, using tools such as an airbrush to modify photographs or editing illustrations with any traditional art medium. ',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff4a4646),
                      ),
                    ),
                     ],
                    ),
                  ),
                ),
              ],
            ),
          ),
            ],
          ),
        ],
      ),
    );
  }
}