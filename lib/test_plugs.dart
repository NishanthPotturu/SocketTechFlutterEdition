import 'device_classes.dart';

final List<Plug> plugs = [
  Plug(idNum: '3', deviceName: 'Lamp', isOn: true),
  Plug(idNum: '5', deviceName: 'TV', isOn: false),
];

void addNewPlug() {
  plugs.add(Plug(idNum: '0', deviceName: 'Test', isOn: false));
}