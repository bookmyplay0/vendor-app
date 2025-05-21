import 'package:futsal_arena_vendor/models/field_model.dart';

class OngoingMatchModel {
  final FieldModel field;
  final String challengerTeam;
  final String challengingTeam;
  final DateTime startTime;
  final DateTime endTime;

  OngoingMatchModel(
      {required this.field,
      required this.challengerTeam,
      required this.challengingTeam,
      required this.startTime,
      required this.endTime});
}
