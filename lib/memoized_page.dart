import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

class MemoizedPage extends HookWidget {
  const MemoizedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> names = ["Ani", "Karthik", "Dhanush", "Adi", "Baddi"];
    final searchQuery = useState("");
    final showTitle = useState(false);
    final filteredNames = useMemoized(() {
      debugPrint("filtering Names...");
      return names.where((name) {
        return name.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }, [searchQuery.value]);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (showTitle.value) const Text("Name Search"),

            TextField(
              onChanged: (value) {
                searchQuery.value = value;
              },
            ),

            ElevatedButton(
              onPressed: () {
                showTitle.value = !showTitle.value;
              },
              child: const Text("Toggle Title"),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: filteredNames.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(filteredNames[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
