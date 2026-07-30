import 'package:flutter/material.dart';

class TaskWidget extends StatelessWidget {
  final void Function() onPress;
  final String date;
  final String subdate;
  final String title;
  final String subtitle;
  final int index;

  const TaskWidget({super.key,required this.onPress,
  required this.date,required this.subdate,required this.title,required this.subtitle,required this.index});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
                    onTap: (){},
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 600),
                      margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                      decoration: BoxDecoration(
                        //color: Colors.blue.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                         // BoxShadow(
                           // color: Colors.black,
                           // offset: Offset(0,4),
                           // blurRadius: 20
                          //)
                        ]
                      ),
                      child: ListTile(
                        leading: GestureDetector(
                          onTap: (){},
                          child: AnimatedContainer(
                            duration: Duration(milliseconds: 600),
                            decoration: BoxDecoration(
                              //color: Colors.blueAccent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey,width: .8
                              ),
                              
                            ),
                            child: Icon(Icons.check_box_outline_blank_outlined,color: Colors.black,),
                            ),
                        ),
                        title: Padding(
                          child: Text('${title}',style: TextStyle(
                            
                            fontWeight: FontWeight.w500),),
                          padding: EdgeInsets.only(top: 8)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${subtitle}',style: TextStyle(
                                fontWeight: FontWeight.w300
                              ),),
                              Align(
                                alignment: AlignmentGeometry.centerRight,
                                child: Column(
                                children: [
                                  Text('${date}',style: TextStyle(fontSize: 14),),
                                  Text('${subdate}',style: TextStyle(fontSize: 14),)
                                ],
                              ),
                              )
                    
                            ],
                          ),
                      ),
                    ),
                  );
  }
}