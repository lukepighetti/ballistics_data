import 'dart:convert';
import 'dart:io';

import 'package:ballistic/ballistic.dart';
import 'package:ballistic_data/models.dart';

import '../utils.dart';

Future<void> hornady() async {
  await exec(
    'hornady_get_ammunition.json',
    'hornady_ammo',
    'hornadyAmmo',
    bullet: false,
  );
  await exec(
    'hornady_get_bc_bullets.json',
    'hornady_bullets',
    'hornadyBullets',
    bullet: true,
  );
}

Future<void> exec(
  String filename,
  String fileKey,
  String classKey, {
  required bool bullet,
}) async {
  final json = File("./assets/ammo/hornady/$filename").readAsStringSync();
  final list = jsonDecode(json) as List;

  exportAmmoData(fileKey, classKey: classKey, [
    for (final x in list.map((e) => Map<String, dynamic>.from(e)))
      if (bullet)
        BulletData(
          name: x['displayName'],
          bc: x['g1'] ?? x['g7'],
          dragTable: x.containsKey('g1') ? DragTableId.g1 : DragTableId.g7,
          weight: Weight(x['weight'].toDouble(), WeightUnit.grain),
          diameter: Distance(x['boreDiameter'].toDouble(), DistanceUnit.inch),
          type: AmmoType.rifle,
          collection: AmmoCollection.federal,
        )
      else
        AmmoData(
          name: x['displayName'],
          bc: x['g1'] ?? x['g7'],
          dragTable: x.containsKey('g1') ? DragTableId.g1 : DragTableId.g7,
          weight: Weight(x['weight'].toDouble(), WeightUnit.grain),
          muzzleVelocity: Velocity(
            x['muzzleVelocity'].toDouble(),
            VelocityUnit.fps,
          ),
          diameter: Distance(x['boreDiameter'].toDouble(), DistanceUnit.inch),
          type: AmmoType.rifle,
          collection: AmmoCollection.federal,
        ),
  ]);
}
