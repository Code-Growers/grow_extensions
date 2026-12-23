import 'package:flutter/widgets.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    final int two = 1.add(1);
    final List<String> names = <String>[
      'garfield',
      'tom',
      'garfield',
    ].simpleUniq.mapToList((name) => name.capitalize);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Text(
          '$two cats: ${names.join(', ')}',
          style: const TextStyle(fontSize: 24).bold,
        ),
      ),
    );
  }
}
