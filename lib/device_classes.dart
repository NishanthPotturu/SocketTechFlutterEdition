class Device {
  String idNum;
  String deviceName;

  Device({required this.idNum, required this.deviceName});
}

class Plug extends Device {
  bool isOn;

  Plug({
    required String idNum,
    required String deviceName,
    required this.isOn,
  }) : super(idNum: idNum, deviceName: deviceName);
}