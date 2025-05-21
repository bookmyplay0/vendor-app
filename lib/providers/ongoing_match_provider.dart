import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/ongoing_match_model.dart';
import 'package:futsal_arena_vendor/providers/field_provider.dart';

class OngoingMatchProvider extends ChangeNotifier {
  List<OngoingMatchModel> ongoingMatches = [
    OngoingMatchModel(
        field: FieldProvider().fields[0],
        challengerTeam: 'Stringy Strikers',
        challengingTeam: 'Serial Killers',
        startTime: DateTime(2023, 6, 21, 17, 0, 0),
        endTime: DateTime(2023, 6, 21, 10, 0, 0)),
    OngoingMatchModel(
        field: FieldProvider().fields[1],
        challengerTeam: 'Frenzy Shooters',
        challengingTeam: 'Straight Gangsters',
        startTime: DateTime(2023, 6, 21, 13, 0, 0),
        endTime: DateTime(2023, 6, 21, 16, 0, 0))
  ];
}
