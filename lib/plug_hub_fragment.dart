import 'package:flutter/material.dart';
import 'plug_container.dart';
import 'populate_plugs.dart';
import 'device_classes.dart';
import 'test_plugs.dart';

class PlugHubFragment extends StatefulWidget {
  const PlugHubFragment({Key? key}) : super(key: key);

  @override
  _PlugHubFragmentState createState() => _PlugHubFragmentState();
}

class _PlugHubFragmentState extends State<PlugHubFragment> {
  List<Plug> plugs = [];

  @override
  void initState() {
    //get list of plugs
    super.initState();
    plugs = getPlugs();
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
                      addNewPlug(
                          idController.text,
                          nameController.text,
                          false,
                          false,
                      );
                      // refresh what plugs you show
                      setState(() {
                        plugs = getPlugs();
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