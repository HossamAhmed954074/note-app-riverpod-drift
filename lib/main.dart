import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/note/domain/models/note_model.dart';
import 'features/note/presentation/providers/note_provieder.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final getAllNotes = ref.watch(noteProviederProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Note Model")),
      body: Center(
        child: StreamBuilder(
          stream: getAllNotes.notesStream,
          builder: (context, snapshot) {
            developer.log("${snapshot.data?.length ?? 0}");
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            return ListView.builder(
              itemCount: snapshot.data?.length ?? 0,
              itemBuilder: (context, index) {

                return Text(snapshot.data?[index].title ?? "");
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await ref
              .read(noteProviederProvider.notifier)
              .insertNote(
                NoteModel(
                  title: "title",
                  content: "content",
                  createdAt: DateTime.now(),
                  updatedAt: DateTime.now(),
                  isCompleted: false,
                  color: 9899898,
                ),
              );
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
