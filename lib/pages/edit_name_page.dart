import 'package:crud_firebase/services/firebase_service.dart';
import 'package:flutter/material.dart';

class EditNamePage extends StatefulWidget {
  const EditNamePage({super.key});

  @override
  State<EditNamePage> createState() => _EditNamePageState();
}

class _EditNamePageState extends State<EditNamePage> {
  TextEditingController nameController = TextEditingController(text: "");
  Map arguments = {}; // Variable para guardar los datos

  @override
  void didChangeDependencies() {
    // Esto se ejecuta antes del build y solo una vez al iniciar
    arguments = ModalRoute.of(context)!.settings.arguments as Map;
    nameController.text = arguments['name'];
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Name')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                hintText: 'Ingrese la modificacion',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                // Pasamos el UID real que viene de la base de datos
                await updatePeople(arguments['uid'], nameController.text).then((
                  _,
                ) {
                  Navigator.pop(context);
                });
              },
              child: const Text("Actualizar"),
            ),
          ],
        ),
      ),
    );
  }
}
