import 'dart:convert' show jsonDecode;

import 'package:flutter/services.dart' show rootBundle;

import '../../dto/species_seed_dto.dart';

abstract interface class FishSeedLocalDataSource {
  Future<SeedBundleDto> loadSeedBundle();
}

final class FishSeedLocalDataSourceImpl implements FishSeedLocalDataSource {
  const FishSeedLocalDataSourceImpl({
    this.assetPath = 'assets/seeds/seeds.json',
  });

  final String assetPath;

  @override
  Future<SeedBundleDto> loadSeedBundle() async {
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;

    return SeedBundleDto.fromJson(decoded);
  }
}
