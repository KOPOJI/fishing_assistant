import '../entities/manifest.dart';

import 'package:fishing_assistant/core/error/failures.dart';

abstract interface class ManifestRepository {
  Future<Result<Manifest>> load({String path = 'assets/models/manifest.json'});
}
