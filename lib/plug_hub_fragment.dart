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
              color: plug.isOn ? Colors.blueAccent : Colors.red,
              isOn: plug.isOn,
              onToggle: () {
                setState(() {
                  // toggle state
                  plug.isOn = !plug.isOn;
                });
              },
              onSettingsPressed: () {
                // send to plug setting page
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
              color: plug.isOn ? Colors.blueAccent : Colors.red,
              isOn: plug.isOn,
              onToggle: () {
                setState(() {
                  // toggle status
                  plug.isOn = !plug.isOn;
                });
              },
              onSettingsPressed: () {
                // send to plug setting page
              },
            ),
          ),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Plug Hub'),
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
          //Add new from fab - send to add page
          addNewPlug();
          // Will update this to grab info from add page
          setState(() {
            plugs = getPlugs();
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}