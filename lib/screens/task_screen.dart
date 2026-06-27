import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import '../services/api_service.dart';


class TaskScreen extends StatefulWidget {

  const TaskScreen({super.key});


  @override
  State<TaskScreen> createState() => _TaskScreenState();

}



class _TaskScreenState extends State<TaskScreen>{


  late Future<List<Task>> tasks;



  @override
  void initState(){

    super.initState();

    tasks = ApiService.getTasks();

  }



  @override
  Widget build(BuildContext context){


    return Scaffold(

  floatingActionButton: FloatingActionButton(

    child: const Icon(Icons.add),

    onPressed: () async {


      await Navigator.push(

        context,

        MaterialPageRoute(

          builder:(context)=>
          const AddTaskScreen(),

        ),

      );


      setState(() {

        tasks = ApiService.getTasks();

      });


    },

  ),


appBar: AppBar(

  title: ElevatedButton(

    onPressed: () {},

    style: ElevatedButton.styleFrom(

      backgroundColor: Colors.white,

    ),

    child: const Text(

      "My Tasks",

      style: TextStyle(
        
        color: Colors.green,

        fontWeight: FontWeight.bold,

      ),

    ),

  ),

),



      body: FutureBuilder<List<Task>>(


        future: tasks,


        builder:(context,snapshot){



          if(snapshot.connectionState ==
              ConnectionState.waiting){

            return const Center(
              child:CircularProgressIndicator(),
            );

          }



          if(snapshot.hasError){

            return Center(
              child:Text(
                snapshot.error.toString(),
              ),
            );

          }



          final taskList = snapshot.data!;



          return ListView.builder(


            itemCount: taskList.length,


            itemBuilder:(context,index){


              return TaskCard(

  task: taskList[index],

  refresh: () {

    setState(() {

      tasks = ApiService.getTasks();

    });

  },

);

            },

          );


        },

      ),

    );


  }


}