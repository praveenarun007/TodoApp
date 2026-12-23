import 'package:material_ui/material_ui.dart'; 

void main() {
  runApp(MaterialApp(home: MainApp()));
}
class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}
class _MainAppState extends State<MainApp> {
  TextEditingController textController = TextEditingController();
  List<String> taskList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List App", style: TextStyle(color: Colors.white54)),
        backgroundColor: const Color.fromARGB(255, 39, 81, 1),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(10),
                  child: TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("Enter a task"),
                    ),
                  ),
                ),
              ),
              MaterialButton(
                color: Colors.white,
                height: 50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                onPressed: () {
                  setState(() {
                    taskList.add(textController.text);
                    textController.clear();
                  });
                },
                child: Text("Add"),
              ),
            ],
          ),
          Flexible(
            child: ListView.builder(
              itemCount: taskList.length,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(10),
                        child: Text(taskList[index]),
                      ),
                    ),
                    MaterialButton(
                      child: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          taskList.removeAt(index);
                        });
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}