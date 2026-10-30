import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_test_note_app/services/note_services.dart';
import 'package:supabase_test_note_app/shared/coustom_add_note.dart';
import 'package:supabase_test_note_app/shared/coustom_buuton.dart';
import 'package:supabase_test_note_app/shared/coustom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  bool isLoading = false;
  final NoteServices noteServices = NoteServices();
  XFile? selectedImage;
  List<Map<String, dynamic>> notes = [];
  // PickImage
  Future<void> uploadImage() async {
    final pickImage = await ImagePicker().pickImage(source: ImageSource.camera);
    setState(() {
      selectedImage = pickImage;
    });
  }

  // Add Note
  Future<void> addNote() async {
    if (!formKey.currentState!.validate()) return;

    try {
      setState(() {
        isLoading = true;
      });

      await noteServices.createNote(
        title: titleController.text.trim(),
        content: contentController.text.trim(),
      );
      await readNote();

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Read Note

  Future<void> readNote() async {
    try {
      final data = await noteServices.readNote();
      setState(() {
        notes = data;
      });
    } catch (e) {
      if (!mounted) return;
      print(e);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
    }
  }

  // Update Note

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    try {
      await noteServices.updateNote(title: title, content: content, id: id);

      await readNote();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
    }
  }

  // Delete

  Future<void> deleteNote({required String id}) async {
    try {
      final data = await noteServices.delete(id: id);
      await readNote();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
    }
  }

  @override
  void initState() {
    readNote();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(70),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  CoustomText(
                    text: 'Notes',
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                  IconButton(
                    onPressed: () => showDialog(
                      context: context,
                      builder: (context) => CoustomAddNote(
                        titleController: titleController,
                        contentController: contentController,
                        buttonTitle: 'Add Note',
                        onAddNote: addNote,
                        sizedBox: SizedBox(
                          height: 170,
                          child: selectedImage != null
                              ? Image.file(File(selectedImage!.path))
                              : Placeholder(),
                        ),
                        onAddImage: uploadImage,
                      ),
                    ),
                    icon: Icon(
                      CupertinoIcons.add,
                      size: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              Gap(20),
              Expanded(
                child: ListView.builder(
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    return ListTile(
                      title: Text(note['title']),
                      subtitle: Text(note['content']),
                      leading: IconButton(
                        onPressed: () {
                          final editTitleController = TextEditingController(
                            text: note['title'],
                          );

                          final editContentController = TextEditingController(
                            text: note['content'],
                          );
                          showDialog(
                            context: context,
                            builder: (context) => CoustomAddNote(
                              sizedBox: SizedBox(),
                              titleController: editTitleController,
                              contentController: editContentController,
                              buttonTitle: 'Update',
                              onAddImage: () {},
                              onAddNote: () async {
                                await updateNote(
                                  id: note['id'].toString(),
                                  title: editTitleController.text,
                                  content: editContentController.text,
                                );

                                if (context.mounted) {
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          );
                        },
                        icon: Icon(CupertinoIcons.pen),
                      ),
                      trailing: IconButton(
                        onPressed: () => setState(() {
                          deleteNote(id: note['id']);
                        }),
                        icon: Icon(CupertinoIcons.delete),
                      ),
                    );
                  },
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [CoustomBuuton(text: 'Action', onTap: readNote)],
              ),
              Gap(25),
            ],
          ),
        ),
      ),
    );
  }
}
