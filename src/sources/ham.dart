import 'dart:convert';
import 'dart:io';

import 'package:ballistic/ballistic.dart';
import 'package:ballistic_data/models.dart';
import 'package:json_path/json_path.dart';
import 'package:xml2json/xml2json.dart';

import '../utils.dart';

Future<void> ham() async {
  for (final (d, type) in [
    (22, 'pellet'),
    (22, 'slug'),
    (25, 'pellet'),
    (30, 'pellet'),
    (177, 'pellet'),
    (177, 'slug'),
  ]) {
    final xml = File(
      "./assets/ammo/hardairmagazine.com/airgun-$d-$type.xml",
    ).readAsStringSync();
    final json = (Xml2Json()..parse(cleanXml(xml))).toBadgerfish();
    // print(json);
    final res = jsonDecode(json);
    final almost = JsonPath(r'$.table.tbody.tr[*].td').readValues(res);
    // print(jsonEncode(almost.toList()));

    // 0 "MAKER",
    // 1 "NAME (If red, click for full HAM review)",
    // 2 "WEIGHT",
    // 3 "HEAD DIA.",
    // 4 "BALLISTIC COEFFICIENT",
    // 5 "SECTION DENSITY",
    // 6 "FORM FACTOR",
    // 7 "MUZZLE VELOCITY",
    // 8 "30 YARD VELOCITY"

    final results = [
      for (final x in almost.map((e) => List.from(e as Iterable)))
        BulletData(
          name:
              '${clean(x[0][r'$'])} $d CAL ${clean(x[1][r'$'] ?? x[1]['a'][r'$'])} ${type.capitalize()}',
          bc: double.parse(x[4][r'$']),
          dragTable: type == 'pellet' ? DragTableId.gA : DragTableId.g1,
          diameter: Distance(double.parse('.$d'), DistanceUnit.inch),
          weight: Weight(double.parse(x[2][r'$']), WeightUnit.grain),
          type: type == 'pellet' ? AmmoType.airgunPellet : AmmoType.airgunSlug,
          collection: AmmoCollection.airgun,
        ),
    ];

    exportAmmoData(
      'ham_${d}_${type}s',
      results,
      classKey: "ham$d${type.capitalize()}s",
    );
  }
}

extension on String {
  String capitalize() => substring(0, 1).toUpperCase() + substring(1);
}

String clean(String x) =>
    x.replaceAll(RegExp(r'\\\\n\s*.*$'), '').replaceAll('H &N', "H&N");

String cleanXml(String x) => x.replaceAll("<br />", " ");
