import 'models.dart';
import 'gen/atg.dart';
import 'gen/federal.dart';
import 'gen/ham_177_pellets.dart';
import 'gen/ham_177_slugs.dart';
import 'gen/ham_22_pellets.dart';
import 'gen/ham_22_slugs.dart';
import 'gen/ham_25_pellets.dart';
import 'gen/ham_30_pellets.dart';

export 'models.dart';

class BallisticData {
  BallisticData._();

  static final allData = <BulletData>[
    ...atgData,
    ...federalData,
    ...ham22PelletsData,
    ...ham22SlugsData,
    ...ham25PelletsData,
    ...ham30PelletsData,
    ...ham177PelletsData,
    ...ham177SlugsData,
  ];

  static final ammoData = allData.whereType<AmmoData>().toList();

  static final bulletData = allData.whereType<BulletData>().toList();
}
