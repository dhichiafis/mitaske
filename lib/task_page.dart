import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mitaske/data/data.dart';
import 'package:mitaske/data/repository.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TextEditingController titleController=TextEditingController();
  final TextEditingController subtitleController=TextEditingController();
  final todoRepo=TodoRepository();
  @override
  void dispose(){
    super.dispose();
    titleController.dispose();
    subtitleController.dispose();
  }
  void createTodo()async{
    final todo=Todo(title: titleController.text,subtitle: subtitleController.text);
    await todoRepo.insertTodo(todo);
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 16,right: 16),
          child: Column(
            children: [
              SizedBox(height: 34,),
              Text('THe NEW TODO'),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  helperText: 'enter the title ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
                ),
                keyboardType: TextInputType.text),
              SizedBox(height: 16,),
              TextField(
                controller: subtitleController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'enter the description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                keyboardType: TextInputType.multiline,
              ),
              SizedBox(height: 20,),
              InkWell(
                onTap: createTodo,
                child: Container(
                  width: double.infinity,
                    child: Center(
                      child: Text('create Todo',style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color:Colors.white),),
                    ),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20)
                    ),
                  
                ),
              )
          
              
            ],
          ),
        ),
      ),
    );
  }
}