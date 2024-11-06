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
            return Container(
              width: size.width * 0.9,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey.shade100
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              height: 10,
            );
          },
          itemCount: 3,
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
