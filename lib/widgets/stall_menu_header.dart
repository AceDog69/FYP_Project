import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Only Stall Menu opts into this adaptive Back/title/Cart row.
class StallMenuHeader extends StatelessWidget {
  const StallMenuHeader({super.key, required this.itemCount, required this.onCart});
  final int itemCount;
  final VoidCallback onCart;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
    decoration: const BoxDecoration(color: primaryOrange,
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
    child: LayoutBuilder(builder: (context, constraints) {
      const titleStyle = TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700);
      double width(String value, TextStyle style) {
        final painter = TextPainter(text: TextSpan(text: value, style: DefaultTextStyle.of(context).style.merge(style)),
          textDirection: Directionality.of(context), textScaler: MediaQuery.textScalerOf(context), maxLines: 1)..layout();
        final result = painter.width; painter.dispose(); return result;
      }
      const actionWidth = 48.0;
      final inline = 48 + 12 + width('Stall Menu', titleStyle) + 12 + (actionWidth < 48 ? 48 : actionWidth) <= constraints.maxWidth;
      final cart = Semantics(button: true, label: 'Shopping cart, $itemCount items', child: IconButton(
        key: const ValueKey('stall-menu-cart'), tooltip: 'Shopping cart, $itemCount items', onPressed: onCart,
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48), icon: Stack(clipBehavior: Clip.none, children: [
          const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 26),
          if (itemCount > 0) Positioned(right: -9, top: -8, child: Container(key: const ValueKey('stall-menu-cart-badge'),
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18), child: Text(itemCount > 99 ? '99+' : '$itemCount',
              textAlign: TextAlign.center, style: const TextStyle(color: primaryOrange, fontSize: 11, fontWeight: FontWeight.w700))))])));
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          IconButton(tooltip: 'Back', onPressed: Navigator.canPop(context) ? () => Navigator.maybePop(context) : null,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48), icon: const Icon(Icons.arrow_back, color: Colors.white)),
          const SizedBox(width: 12), const Expanded(child: Text('Stall Menu', style: titleStyle)),
          if (inline) ...[const SizedBox(width: 12), cart],
        ]),
        if (!inline) ...[const SizedBox(height: 8), Align(alignment: Alignment.centerRight, child: cart)],
      ]);
    }),
  );
}
