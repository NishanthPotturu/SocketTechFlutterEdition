import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'plug_container.dart';
import 'device_classes.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

//These were used for testing, I'm leaving them in for your viewing purpose
import 'populate_plugs.dart';
import 'test_plugs.dart';

//Time Selector is a stateful widget from the intl import, used for time start and time end
//in the settings feature for the plug class, can set the time plugs will turn on or off
//used flutter tutorials for this
class TimeSelector extends StatefulWidget {
  final DateTime? initialTime;
  final void Function(DateTime)? onTimeChanged;

  const TimeSelector({
    Key? key,
    this.initialTime,
    this.onTimeChanged,
  }) : super(key: key);

  @override
  _TimeSelectorState createState() => _TimeSelectorState();
}

class _TimeSelectorState extends State<TimeSelector> {
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialTime != null
        ? TimeOfDay.fromDateTime(widget.initialTime!)
        : TimeOfDay.now();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: () async {
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: _selectedTime,
            );
            if (picked != null) {
              setState(() {
                _selectedTime = picked;
                final DateTime dateTime = DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                  _selectedTime.hour,
                  _selectedTime.minute,
                );
                widget.onTimeChanged?.call(dateTime);
              });
            }
          },
          child: Text(
            _selectedTime.format(context),
          ),
        ),
      ],
    );
  }
}
//Time related additions end here and the actual plughub starts below this


class PlugHubFragment extends StatefulWidget {
  const PlugHubFragment({Key? key}) : super(key: key);

  @override
  _PlugHubFragmentState createState() => _PlugHubFragmentState();
}

class _PlugHubFragmentState extends State<PlugHubFragment> {
  //Sets up the websocket connection, Uri parse will eventually be set to user.PiID,
  //hardcoded for now
  final _channel = WebSocketChannel.connect(
    Uri.parse('ws://192.168.5.1:8081/ws'),
  );
  List<Plug> plugs = [];

  //method for sending serialized plug data to the backend server
  void _sendMessage(Plug plug) {
    _channel.sink.add(jsonEncode(plug.toJson()));
  }

