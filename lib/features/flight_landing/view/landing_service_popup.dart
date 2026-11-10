import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/core/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:operation_app/core/functaions/api_client.dart';
import 'package:operation_app/core/widgets/custom_text_field.dart';
import 'package:operation_app/features/flight_landing/cubit/landing_service_request_cubit.dart';
import 'package:operation_app/features/flight_landing/cubit/landing_service_request_state.dart';
import 'package:operation_app/features/flight_landing/model/landing_service_request_model.dart';

class LandingServicePopup extends StatefulWidget {
  final int? towerDataId;

  const LandingServicePopup({
    super.key,
    required this.towerDataId,
  });

  @override
  State<LandingServicePopup> createState() => _LandingServicePopupState();
}

class _LandingServicePopupState extends State<LandingServicePopup> {
  final TextEditingController disembCountController = TextEditingController(text: '0');
  final TextEditingController disEmbInftCountController = TextEditingController(text: '0');
  final TextEditingController freightLoadController = TextEditingController(text: '0');
  final TextEditingController normalMailController = TextEditingController(text: '0');
  final TextEditingController rapidMailController = TextEditingController(text: '0');


  @override
  void dispose() {
    // It's important to dispose controllers to prevent memory leaks
    disembCountController.dispose();
    disEmbInftCountController.dispose();
    freightLoadController.dispose();
    normalMailController.dispose();
    rapidMailController.dispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    // 1. أضفنا كلمة return هنا 👇
    return BlocConsumer<LandingServiceRequestCubit, LandingServiceRequestState>(
      listener: (context, state) {
        // الاستماع للحالات (Success, Error)
        if (state is LandingServiceRequestLoadingSuccess) {
          // إغلاق النافذة عند النجاح
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Data saved successfully!')),
          );
        } else if (state is LandingServiceRequestLoadingFailure) {
          // إظهار رسالة خطأ عند الفشل
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        }
      },
      builder: (context, state) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          title: const Text('Flight Landing Details'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.65,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 36, bottom: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextField(
                    label: 'Disemb Count',
                    controller: disembCountController,
                    keyboardType: TextInputType.number,
                    icon: Icons.people_outline,
                    // decoration: getDefaultDecoration('Disemb Count'),
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    label: 'DisEmb Inft Count',
                    controller: disEmbInftCountController,
                    keyboardType: TextInputType.number,
                    icon: Icons.people_outlined,
                    // decoration: getDefaultDecoration('DisEmb Inft Count'),
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    label: 'Freight Load (Imp)/TN',
                    controller: freightLoadController,
                    keyboardType: TextInputType.number,
                    icon: Icons.airport_shuttle_outlined,
                    // decoration: getDefaultDecoration('Freight Load (Imp)/TN'),
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    label: 'Normal Mail (Imp)/KG',
                    controller: normalMailController,
                    keyboardType: TextInputType.number,
                    icon: Icons.email_outlined,
                    // decoration: getDefaultDecoration('Normal Mail (Imp)/KG'),
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    label: 'Rapid Mail (Imp)/KG',
                    controller: rapidMailController,
                    keyboardType: TextInputType.number,
                    icon: Icons.mail_outlined,
                    // decoration: getDefaultDecoration('Rapid Mail (Imp)/KG'),
                  ),
                ],
              ),
            ),
          ),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          actions: [
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                var requestBody = {
                  "towerDataId": widget.towerDataId, // تأكد من تمرير towerDataId بشكل صحيح
                  "disemb": int.tryParse(disembCountController.text) ?? 0,
                  "disEmbInft": int.tryParse(disEmbInftCountController.text) ?? 0,
                  "freightLoadingImp": double.tryParse(freightLoadController.text) ?? 0.0,
                  "normalMailLoadingImp": double.tryParse(normalMailController.text) ?? 0.0,
                  "rapidMailLoadingImp": double.tryParse(rapidMailController.text) ?? 0.0
                };
                
                // 2. قمنا بإضافة استدعاء دالة الحفظ هنا 👇
                context.read<LandingServiceRequestCubit>().saveLandingService(requestBody);
                // Navigator.pop(context);
                // يمكنك إضافة أي منطق إضافي بعد الحفظ إذا لزم الأمر
              },
              icon: const Icon(Icons.save_outlined),
              style: ButtonStyle(
                foregroundColor: MaterialStateProperty.all(Colors.white),
                backgroundColor: MaterialStateProperty.all(AppColors.primaryColor),
              ),
              label: const Text('Save'),
            ),
          ],
        );
      },
    ); // تم إضافة الفاصلة المنقوطة هنا بشكل صحيح
  }

  // InputDecoration getDefaultDecoration(String label) {
  // return InputDecoration(
  //   labelText: label,
  //   prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
  //   filled: true,
  //   fillColor: Colors.white,
  //   // المؤشر خارج الحقل
  //   enabledBorder: OutlineInputBorder(
  //     borderRadius: BorderRadius.circular(12),
  //     borderSide: const BorderSide(
  //       color: Colors.grey, // لون الإطار عندما لا يكون الحقل نشطاً
  //       width: 1.5,
  //     ),
  //   ),
  //   // المؤشر داخل الحقل
  //   focusedBorder: OutlineInputBorder(
  //     borderRadius: BorderRadius.circular(12),
  //     borderSide: const BorderSide(
  //       color: Colors.blue, // لون الإطار عندما يكون الحقل نشطاً
  //       width: 2.0,
  //     ),
  //   ),
  // );
// }
}

