import 'condition_model.dart';

class DayModel {
  final double maxtempC;
  final double mintempC;
  final int uv;
  final ConditionModel condition;

  DayModel({
    required this.maxtempC,
    required this.mintempC,
    required this.uv,
    required this.condition,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) => DayModel(
        maxtempC: (json["maxtemp_c"] as num).toDouble(),
        mintempC: (json["mintemp_c"] as num).toDouble(),
        uv: (json["uv"] as num).toInt(),
        condition: ConditionModel.fromJson(json["condition"]),
      );

  Map<String, dynamic> toJson() => {
        "maxtemp_c": maxtempC,
        "mintemp_c": mintempC,
        "condition": condition.toJson(),
        "uv": uv,
      };
}
