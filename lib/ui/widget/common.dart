import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

const rose = Color(0xFFD9668A);
const blush = Color(0xFFF2C9D8);

TextStyle ts(double size, [Color color = AppColors.textDark]) =>
    TextStyle(fontFamily: 'VarelaRound', fontSize: size, color: color);

class PinkButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const PinkButton(this.label, {super.key, this.onPressed});

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onPressed ?? () {},
    style: FilledButton.styleFrom(
      backgroundColor: rose,
      side: const BorderSide(color: AppColors.textDark, width: 0.8),
    ),
    child: FittedBox(child: Text(label, style: ts(13, Colors.white))),
  );
}

class OutlinedCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final VoidCallback? onTap;
  const OutlinedCard({super.key, required this.child, this.color = rose, this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 1.5),
        boxShadow: [BoxShadow(color: color, offset: const Offset(0, 2))],
      ),
      child: child,
    ),
  );
}

// class FilterChips extends StatelessWidget {
//   final List<String> labels;
//   final int selected;
//   final ValueChanged<int>? onSelected;
//   const FilterChips({super.key, required this.labels, this.selected = 0, this.onSelected});

//   @override
//   Widget build(BuildContext context) => Wrap(
//     spacing: 8,
//     children: [
//       for (var i = 0; i < labels.length; i++)
//         GestureDetector(
//           onTap: () => onSelected?.call(i),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//             decoration: BoxDecoration(
//               color: i == selected ? rose : const Color(0xFFEDEDED),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(labels[i], style: ts(12, i == selected ? Colors.white : AppColors.textDark)),
//           ),
//         ),
//     ],
//   );
// }

class AssetIcon extends StatelessWidget {
  final String asset;
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const AssetIcon({super.key, required this.asset, required this.label, this.selected = false, this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          width: 46,
          height: 46,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: const Color(0xFFF9D5E0),
            shape: BoxShape.circle,
            border: selected ? Border.all(color: rose, width: 2.5) : null,
          ),
          child: SvgPicture.asset(asset),
        ),
        const SizedBox(height: 4),
        Text(label, textAlign: TextAlign.center, style: ts(10)),
      ],
    ),
  );
}

/// Back button, title and the white rounded sheet used by the detail screens.
class SheetScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const SheetScaffold({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      backgroundColor: AppColors.background,
      centerTitle: true,
      leading: const BackButton(color: rose),
      title: Text(title, style: ts(16)),
    ),
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: ListView(padding: const EdgeInsets.all(20), children: children),
    ),
  );
}
