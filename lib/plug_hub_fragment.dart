import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'plug_container.dart';
import 'populate_plugs.dart';
import 'device_classes.dart';
import 'test_plugs.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class PlugHubFragment extends StatefulWidget {
  const PlugHubFragment({Key? key}) : super(key: key);

  @override
  _PlugHubFragmentState createState() => _PlugHubFragmentState();
}

class _PlugHubFragmentState extends State<PlugHubFragment> {
  final _channel = WebSocketChannel.connect(
    Uri.parse('ws://10.0.2.2:8080'),
  );
  List<Plug> plugs = [];


  void _sendMessage(Plug plug) {
    _channel.sink.add(jsonEncode(plug.toJson()));
  }

  void setTimer() async{
    Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      _channel.sink.add("__ping__");
    });
  }

  @override
  void initState(){
    //get list of plugs
    super.initState();
    //await _channel.ready;
    setTimer();
    //populate plugs from database
    // bool doneFlag = false;
    // while (doneFlag == false) {
    //   _channel.stream.listen((data) {
    //     if (data == "Done"){
    //       doneFlag = true;
    //     } else {
    //       plugs.add((Plug.fromJson(data)));
    //     }
    //   });
    //
    // }

    _channel.stream.listen((data) {
      if ((data as String) == "CLEAR"){
        print("Here!");
        setState((){
          plugs = [];
        });
      }
      else if (data != "__pong__") {
        Map<String, dynamic> data1 = jsonDecode(data);
        setState((){
          plugs.add((Plug.fromJson(data1)));
          print(plugs);
        });
      }

    });
    //remove this once db up
    //plugs = getPlugs();
  }

  @override
  Widget build(BuildContext context) {
    List<Plug> leftPlugs = [];
    List<Plug> rightPlugs = [];

    // Split plugs into left and right lists based on index
    for (int i = 0; i < plugs.length; i++) {
      if (i.isEven) {
        leftPlugs.add(plugs[i]);
      } else {
        rightPlugs.add(plugs[i]);
      }
    }

    List<Widget> leftWidgets = [];
    List<Widget> rightWidgets = [];

    // Add plugs to left column
    for (var plug in leftPlugs) {
      if (plug.idNum.isNotEmpty) {
        leftWidgets.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: PlugContainer(
              label: plug.deviceName,
              color: plug.isOn ? Colors.blueAccent : Colors.grey,
              isOn: plug.isOn,
              onToggle: () {
                setState(() {
                  // toggle state
                  plug.isOn = !plug.isOn;
                });
                _sendMessage(plug);
              },
              onSettingsPressed: () {
                //Setting pressed
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    TextEditingController nameController = TextEditingController(text: plug.deviceName);
                    return AlertDialog(
                      title: const Text('Edit Plug Name'),
                      content: TextField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: 'Plug Name'),
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            // Update plug name
                            setState(() {
                              plug.deviceName = nameController.text;
                            });
                            Navigator.of(context).pop(); // Close the dialog
                          },
                          child: const Text('Submit'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        );
      }
    }

    // Add plugs to right column
    for (var plug in rightPlugs) {
      if (plug.idNum.isNotEmpty) {
        rightWidgets.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: PlugContainer(
              label: plug.deviceName,
              color: plug.isOn ? Colors.blueAccent : Colors.grey,
              isOn: plug.isOn,
              onToggle: () {
                setState(() {
                  // toggle status
                  plug.isOn = !plug.isOn;
                });
              },
              onSettingsPressed: () {
                //Setting Pressed
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    TextEditingController nameController = TextEditingController(text: plug.deviceName);
                    return AlertDialog(
                      title: const Text('Edit Plug Name'),
                      content: TextField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: 'Plug Name'),
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            // Update plug name
                            setState(() {
                              plug.deviceName = nameController.text;
                            });
                            Navigator.of(context).pop(); // Close the dialog
                          },
                          child: const Text('Submit'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plug Hub'),
      ),
      body: SingleChildScrollView(
        child: Row(
          children: [
            Expanded(
              child: Column(
                children: leftWidgets,
              ),
            ),
            Expanded(
              child: Column(
                children: rightWidgets,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // prompt dialog box to bring up add plug feature
          showDialog(
            context: context,
            builder: (BuildContext context) {
              TextEditingController nameController = TextEditingController();
              TextEditingController idController = TextEditingController();
              return AlertDialog(
                title: const Text('Add New Plug'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Plug Name'),
                    ),
                    TextField(
                      controller: idController,
                      decoration: const InputDecoration(labelText: 'Plug ID'),
                    ),
                  ],
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      // add another object
                      // addNewPlug(
                      //     idController.text,
                      //     nameController.text,
                      //     false,
                      //     false,
                      // );
                      // refresh what plugs you show
                      Plug temp = Plug(idNum: idController.text, deviceName: nameController.text, isOn: false, timerOn: false);
                      setState(() {
                        //plugs = getPlugs();
                        _sendMessage(temp);
                        _channel.sink.add("REFRESH");
                        //_channel.sink.add("NEW");
                      });
                      Navigator.of(context).pop();
                    },
                    child: const Text('Submit'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
