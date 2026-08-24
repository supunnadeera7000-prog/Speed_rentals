  import 'package:flutter/material.dart';
  //import 'package:carousel_slider/carousel_slider.dart';
  import 'se.dart';
  import 'mybooking.dart';
  import 'steting.dart';
  import 'package:firebase_auth/firebase_auth.dart';
  import 'loginbtn.dart';
  import 'profile.dart';
  

  /// A simple reusable bottom widget to avoid unused import warning.
  void main() {
    runApp(Bottom());
  }


  
  
  class Bottom  extends StatefulWidget {
     
    const Bottom({super.key});

    @override
    State<Bottom> createState() => BottomState();

  }

  class BottomState extends State<Bottom> {
    @override
    Widget build(BuildContext context) {
      return Scaffold(
      

    
          appBar: AppBar(
             
              
              title: Center(
                child: Image.asset(
                  "assets/WhatsApp_Image_2026-05-24_at_20.16.40-removebg-preview.png",
                  width: 500,
                  height: 100,
                ),
              ),
              elevation: 10,
              shadowColor: const Color.fromARGB(215, 32, 33, 34),
              toolbarHeight: 70,
              backgroundColor:  const Color.fromRGBO(33, 150, 243, 1),
          ),

          

          body: SingleChildScrollView(//body
            //Row(children: [],),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Padding(
                padding: const EdgeInsets.all(10),


              

                child: Column(
                    children: [


                        Row
                  ( 
                  //  mainAxisAlignment: MainAxisAlignment.start,
                  //  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [

                 Padding(
                   padding: const EdgeInsets.only(left:10.0),
                   child: Container(decoration: BoxDecoration(
                    color: const Color.fromARGB(107, 36, 36, 154),
                    borderRadius: BorderRadius.circular(8),
                   ),child: Image.asset("assets/appbar2jpeg.jpeg", fit: BoxFit.fill,height: 200,width:300,),
                   
                   ),
                 ),
                        

                    
           
                  

                ],),

                SizedBox(height: 100,),


                      Row(
                        //mainAxisAlignment: MainAxisAlignment.,
                        children: [
            
                          Container(
                            width: 150,
                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(61, 33, 149, 243),
                              borderRadius: BorderRadius.circular(20),),
                            child: Column(
                               mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  iconSize: 60,
                                  icon: const Icon(Icons.search_outlined),
                                  color:Color.fromARGB(255, 247, 244, 244),
                                  onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) =>     const CarSearchScreen(),
)
);
                                   // print("Search button pressed");
                                  },
                                  
                                ),
                                SizedBox(height: 8),
                                const Text(
                                  'Search',
                                  style: TextStyle(
                                    color: Color.fromARGB(251, 11, 11, 11),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            )
                            ),
                              SizedBox(width:  20),
            
            
                               Container(
                            width: 150,
                            height: 120,
                            decoration: BoxDecoration(
                              color:const Color.fromARGB(61, 33, 149, 243),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                               IconButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          if (FirebaseAuth.instance.currentUser == null) {
            return const LoginBtn();
          } else {
            return const ProfilePage();
          }
        },
      ),
    );
  },
                                iconSize: 60,
                                icon: Icon(Icons.person),
                                color: Color.fromARGB(255, 245, 244, 244),),
                                SizedBox(height: 8),
                                Text(
                                  'Profile',
                                  style: TextStyle(
                                    color: Color.fromARGB(251, 2, 2, 2),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
            
                          ),
                              ],
                      ),
                  
                      SizedBox(height: 20),
            
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                  
                        children: [
                          Container(
                            width: 150,
                            height: 120,
                           // color: const Color.fromARGB(214, 44, 30, 248),
                           decoration: BoxDecoration(
                              color:const Color.fromARGB(61, 33, 149, 243),
                               borderRadius: BorderRadius.circular(20),
                            ),
            
            
                            child: Center(
            
                              child: Column(
            
                                children: [
                                  IconButton(
                                    
                                    icon: Icon(Icons.my_library_books_outlined),
                                  
                                    color:Color.fromARGB(255, 245, 244, 244),
                                    onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context) =>  const Mybooking(),
));
                                      //print("My Bookings button pressed");
                                    },
                                    iconSize: 60,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'MY BOOKINGS',
                                    style: TextStyle(
                                      color: Color.fromARGB(251, 9, 9, 9),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                            
                            
            
                              SizedBox(width: 20),

                               Container(
                            width: 150,
                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(61, 33, 149, 243),
                              borderRadius: BorderRadius.circular(20),),

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    iconSize: 60,
                                    icon: const Icon(Icons.settings_outlined),
                                    color:Color.fromARGB(255, 245, 244, 244),
                                    onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
                                     // print("Settings button pressed");
                                    },
                                  ),
                                  SizedBox(height: 8),
                                  const Text(
                                    'Settings',
                                    style: TextStyle(
                                      color: Color.fromARGB(251, 9, 9, 9),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              
                              
                             ),
                              
                              
                              ],


                      ),


                       SizedBox(height: 50),
            
            
                       Divider(
                        color: Color.fromARGB(255, 79, 79, 79),
                        thickness: 3,
                        indent: 8,
                        endIndent: 8,),
                        SizedBox(height: 20),
                          
                          Text(
                            "RECOMMENDED FOR YOU",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Color.fromARGB(73, 0, 0, 0),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
            
                            SizedBox(height: 10),
                       Row(
                        children: [
                                   
                           Column(
                            children: [
                                      
                              
                              Container(
                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(27, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                  ),
                                  child:  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Image.asset(
                                        'assets/arugambe.jpeg',
                                        fit:BoxFit.cover
                                        ),
                                        SizedBox(
                                         width: 140,
                                          child: Divider(
                                            color: Color.fromARGB(255, 79, 79, 79),
                                            thickness: 3,
                                           
                                          ),
                                        ),
                                                  
                                         SizedBox(height: 10),
                                        Text("Arugam Bay",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Ampara",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                      ],
                                      
                                    ),
                                  ),
                                  ),
                                      
                            ],
                            
                                                     ),
                                   
                                   
                              SizedBox(width: 30,),
                                   
                                   
                               Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/dabulla.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    Text("Dambulla cave Tample",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Matale",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),
                            
                                   
                                   
                        ],
                                   
                                   
                        
                       ),


                         SizedBox(height: 30,),

                       Row(
                        children: [
                            Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/ella.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 2),
                                    Text("Ella",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Badulla",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                              SizedBox(width: 30,),

                            Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/galla.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                     Text("Galla Fort",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Galla",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                        ],

                       ),

                        SizedBox(height: 30,),
                       Row(
                        children: [
                              Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/horton.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                      SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                     Text("Horton Plains",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("District: Nuwara Eliya",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                              SizedBox(width: 30,),

                                      Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/Kandy.jpeg',
                                      fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("Tample of Tooth",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Kandy",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                        ],
                       ),
                     
                      SizedBox(height: 30,),


                             Row(
                        children: [
                              Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/mirissa.jpeg',
                                       fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                   Text("Mirissa Beach",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Matara",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                              SizedBox(width: 30,),

                                    Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/sigiriya.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                     Text("Sigiriya",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Matale",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                        ],
                       ),
                     
                      SizedBox(height: 30,),
                       



                              Row(
                        children: [
                              Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/siri.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 8),
                                    Text("Adam,s Peak",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Ratnapura",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                              SizedBox(width: 30,),

                                      Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/enthot.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                   Text("Benthota",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("Districts :  Galla",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                             

                                 

                        ],
                       ),
                     
                      SizedBox(height: 30,),
                       


                              Row(
                        children: [
                             Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/yala.jpeg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 0),
                                    Text("Yala NAtion Park",
                                        
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),fontWeight:FontWeight.bold
                                        ),
                                        ),
                                        Text("District: Hambanthota",
                                        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),)
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                              SizedBox(width: 30,),

                                     Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/logo.png',
                                        width: 100,
                                        height: 130,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("by Speed Rentals",
                                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),),
                                  ],
                                ),
                            
                            
                            
                          
                              ),
                        ],
                       ),
                     
                      SizedBox(height: 30,),
                       


                              Row(
                        children: [
                              Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/logo.png',
                                        width: 100,
                                        height: 130,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("by Speed Rentals",
                                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),),
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                              SizedBox(width: 30,),

                                     Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/logo.png',
                                        width: 100,
                                        height: 130,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("by Speed Rentals",
                                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),),
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                        ],
                       ),
                     
                      SizedBox(height: 30,),
                       


                              Row(
                        children: [
                             Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/logo.png',
                                        width: 100,
                                        height: 130,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("by Speed Rentals",
                                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),),
                                  ],
                                ),
                            
                            
                            
                          
                              ),


                              SizedBox(width: 30,),

                                   Container(

                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(33, 33, 47, 243),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Image.asset(
                                        'assets/logo.png',
                                        width: 100,
                                        height: 130,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 140,
                                      child: Divider(
                                        color: Color.fromARGB(255, 79, 79, 79),
                                        thickness: 3,
                                      ),
                                    ),

                                    SizedBox(height: 10),
                                    Text("by Speed Rentals",
                                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0),),),
                                  ],
                                ),
                            
                            
                            
                          
                              ),

                        ],
                       ),
                     
                      SizedBox(height: 15,),
                       
                       
                        Divider(
                        color: Color.fromARGB(255, 79, 79, 79),
                        thickness: 5,
                        
                        ),
            
                  
                    ],
                  ),
                ),
              
            ),
          ),
        );
      
          


    }


  }
        