import 'dart:io';

import 'package:ballistic_data/models.dart';

void exportAmmoData(String fileKey, List<BulletData> ammo, {String? classKey}) {
  final target = File("./lib/gen/$fileKey.dart");
  target.writeAsStringSync(
    [
      """
      import 'package:ballistic/ballistic.dart';
      import '../models.dart';
      """,
      "final ${classKey ?? fileKey}Data = [",
      for (final x in ammo) ...[
        if (x is AmmoData) 'AmmoData(' else 'BulletData(',
        '''
            bc: ${x.bc},
            name: '${x.name.cleaned}',
            dragTable: ${x.dragTable},
            diameter: Distance(${x.diameter.unitValue}, ${x.diameter.unit}),
            weight: Weight(${x.weight.unitValue}, ${x.weight.unit}),
            type: ${x.type},
            collection: ${x.collection},''',
        if (x is AmmoData)
          'muzzleVelocity: Velocity(${x.muzzleVelocity.unitValue}, ${x.muzzleVelocity.unit}),',
        '),',
      ],
      "];",
    ].join("\n"),
  );
  Process.runSync("dart", ["format", target.path]);
  print(
    "saved and formatted ${target.path} with ${ammo.length} ammo definitions",
  );
}

extension on String {
  String get cleaned {
    return replaceAll(
      ' - ',
      ' ',
    ).replaceAll('Gr.', 'GR.').replaceAll('Grain', 'GR.').trim();
  }
}
