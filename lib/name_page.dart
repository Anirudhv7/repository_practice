import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

class NamePage extends HookWidget {
  const NamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final submittedName = useState("");
    final nameController = useTextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(child: TextField(controller: nameController)),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    submittedName.value = nameController.text;
                  },
                  child: Text("Submit"),
                ),
                ElevatedButton(
                  onPressed: () {
                    nameController.clear();
                    submittedName.value = "";
                  },
                  child: Text("Clear"),
                ),
              ],
            ),
            Text(submittedName.value),
          ],
        ),
      ),
    );
  }
}
