//parent class all devices will extend from
class Device {
  String idNum;
  String deviceName;

  Device({required this.idNum, required this.deviceName});
}

//child class of device
class Plug extends Device {
  bool isOn;
  bool timerOn;
  int? timeStart;
  int? timeEnd;

  Plug({
    required String idNum,
    required String deviceName,
    required this.isOn,
    required this.timerOn,
  }) : super(idNum: idNum, deviceName: deviceName);
}