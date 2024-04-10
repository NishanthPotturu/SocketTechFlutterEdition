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