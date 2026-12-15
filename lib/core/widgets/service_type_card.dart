import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:operation_app/core/functaions/app_icons.dart';
import 'package:operation_app/features/services_request/model/service_type_model.dart';

class ServiceTypeCard extends StatefulWidget {
  final ServiceTypeResponseModel item;
  final int initialQuantity;

  /// تُنادى عند الضغط على زر التأكيد
  final void Function(ServiceTypeResponseModel item, int quantity)? onConfirm;

  const ServiceTypeCard({
    super.key,
    required this.item,
    this.initialQuantity = 0,
    this.onConfirm,
  });

  @override
  State<ServiceTypeCard> createState() => _ServiceTypeCardState();
}

class _ServiceTypeCardState extends State<ServiceTypeCard> {
  late int quantity;
  late final TextEditingController _inputController;

  @override
  void initState() {
    super.initState();
    quantity = widget.initialQuantity;
    _inputController = TextEditingController(
      text: quantity > 0 ? '$quantity' : '',
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _increment() => setState(() => quantity++);

  void _decrement() {
    if (quantity > 0) setState(() => quantity--);
  }

  // ===== الجزء المتغيّر حسب typeOfCount =====
  Widget _buildCountSection(ThemeData theme) {
    switch (widget.item.typeOfCount) {
      case 2:
        // عداد زيادة / نقصان
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CounterButton(
              icon: Icons.remove,
              onPressed: quantity > 0 ? _decrement : null,
            ),
            SizedBox(
              width: 40,
              child: Text(
                '$quantity',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            _CounterButton(
              icon: Icons.add,
              onPressed: _increment,
            ),
          ],
        );

      case 3:
        // حقل إدخال رقمي
        return TextField(
          controller: _inputController,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: 'أدخل الكمية',
            isDense: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onChanged: (value) {
            setState(() => quantity = int.tryParse(value) ?? 0);
          },
        );

      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSingleRequest = widget.item.typeOfCount == 1;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Icon(
                AppIcons.fromName(widget.item.logoCode),
                size: 30,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.item.nameAr ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              widget.item.nameEn ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),

            // ===== العداد أو حقل الإدخال (مخفي في الحالة 1) =====
            if (!isSingleRequest) ...[
              _buildCountSection(theme),
              const SizedBox(height: 8),
            ],

            // ===== زر التأكيد =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSingleRequest
                    ? () => widget.onConfirm?.call(widget.item, 1)
                    : (quantity > 0
                        ? () => widget.onConfirm?.call(widget.item, quantity)
                        : null),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(isSingleRequest ? 'طلب' : 'تأكيد الطلب'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const _CounterButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: IconButton.filledTonal(
        padding: EdgeInsets.zero,
        iconSize: 20,
        onPressed: onPressed,
        icon: Icon(icon),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:operation_app/core/functaions/app_icons.dart';
// import 'package:operation_app/features/services_request/model/service_type_model.dart';

// class ServiceTypeCard extends StatelessWidget {
//   final ServiceTypeResponseModel item;
//   const ServiceTypeCard({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final active = item.isActive ?? false;

//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: () {
//           // التنقل لتفاصيل الخدمة
//         },
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircleAvatar(
//                 radius: 30,
//                 backgroundColor: theme.colorScheme.primaryContainer,
//                 child: Icon(
//                   // Icons.miscellaneous_services,
//                   AppIcons.fromName(item.logoCode),
//                   size: 30,
//                   color: theme.colorScheme.primary,
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 item.nameAr?? '',
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: theme.textTheme.titleMedium
//                     ?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 item.nameEn?? '',
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: theme.textTheme.bodySmall,
//               ),
//               const SizedBox(height: 8),
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: (active ? Colors.green : Colors.grey)
//                       .withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   active? 'فعّال' : 'غير فعّال',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: active ? Colors.green : Colors.grey,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }