import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';



class TaskCard extends StatefulWidget {


  final Task task;
  final VoidCallback refresh;


  const TaskCard({

    super.key,

    required this.task,

    required this.refresh,

  });



  @override
  State<TaskCard> createState() => _TaskCardState();

}




class _TaskCardState extends State<TaskCard> {



  late Task task;   // local synced task

  late bool completed;

  String selectedDeadline = "";



  @override
  void initState(){

    super.initState();

    task = widget.task;

    completed = widget.task.completed;

  }



  @override
  void didUpdateWidget(TaskCard oldWidget) {

    super.didUpdateWidget(oldWidget);

    task = widget.task;

    completed = widget.task.completed;

  }



  void changeStatus() async {


    setState(() {

      completed = !completed;

    });


    await ApiService.updateTaskStatus(

      widget.task.id,

      completed,

    );

  }



  Future<void> selectDate(
      BuildContext context,
      TextEditingController controller,
  ) async {


    DateTime initialDate;


    try {

      initialDate = DateTime.parse(controller.text);

    } catch(e){

      initialDate = DateTime.now();

    }



    DateTime? picked = await showDatePicker(

      context: context,

      initialDate: initialDate,

      firstDate: DateTime.now(),

      lastDate: DateTime(2035),

    );


    if(picked != null){


      String formatted =
          "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";

      controller.text = formatted;
      selectedDeadline = formatted;   // ✅ FIXED SOURCE OF TRUTH

    }

  }




  void showEditDialog(){


    TextEditingController titleController =
        TextEditingController(
          text: task.title,
        );


    TextEditingController descController =
        TextEditingController(
          text: task.description,
        );

    selectedDeadline = task.deadline;

    TextEditingController deadlineController =
        TextEditingController(
          text: selectedDeadline,
        );


    int selectedPriority = task.priority;



    showDialog(


      context: context,


      builder:(context){


        return AlertDialog(


          title: const Text("Edit Task"),



          content: Column(


            mainAxisSize: MainAxisSize.min,


            children: [


              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText:"Title",
                ),
              ),



              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText:"Description",
                ),
              ),



              const SizedBox(height:10),



              TextField(

                controller: deadlineController,

                readOnly: true,

                decoration: const InputDecoration(
                  labelText:"Deadline",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),

                onTap: (){

                  selectDate(
                    context,
                    deadlineController,
                  );

                },

              ),



              const SizedBox(height:10),




              DropdownButtonFormField<int>(

                value: selectedPriority,

                decoration: const InputDecoration(
                  labelText: "Priority",
                  border: OutlineInputBorder(),
                ),

                items: const [

                  DropdownMenuItem(
                    value:1,
                    child:Text("Low"),
                  ),

                  DropdownMenuItem(
                    value:2,
                    child:Text("Medium"),
                  ),

                  DropdownMenuItem(
                    value:3,
                    child:Text("High"),
                  ),

                ],

                onChanged:(value){

                  selectedPriority = value!;

                },

              ),


            ],

          ),




          actions:[


            TextButton(

              onPressed:(){

                Navigator.pop(context);

              },

              child:const Text("Cancel"),

            ),




            ElevatedButton(

              onPressed:() async {

  print("===== UPDATE TASK DEBUG =====");
  print("Title: ${titleController.text}");
  print("Description: ${descController.text}");
  print("Priority: $selectedPriority");
  print("Deadline: ${deadlineController.text}");
                await ApiService.updateTask(

                  widget.task.id,

                  titleController.text,

                  descController.text,

                  selectedPriority,

                  selectedDeadline,   // FIXED (NO parsing anymore)

                );


                Navigator.pop(context);

                widget.refresh();

              },


              child:const Text("Save"),

            )


          ],

        );


      },

    );

  }






  String getPriorityText(int priority){

    if(priority == 1){
      return "Low";
    }
    else if(priority == 2){
      return "Medium";
    }
    else{
      return "High";
    }

  }




  @override
  Widget build(BuildContext context){


    return Card(


      margin: const EdgeInsets.all(10),


      child: ListTile(



        leading: IconButton(


          onPressed: changeStatus,


          icon: Icon(

            completed
                ? Icons.check_circle
                : Icons.circle_outlined,

            color: completed
                ? Colors.green
                : Colors.grey,

          ),

        ),




        title: Text(

          task.title,

          style: TextStyle(

            decoration: completed
                ? TextDecoration.lineThrough
                : null,

          ),

        ),




        subtitle: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [


            Text(task.description),

            Text(
              completed ? "Completed" : "Pending",
            ),

            Text(
              "Priority: ${getPriorityText(task.priority)}",
            ),

            Text(
              "Deadline: ${task.deadline}",
            ),


          ],

        ),




        trailing: Row(

          mainAxisSize: MainAxisSize.min,

          children:[



            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: showEditDialog,
            ),




            IconButton(

              icon: const Icon(Icons.delete),

              onPressed: () async {


                await ApiService.deleteTask(

                  widget.task.id,

                );


                widget.refresh();

              },

            ),



          ],

        ),


      ),


    );

  }


}