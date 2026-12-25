import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

import 'memoized_page.dart';

void main() {
  runApp(const MaterialApp(home: MemoizedPage()));
}

class CounterPage extends HookWidget {
  const CounterPage({super.key});
  @override
  Widget build(BuildContext context) {
    final counter = useState(0);
    useEffect(() {
      debugPrint('${counter.value}');
      return null;
    }, [counter.value]);

    return Scaffold(
      appBar: AppBar(title: Text("Counter")),
      body: Center(
        child: Column(
          children: [
            Text("Counter Value ${counter.value}"),

            Row(
              children: [
                ElevatedButton(
                  onPressed: counter.value < 10
                      ? () {
                          counter.value += 1;
                        }
                      : null,
                  child: Text("Increment"),
                ),
                ElevatedButton(
                  onPressed: counter.value > 0
                      ? () {
                          counter.value -= 1;
                        }
                      : null,

                  child: Text("Decrement"),
                ),
                ElevatedButton(
                  onPressed: () {
                    counter.value = 0;
                  },
                  child: Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
