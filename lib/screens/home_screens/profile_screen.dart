import 'package:egzamen_lesson/service/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff006ee9),
        title: Text('profile',style: GoogleFonts.poppins(color:Colors.white,fontWeight: FontWeight.w500,fontSize: 16 ),),
      ),
      body: Column(
        children: [
          CircleAvatar(
            radius: 44,

            backgroundColor: const Color.fromARGB(255, 239, 239, 239),
            backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/9815/9815472.png'),
          ),
         SizedBox(height: 12,),
           Text('Phillip Williamson',style: GoogleFonts.poppins(color:Color(0xff006ee9),fontWeight: FontWeight.w600,fontSize: 16 ),),
      SizedBox(height: 14,),
        Text('UI UX Designer',style: GoogleFonts.poppins(color:Color(0xff4a4646),fontWeight: FontWeight.w500,fontSize: 12 ),),
      SizedBox(height: 20,),
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 60),
         child: Row(
          children: [
            Icon(Icons.location_on,color: Color(0xff006ee9),size: 15,),
            Text('Malang, Indonesia',style: GoogleFonts.poppins(color:Color(0xff4a4646),fontWeight: FontWeight.w400,fontSize: 10 ),),
             SizedBox(width: 20,),
               Container(
          height: 18,
          width: 1,
          color: Color(0xff006ee9).withAlpha(20),
               ),
               SizedBox(width: 20,),
          Icon(Icons.bookmark_add_outlined,color: Color(0xff006ee9),size: 15,),
            Text('2653 Task Completed',style: GoogleFonts.poppins(color:Color(0xff4a4646),fontWeight: FontWeight.w400,fontSize: 10 ),),
          ],
         ),
       ),
       SizedBox(height: 40,),
       Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20),
         child: Column(
           children: [
             Row(
              children: [
                SvgPicture.asset('assets/icons/profile.svg',color: Color(0xff006ee9),width: 40,height: 40,),
                SizedBox(width: 15,),
              Text('My Profile',style: GoogleFonts.poppins(color:Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
              ],  
             ),
             SizedBox(height: 30,),
                Row(
              children: [
                SvgPicture.asset('assets/icons/profile.svg',color: Color(0xff006ee9),width: 40,height: 40,),
                SizedBox(width: 15,),
              Text('Statistic',style: GoogleFonts.poppins(color:Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
              ],  
             ),
SizedBox(height: 30,),
                Row(
              children: [
                SvgPicture.asset('assets/icons/profile.svg',color: Color(0xff006ee9),width: 40,height: 40,),
                SizedBox(width: 15,),
              Text('Location',style: GoogleFonts.poppins(color:Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
              ],  
             ),
SizedBox(height: 30,),
                Row(
              children: [
                SvgPicture.asset('assets/icons/profile.svg',color: Color(0xff006ee9),width: 40,height: 40,),
                SizedBox(width: 15,),
              Text('Settings',style: GoogleFonts.poppins(color:Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
              ],  
             ),
             SizedBox(height: 30,),
             Row(
               children: [
                 IconButton(onPressed: (){
                           StorageService.deleteInfo(key: 'email');
                           StorageService.deleteInfo(key: 'password');
                           Navigator.pushReplacementNamed(context, '/login');
                         }, icon: Icon(Icons.logout,size: 40,color: Color(0xff006ee9,),),
                         ),
                              Text('Settings',style: GoogleFonts.poppins(color:Colors.black,fontWeight: FontWeight.w400,fontSize: 22),),
               ],
             ),
           ],
         ),
       ),
        ],
      ),
    );
  }
}