import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

// ignore: must_be_immutable
class ToDoTile extends StatelessWidget {
  final String taskName;
  final String description;
  Function(BuildContext)? deleteFunction;
  Function(BuildContext)? showEditTask;

   ToDoTile({
  super.key,
  required this.taskName,
  required this.description,
  required this.deleteFunction,
  required this.showEditTask,
  }
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: DrawerMotion(),
          extentRatio: 0.2,
        children: [
          SlidableAction(
            onPressed: deleteFunction,
            icon: Icons.delete,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.horizontal(left: Radius.zero,right: Radius.circular(10)),
          ),
        ],
        ),
        startActionPane: ActionPane(
          motion:DrawerMotion(),
          extentRatio: 0.2,
          children: [
         SlidableAction(onPressed:showEditTask ,
          icon: Icons.edit,
            backgroundColor: Colors.greenAccent,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.horizontal(left: Radius.circular(10),right:Radius.zero ),
         )
        ]),
        child: Container(
          padding: EdgeInsets.all(10),
          width: 340,
          height: 100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(taskName ,
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                ),
                SizedBox(height: 5),
              Text(description,
              style: TextStyle(color: Colors.white))],
          ),
          decoration: BoxDecoration(
            color: Colors.deepOrange,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: 2,
            color: Colors.deepOrange,
            )
          ),
        ),

      ),
    );
  }
}