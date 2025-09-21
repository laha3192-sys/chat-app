import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:untitled/constants.dart';
import 'package:untitled/models/message_model.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  List<MessageModel> messageList = [];
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  void sendMessages({required String message, required String email}) {
    messages.add({
      KMessage: message,
      KcreatedTime: DateTime.now(),
      "id": email,
    });
  }

  void getMessages() {
    messages.orderBy(KcreatedTime, descending: true).snapshots().listen((
      event,
    ) {
      messageList.clear();
      for (var doc in event.docs) {
        messageList.add(MessageModel.fromJson(doc));
      }
      emit(ChatSuccessState(messages: messageList));
    });
  }
}
