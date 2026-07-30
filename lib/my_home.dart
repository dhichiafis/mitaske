import 'package:flutter/material.dart';
import 'package:mitaske/customappbar.dart';
import 'package:mitaske/data/data.dart';
import 'package:mitaske/data/repository.dart';
import 'package:mitaske/task_page.dart';
import 'package:mitaske/widget/task_widget.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  //final List<Todo> mytodos=[];
  final todorepo=TodoRepository();
  List<Todo> mytodos=[];

  @override
  void initState(){
    super.initState();
    loadTodos();

  }
  Future<void>loadTodos()async{
    mytodos=await todorepo.getTodos();

  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: ()async{
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return TaskPage();
        }));
        await loadTodos();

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
              child:mytodos.isNotEmpty? ListView.builder(
                itemCount: mytodos.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (BuildContext context,int  index){
                  final item=mytodos[index];
                  return Dismissible(
                    key: Key(index.toString()),
                    background: Container(
                      alignment: Alignment.center,
                      child: Icon(Icons.delete,color: Colors.white,size: 35,),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: Colors.green 
                      ),
                    ),
                    onDismissed: (_){
                      setState(() {
                        mytodos.remove(item);
                      });
                    },
                    child: TaskWidget(onPress: (){},atodo: mytodos[index],),
                  );
              }):Column(
                children: [
                  Text('ENTER YOUR TODOS')
                ],
              )
            ),
            SizedBox(height: 80,)
          ],
        ),
      ),
    );
  }
}