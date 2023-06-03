import 'package:firedart/firedart.dart';

var data = Firestore.instance;

class CaydroFireBase {
  addDataWithCollection(String collection, Map<String, dynamic> hell) async {
    var coll = data.collection("$collection");
    try {
      coll.add(hell);
    } catch (e) {
      print('Exception :${e.toString()} ');
    }
    print("done");
  }

  deleteOne(id, String collection) {
    Firestore.instance.collection("${collection}").document(id).delete();
  }

  setDataWithCollection(
      String collection, Map<String, dynamic> hell, var docs) async {
    var coll = data.collection("$collection").document(docs);
    try {
      coll.set(hell);
    } catch (e) {
      print('Exception :${e.toString()} ');
    }
    print("done");
  }
}
