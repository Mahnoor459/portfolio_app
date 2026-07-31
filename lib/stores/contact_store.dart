import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobx/mobx.dart';

part 'contact_store.g.dart';

class ContactStore = _ContactStore with _$ContactStore;

abstract class _ContactStore with Store {
  @observable
  String name = '';

  @observable
  String email = '';

  @observable
  String message = '';

  @observable
  bool isLoading = false;

  @observable
  String? successMessage;

  @action
  void setName(String value) => name = value;

  @action
  void setEmail(String value) => email = value;

  @action
  void setMessage(String value) => message = value;

  @action
  Future<void> submitContactForm() async {
    if (name.isEmpty || email.isEmpty || message.isEmpty) return;

    isLoading = true;
    try {
      await FirebaseFirestore.instance.collection('messages').add({
        'name': name,
        'email': email,
        'message': message,
        'timestamp': FieldValue.serverTimestamp(),
      });
      successMessage = 'Message sent successfully!';
      name = '';
      email = '';
      message = '';
    } catch (e) {
      successMessage = 'Failed to send message: $e';
    } finally {
      isLoading = false;
    }
  }
}