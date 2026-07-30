import 'package:flutter/material.dart';
import 'package:mitaske/customappbar.dart';
import 'package:mitaske/task_page.dart';
import 'package:mitaske/widget/task_widget.dart';

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return TaskPage();
        }));
      },child: Text('this is'),),
      backgroundColor: Colors.white,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            CustomAppBar(),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Divider(
                thickness: 0.5,
                indent: 100,
              ),
            ),
            Expanded(
              //width: double.infinity,
              //height: 745,
              child: ListView.builder(
                itemCount: 20,
                scrollDirection: Axis.vertical,
                itemBuilder: (BuildContext context,int  index){
                  return TaskWidget(onPress: (){},
                   date: '12 may 2026', subdate: "1:34 am ", 
                   title: 'This is title',
                  subtitle: "this is subtitle", index: index);
              }),
            ),
            SizedBox(height: 80,)
          ],
        ),
      ),
    );
  }
}