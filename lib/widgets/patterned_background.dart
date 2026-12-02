import 'package:material_ui/material_ui.dart';

/// Puts the small dotted background image from the assets behind [child],
/// repeated to fill the screen.
class PatternedBackground extends StatelessWidget {
  const PatternedBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.png'),
          repeat: ImageRepeat.repeat,
        ),
      ),
      child: child,
    );
  }
}
