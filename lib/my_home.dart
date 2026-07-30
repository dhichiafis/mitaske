import 'package:flutter/material.dart';
import 'package:mitaske/customappbar.dart';
import 'package:mitaske/data/data.dart';
import 'package:mitaske/task_page.dart';
import 'package:mitaske/widget/task_widget.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  final List<Todo> mytodos=[
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
    Todo(title: 'the first ', subtitle: "thsi is teh description of the first", datetime: DateTime(2026,2,2,23)),
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                itemCount: mytodos.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (BuildContext context,int  index){
                  //final item=mytodos[index];
                  return Dismissible(
                    key: Key(index.toString()) ,
                    onDismissed: (_){
                      setState(() {
                        mytodos.removeAt(index);
                      });
                    },
                    child: TaskWidget(onPress: (){},
                     date: '12 may 2026', subdate: "1:34 am ", 
                     title: "${mytodos[index].title}",
                    subtitle: "${mytodos[index].subtitle}", index: index),
                  );
              }),
            ),
            SizedBox(height: 80,)
          ],
        ),
      ),
    );
  }
}