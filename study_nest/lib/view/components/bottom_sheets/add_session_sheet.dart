import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../model/study_session_model.dart';
import '../../../utils/app_colors.dart';
import '../custom_buttons.dart';
import '../custom_text_field.dart';

// "New study session" bottom sheet.
// Save dabane par naya StudySessionModel Navigator.pop(context, newSession) se wapas bhejti hai.
class AddSessionSheet extends StatefulWidget {
  const AddSessionSheet({super.key});

  @override
  State<AddSessionSheet> createState() => _AddSessionSheetState();
}

class _AddSessionSheetState extends State<AddSessionSheet> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay(hour: 17, minute: 0);
  bool showTitleError = false;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    // User cancel kar de to pickedDate null hota hai
    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  Future<void> selectTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  void onAddSessionTapped() {
    // Title khali ho to error dikhao aur ruk jao
    if (titleController.text.trim().isEmpty) {
      setState(() {
        showTitleError = true;
      });
      return;
    }

    // Date aur Time alag alag hain, unhein ek DateTime mein jodo
    final DateTime finalDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    final StudySessionModel newSession = StudySessionModel(
      sessionID: Random().nextInt(1000000),
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      sessionDateTime: finalDateTime,
    );

    // Sheet band karo aur naya session wapas bhejo
    Navigator.pop(context, newSession);
  }

  // Date / Time wala outlined chip
  Widget pickerChip({
    required IconData icon,
    required String label,
    required void Function() onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.indigoColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 6,
            children: [
              Icon(icon, size: 14, color: AppColors.indigoColor),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.indigoColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat("EEE, d MMM").format(selectedDate);
    String formattedTime = selectedTime.format(context);

    // viewInsets.bottom = keyboard ki height, taake form keyboard ke peeche na chhupe
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
        decoration: BoxDecoration(
          color: AppColors.pureWhiteColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              // Drag handle
              Center(
                child: Container(
                  height: 4,
                  width: 36,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Heading + close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "New study session",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.blackColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.purpleColor.withValues(alpha: 0.12),
                      ),
                      child: Icon(Icons.close, size: 14, color: AppColors.purpleColor),
                    ),
                  ),
                ],
              ),

              CustomTextField(
                hintText: "Title",
                textFieldController: titleController,
                fillColor: AppColors.backgroundColor,
                showBorder: false,
                borderRadius: 16,
                errorText: showTitleError ? "Title is required" : null,
              ),

              CustomTextField(
                hintText: "Description",
                textFieldController: descriptionController,
                fillColor: AppColors.backgroundColor,
                showBorder: false,
                borderRadius: 16,
                maxLines: 3,
              ),

              // Date chip + Time chip
              Row(
                spacing: 10,
                children: [
                  pickerChip(
                    icon: Icons.calendar_today_outlined,
                    label: formattedDate,
                    onTap: selectDate,
                  ),
                  pickerChip(
                    icon: Icons.schedule,
                    label: formattedTime,
                    onTap: selectTime,
                  ),
                ],
              ),

              SizedBox(height: 4),

              CustomButtons(
                buttonColor: AppColors.indigoColor,
                buttonTextColor: AppColors.pureWhiteColor,
                buttonText: "Add session",
                onButtonTap: onAddSessionTapped,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
