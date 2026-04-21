import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore db = FirebaseFirestore.instance;

Future<List> getpeople() async {
  List people = [];

  CollectionReference collectionReferencePeople = db.collection('people');
  QuerySnapshot queryPeolpe = await collectionReferencePeople.get();

  for (var documento in queryPeolpe.docs) {
    // 1. Esta es la línea del mapa que preguntaste antes
    final Map<String, dynamic> data = documento.data() as Map<String, dynamic>;

    // 2. ESTA ES LA LÍNEA NUEVA DE TU ÚLTIMA CAPTURA
    // Aquí creamos un objeto que guarda el nombre y el ID único
    final person = {"name": data['name'], "uid": documento.id};

    // 3. Agregamos ese objeto a nuestra lista
    people.add(person);
  }

  return people;
}

Future<void> addPeople(String name) async {
  await db.collection("people").add({"name": name});
}

Future<void> updatePeople(String uid, String newName) async {
  await db.collection("people").doc(uid).update({"name": newName});
}

Future<void> deletePeople(String uid) async {
  await db.collection("people").doc(uid).delete();
}
