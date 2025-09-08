import 'dart:convert';
import 'dart:io';

import 'package:ballistic/ballistic.dart';
import 'package:ballistic_data/models.dart';
import 'package:json_path/json_path.dart';
import 'package:xml2json/xml2json.dart';

import '../utils.dart';

/// ammunitiontogo 22lr
Future<void> atg() async {
  final xml = File(
    "./assets/ammo/ammunitiontogo.com/22lr.xml",
  ).readAsStringSync();
  final json = (Xml2Json()..parse(xml)).toBadgerfish();
  final res = jsonDecode(json);
  final almost = JsonPath(r'$.tbody.tr[*].td').readValues(res);

  var results = [];
  for (final x in almost) {
    var row = [];
    for (final y in x as List) {
      final value = y?['a']?[r'$'] ?? y?[r'$'] ?? "";
      row.add(
        (value as String)
            .replaceAll(r'\\n', ' 22 LR ')
            .replaceAll(RegExp(r'\s{2,}'), ' '),
      );
    }
    results.add(row);
  }

  results.removeAt(0);
  var result = <AmmoData>[];
  for (final row in results) {
    final name = row[0];
    final g1 = row[20];
    final g7 = row[21];
    if ((g1 ?? g7) == null) continue;
    result.add(
      AmmoData(
        bc: double.parse(g1 ?? g7),
        name: name,
        dragTable: g1 != null ? DragTableId.g1 : DragTableId.g7,
        diameter: Distance(.22, DistanceUnit.inch),
        weight: Weight(
          double.parse(RegExp(r'\d{2}').firstMatch(name)!.group(0)!),
          WeightUnit.grain,
        ),
        type: AmmoType.rimfire,
        muzzleVelocity: Velocity(double.parse(row[2]), VelocityUnit.fps),
        collection: AmmoCollection.rimfire,
      ),
    );
  }

  exportAmmoData('atg', result);
}
