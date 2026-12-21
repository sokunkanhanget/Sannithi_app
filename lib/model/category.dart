import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Category {
  final String id;
  String name;

  Category(this.name, {String? id}) : id = id ?? uuid.v4();
}