  //For websockets, if they do not receive a ping for an extended period of time
  //they will shut off, this will send a ping message every 2 seconds, does not do anything
  //but will keep the websocket open
  void setTimer() async{
    Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      _channel.sink.add("__ping__");
    });
  }

  @override
  void initState(){
    //Initialized the required content, the commented out code is used for testing,
    //Various strings are sent to the database
    //clear is so the plughub page gets refreshed when a new plug is added
    //if the message received is a plug and not pong then add the plug
    super.initState();
    setTimer();
    _channel.stream.listen((data) {
      if ((data as String) == "CLEAR"){
        setState((){
          plugs = [];
        });
      }
      else if (data != "__pong__") {
        Map<String, dynamic> data1 = jsonDecode(data);
        setState((){
          plugs.add((Plug.fromJson(data1)));
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    //Splits the plugs based off index for left or right
    List<Plug> leftPlugs = [];
    List<Plug> rightPlugs = [];
    for (int i = 0; i < plugs.length; i++) {
      if (i.isEven) {
        leftPlugs.add(plugs[i]);
      } else {
        rightPlugs.add(plugs[i]);
      }
    }

    //This is used for UI additions
    List<Widget> leftWidgets = [];
    List<Widget> rightWidgets = [];

    //This block of code handles the left plugs, essentially the same code will be below it
    //to handle the right plugs
    for (var plug in leftPlugs) {
      if (plug.idNum.isNotEmpty) {
        leftWidgets.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: PlugContainer(
              label: plug.deviceName,
              color: plug.timerOn ? Colors.pink : (plug.isOn ? Colors.blueAccent : Colors.grey),
              isOn: plug.isOn,
              //Handles the switch toggle on the plug object in the plughub
              onToggle: () {
                if (!plug.timerOn) {
                  setState(() {
                    // Toggle state
                    plug.isOn = !plug.isOn;
                  });
                  _sendMessage(plug);
                }
              },
              onSettingsPressed: () {
                // Handles settings pressed
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    TextEditingController nameController = TextEditingController(text: plug.deviceName);
                    bool isChecked = plug.timerOn;

                    //Alert dialog for the settings box
                    return AlertDialog(
                      title: const Text('Edit Plug Settings'),
                      //must be in a stateful builder to update the checkbox
                      content: StatefulBuilder(
                        builder: (context, setState) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: nameController,
                                decoration: const InputDecoration(labelText: 'Plug Name'),
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    value: isChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isChecked = value!;
                                      });
                                    },
                                  ),
                                  const Text('Turn Timer On?'),
                                ],
                              ),
                              if (isChecked)
                                Row(
                                  children: [
                                    Expanded(
                                      //time selectors to create start and end time selectors
                                      child: TimeSelector(
                                        initialTime: plug.timeStart != null ? DateTime.fromMillisecondsSinceEpoch(plug.timeStart!)
                                        : null,
                                      onTimeChanged: (time) {
                                        setState(() {
                                          plug.timeStart = time.millisecondsSinceEpoch;
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TimeSelector(
                                        initialTime: plug.timeEnd != null ? DateTime.fromMillisecondsSinceEpoch(plug.timeEnd!)
                                            : null,
                                      onTimeChanged: (time) {
                                        setState(() {
                                          plug.timeEnd = time.millisecondsSinceEpoch;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          );
                        },
                      ),
                      actions: [
                        ElevatedButton(
                            onPressed: () {
                              // Update plug settings
                              setState(() {
                                plug.deviceName = nameController.text;
                                plug.timerOn = isChecked;
                              });
                              _sendMessage(plug);
                              Navigator.of(context).pop(); // Close the dialog
                            },
                            child: const Text('Submit')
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
              color: plug.timerOn ? Colors.pink : (plug.isOn ? Colors.blueAccent : Colors.grey),
              isOn: plug.isOn,
              onToggle: () {
                setState(() {
                  // toggle plug status
                  plug.isOn = !plug.isOn;
                });
              },
              onSettingsPressed: () {
                //Handles settings pressed
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    TextEditingController nameController = TextEditingController(text: plug.deviceName);
                    bool isChecked = plug.timerOn;

                    return AlertDialog(
                      title: const Text('Edit Plug Settings'),
                      content: StatefulBuilder(
                        builder: (context, setState) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: nameController,
                                decoration: const InputDecoration(labelText: 'Plug Name'),
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    value: isChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        isChecked = value!;
                                      });
                                    },
                                  ),
                                  const Text('Turn Timer On?'),
                                ],
                              ),
                              if (isChecked)
                                Row(
                                  children: [
                                    Expanded(
                                      child: TimeSelector(
                                        initialTime: plug.timeStart != null
                                            ? DateTime.fromMillisecondsSinceEpoch(plug.timeStart!)
                                            : null,
                                        onTimeChanged: (time) {
                                          setState(() {
                                            plug.timeStart = time.millisecondsSinceEpoch;
                                            _sendMessage(plug);
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TimeSelector(
                                        initialTime: plug.timeEnd != null
                                            ? DateTime.fromMillisecondsSinceEpoch(plug.timeEnd!)
                                            : null,
                                        onTimeChanged: (time) {
                                          setState(() {
                                            plug.timeEnd = time.millisecondsSinceEpoch;
                                            _sendMessage(plug);
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          );
                        },
                      ),
                      actions: [
                        ElevatedButton(
                            onPressed: () {
                              // Update plug settings
                              setState(() {
                                plug.deviceName = nameController.text;
                                plug.timerOn = isChecked;
                              });
                              _sendMessage(plug);
                              Navigator.of(context).pop(); // Close the dialog
                            },
                            child: const Text('Submit')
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

      //Floating action button to add new plugs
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
                      //This is for testing purposes, this is how I added the plugs before
                      //I had the database running (the commented code)

                      // addNewPlug(
                      //     idController.text,
                      //     nameController.text,
                      //     false,
                      //     false,
                      // );
                      // refresh what plugs you show

                      //send a plug to the database to be added
                      Plug temp = Plug(idNum: idController.text, deviceName: nameController.text, isOn: false, timerOn: false);
                      setState(() {
                        //plugs = getPlugs();
                        _sendMessage(temp);
                        _channel.sink.add("REFRESH");
                        //send the text refresh to the database so the database knows to refresh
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
