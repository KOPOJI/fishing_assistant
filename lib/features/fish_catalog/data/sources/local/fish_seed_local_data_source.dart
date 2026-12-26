import 'dart:convert' show jsonDecode;

import 'package:flutter/services.dart' show rootBundle;

import '../../dto/species_seed_dto.dart';

abstract interface class FishSeedLocalDataSource {
  Future<List<SpeciesSeedDto>> loadSpecies();
}

final class FishSeedAssetDataSource implements FishSeedLocalDataSource {
  const FishSeedAssetDataSource({this.assetPath = 'assets/seeds/seeds.json'});

  final String assetPath;

  @override
  Future<List<SpeciesSeedDto>> loadSpecies() async {
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final profiles = (decoded['profiles'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    return [for (final p in profiles) SpeciesSeedDto.fromJson(p)];
  }
}
