import 'package:firedart/firedart.dart';
import 'package:notes/Consts/firebase_collections.dart';

class FirebaseActions {
  var singleTonFireBase = Firestore.instance;
  Future addData(String title, String defaultData, String id) async {
    try {
      var dataCollection =
          singleTonFireBase.collection(rememberDefaultWidgetsData);
      dataCollection.add({
        "title": "$title",
        "defaultWidget": defaultData,
        "id": id,
      });
      print("done");
    } catch (e) {
      print("e");
    }
  }
}
