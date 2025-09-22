import 'package:flutter/material.dart';

class Myalerts extends StatefulWidget {
  const Myalerts({super.key});

  @override
  State<Myalerts> createState() => _MyalertsState();
}

class _MyalertsState extends State<Myalerts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              showsimple(context);
            },
            child: Text("Simple Alert"),
          ),
          ElevatedButton(
            onPressed: () {
              showtextfieldalert(context);
            },
            child: Text("Textfield Alert"),
          ),
          ElevatedButton(onPressed: () async {

            ConfirmAction? result=await confirmalert(context);
            print("result::${result!.name}");

          }, child: Text("ConfirmAlert"))
        ],
      ),
    );
  }
}
enum ConfirmAction{Reject,Accept}
Future<ConfirmAction?> confirmalert(BuildContext context) {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => AlertDialog(
      content: Text("Sure Want to Exit??"),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(ConfirmAction.Accept);
          },
          child: Text("Accept"),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(ConfirmAction.Reject);
          },
          child: Text("Reject"),
        ),

      ],
    ),
  );
}



void showsimple(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => AlertDialog(
      title: Text("Exit!!!!!"),
      content: Text("Sure Want to Exit??"),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Yes"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("No"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),
      ],
    ),
  );
}

void showtextfieldalert(BuildContext context) {
  TextEditingController namectlr = TextEditingController();
  TextEditingController pswdctlr = TextEditingController();
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) => AlertDialog(
      title: Text("Login to continue..."),
      content: Container(
        height: 300,
        child: Column(
          children: [
            TextField(controller: namectlr),
            TextField(controller: pswdctlr),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
      // actions: [
      //   TextButton(onPressed: (){
      //     Navigator.pop(context);
      //   }, child: Text("Login")),
      // ],
    ),
  );
}
