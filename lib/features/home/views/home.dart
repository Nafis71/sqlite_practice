import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqlite_practice/features/home/state_holders/home_state.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    Get.find<HomeState>().readAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Notes"),
      ),
      body: GetBuilder<HomeState>(builder: (homeState) {
        if (homeState.noteList.isEmpty) {
          return const Center(
            child: Text("No Notes found"),
          );
        }
        return ListView.separated(
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey.shade100,
                child: Text("${index + 1}"),
              ),
              title: Text(homeState.noteList[index].title.toString()),
              subtitle: Text(homeState.noteList[index].description.toString()),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              height: 10,
            );
          },
          itemCount: homeState.noteList.length,
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addTask(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> addTask() async {
    bool status = await Get.find<HomeState>().addTask(
      title: "Personal Task",
      description: "Do what you love",
    );
    if (status && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Task Created"),
        ),
      );
    }
  }
}
