import 'package:untitled/constants.dart';

class MessageModel {
  final String message;
  final String id;

  MessageModel(this.message, this.id);
  factory MessageModel.fromJson(jsonDta) {
    return MessageModel(jsonDta[KMessage], jsonDta['id']);
  }
}
