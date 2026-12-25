import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'dart:async';

class TimerPage extends HookWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final seconds = useState(0);
    final isRunning = useState(false);
    useEffect(() {
      if (!isRunning.value) {
        return null;
      }

      final timer = Timer.periodic(Duration(seconds: 1), (_) {
        seconds.value++;
      });
      return timer.cancel;
    }, [isRunning.value]);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Text("${seconds.value}"),
              ElevatedButton(
                onPressed: () => isRunning.value = !isRunning.value,
                child: Text(isRunning.value ? "Stop" : "Start"),
              ),
              ElevatedButton(
                onPressed: () {
                  seconds.value = 0;
                },
                child: Text("Reset"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
