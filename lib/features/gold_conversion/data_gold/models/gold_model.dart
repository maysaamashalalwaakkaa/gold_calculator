// To parse this JSON data, do
//
//     final goldModel = goldModelFromJson(jsonString);

import 'dart:convert';

GoldModel goldModelFromJson(String str) => GoldModel.fromJson(json.decode(str));

String goldModelToJson(GoldModel data) => json.encode(data.toJson());

class GoldModel {
  final bool ok;
  final List<Datum> data;
  final Ounce ounce;
  final String disclaimer;
  final String poweredBy;
  final DateTime timestampUtc;

  GoldModel({
    required this.ok,
    required this.data,
    required this.ounce,
    required this.disclaimer,
    required this.poweredBy,
    required this.timestampUtc,
  });

  GoldModel copyWith({
    bool? ok,
    List<Datum>? data,
    Ounce? ounce,
    String? disclaimer,
    String? poweredBy,
    DateTime? timestampUtc,
  }) =>
      GoldModel(
        ok: ok ?? this.ok,
        data: data ?? this.data,
        ounce: ounce ?? this.ounce,
        disclaimer: disclaimer ?? this.disclaimer,
        poweredBy: poweredBy ?? this.poweredBy,
        timestampUtc: timestampUtc ?? this.timestampUtc,
      );

  factory GoldModel.fromJson(Map<String, dynamic> json) => GoldModel(
    ok: json["ok"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    ounce: Ounce.fromJson(json["ounce"]),
    disclaimer: json["disclaimer"],
    poweredBy: json["poweredBy"],
    timestampUtc: DateTime.parse(json["timestampUtc"]),
  );

  Map<String, dynamic> toJson() => {
    "ok": ok,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "ounce": ounce.toJson(),
    "disclaimer": disclaimer,
    "poweredBy": poweredBy,
    "timestampUtc": timestampUtc.toIso8601String(),
  };
}

class Datum {
  final String type;
  final double priceUsd;
  final String unit;
  final double change24H;
  final DateTime timestamp;

  Datum({
    required this.type,
    required this.priceUsd,
    required this.unit,
    required this.change24H,
    required this.timestamp,
  });

  Datum copyWith({
    String? type,
    double? priceUsd,
    String? unit,
    double? change24H,
    DateTime? timestamp,
  }) =>
      Datum(
        type: type ?? this.type,
        priceUsd: priceUsd ?? this.priceUsd,
        unit: unit ?? this.unit,
        change24H: change24H ?? this.change24H,
        timestamp: timestamp ?? this.timestamp,
      );

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    type: json["type"],
    priceUsd: (json["priceUSD"] as num).toDouble(),    unit: json["unit"],
    change24H: json["change24h"]?.toDouble(),
    timestamp: DateTime.parse(json["timestamp"]),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "priceUSD": priceUsd,
    "unit": unit,
    "change24h": change24H,
    "timestamp": timestamp.toIso8601String(),
  };
}

class Ounce {
  final double priceUsd;
  final double change24H;
  final DateTime timestamp;

  Ounce({
    required this.priceUsd,
    required this.change24H,
    required this.timestamp,
  });

  Ounce copyWith({
    double? priceUsd,
    double? change24H,
    DateTime? timestamp,
  }) =>
      Ounce(
        priceUsd: priceUsd ?? this.priceUsd,
        change24H: change24H ?? this.change24H,
        timestamp: timestamp ?? this.timestamp,
      );

  factory Ounce.fromJson(Map<String, dynamic> json) => Ounce(
    priceUsd: json["priceUSD"]?.toDouble(),
    change24H: json["change24h"]?.toDouble(),
    timestamp: DateTime.parse(json["timestamp"]),
  );

  Map<String, dynamic> toJson() => {
    "priceUSD": priceUsd,
    "change24h": change24H,
    "timestamp": timestamp.toIso8601String(),
  };
}
