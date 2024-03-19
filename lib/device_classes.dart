//parent class all devices will extend from
class Device {
  String idNum;
  String deviceName;

  Device({required this.idNum, required this.deviceName});
}

//child class of device
class Plug extends Device {
  bool isOn;

  Plug({
    required String idNum,
    required String deviceName,
    required this.isOn,
  }) : super(idNum: idNum, deviceName: deviceName);
}