import 'package:flutter/material.dart';
import 'plug_container.dart';

class PlugHubFragment extends StatefulWidget {
  const PlugHubFragment({Key? key}) : super(key: key);

  @override
  _PlugHubFragmentState createState() => _PlugHubFragmentState();
}

class _PlugHubFragmentState extends State<PlugHubFragment> {
  List<Widget> containers = [];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plug Hub'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: MediaQuery.of(context).size.height,
                    child: Column(
                      children: containers.where((container) => containers.indexOf(container) % 2 == 0).toList(),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: MediaQuery.of(context).size.height,
                    child: Column(
                      children: containers.where((container) => containers.indexOf(container) % 2 != 0).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            if (index % 2 == 0) {
              containers.add(
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: PlugContainer(label: 'Container ${containers.length + 1}', color: Colors.blue),
                  )
              );
            } else {
              containers.add(
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: PlugContainer(label: 'Container ${containers.length + 1}', color: Colors.green),
                  ),
              );
            }
            index++;
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}