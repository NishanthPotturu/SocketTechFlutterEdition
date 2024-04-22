//This code is generated, used to json the plugs to send and receive
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_classes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Device _$DeviceFromJson(Map<String, dynamic> json) => Device(
      idNum: json['idNum'] as String,
      deviceName: json['deviceName'] as String,
    );

Map<String, dynamic> _$DeviceToJson(Device instance) => <String, dynamic>{
      'idNum': instance.idNum,
      'deviceName': instance.deviceName,
    };

Plug _$PlugFromJson(Map<String, dynamic> json) => Plug(
      idNum: json['idNum'] as String,
      deviceName: json['deviceName'] as String,
      isOn: json['isOn'] as bool,
      timerOn: json['timerOn'] as bool,
    )
      ..timeStart = json['timeStart'] as int?
      ..timeEnd = json['timeEnd'] as int?;

Map<String, dynamic> _$PlugToJson(Plug instance) => <String, dynamic>{
      'idNum': instance.idNum,
      'deviceName': instance.deviceName,
      'isOn': instance.isOn,
      'timerOn': instance.timerOn,
      'timeStart': instance.timeStart,
      'timeEnd': instance.timeEnd,
    };
