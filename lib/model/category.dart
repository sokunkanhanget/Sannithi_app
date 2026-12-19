import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Category {
  final String id;
  String name;

  Category(this.name) : id = uuid.v4();
}