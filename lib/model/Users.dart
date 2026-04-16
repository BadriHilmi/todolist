import 'package:hive/hive.dart';
part 'Users.g.dart';

@HiveType(typeId: 0)
class User extends HiveObject {
  @HiveField(0)
  late String fullname;
  @HiveField(1)
  late String email;
  @HiveField(2)
  late String password;
  @HiveField(3)
  late HiveList<ToDoList> toDoLists;
}

@HiveType(typeId: 1)
class ToDoList extends HiveObject {
  @HiveField(0)
  late String taskName;

  @HiveField(1)
  late String description;

  // Reference to the user who owns this to-do list
  @HiveField(2)
  User? user;
}
//Users.dart(in model)
