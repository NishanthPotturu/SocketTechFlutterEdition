//Plugs for testing before we had the database running, not used in final presentation but was nice to show work
//Essentially created two plug objects and used this for the dynamic allocation of plugs

import 'device_classes.dart';

final List<Plug> plugs = [
  Plug(idNum: '3', deviceName: 'Lamp', isOn: true, timerOn: false),
  Plug(idNum: '5', deviceName: 'TV', isOn: false, timerOn: false),
];

void addNewPlug(String idNum, String deviceName, bool isOn, bool timerOn) {
  plugs.add(Plug(idNum: idNum, deviceName: deviceName, isOn: isOn, timerOn: timerOn));
}