import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:supabase_test_note_app/shared/coustom_buuton.dart';
import 'package:supabase_test_note_app/shared/coustom_text.dart';

class CoustomAddNote extends StatelessWidget {
  const CoustomAddNote({
    super.key,
    required this.titleController,
    required this.contentController,

    required this.buttonTitle,
    required this.onAddNote,
    required this.onAddImage, required this.sizedBox,
  });
  final TextEditingController titleController;
  final TextEditingController contentController;
  final void Function() onAddNote;
  final void Function() onAddImage;
  final SizedBox sizedBox;

  final String buttonTitle;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        width: double.infinity,
        height: 800,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Colors.grey.shade400,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            children: [
              Gap(20),
              CoustomText(
                text: 'Add New Note',
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.w700,
              ),
              Gap(20),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              Gap(20),
              TextField(
                controller: contentController,
                strutStyle: StrutStyle(height: 20),
                decoration: InputDecoration(
                  hintText: 'Content',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              Gap(10),
              sizedBox,
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CoustomBuuton(text: 'Add Image', onTap: onAddImage),
                  CoustomBuuton(text: 'Add Note', onTap: onAddNote),
                ],
              ),
              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
