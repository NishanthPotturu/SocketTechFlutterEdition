//This file handles the device classes, we have a parent class called device since we are going to add many types of devices, and then we have a child class
//called plug as we are mainly working with plugs right now, this plug class corresponds to the plug container and will interact with the plug container to populate
//the information in the plug container

//The way you json the items is you add @JsonSerializable and then run a command in terminal and it will generate device_classes.g.dart

import 'package:json_annotation/json_annotation.dart';
part 'device_classes.g.dart';

//parent class all devices will extend from
@JsonSerializable()
class Device {
  String idNum;
  String deviceName;

  Device({required this.idNum, required this.deviceName});

  Map<String, dynamic> toJson() => _$DeviceToJson(this);
}

@JsonSerializable()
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

  // Add `fromJson` factory and `toJson` method
  factory Plug.fromJson(Map<String, dynamic> json) => _$PlugFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$PlugToJson(this);
}