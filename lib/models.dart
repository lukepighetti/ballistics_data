import 'package:ballistic/ballistic.dart';

class BulletData {
  final String name;
  final double bc;
  final DragTableId dragTable;
  final Distance diameter;
  final Weight weight;
  final AmmoType type;
  final AmmoCollection collection;

  BulletData({
    required this.name,
    required this.bc,
    required this.dragTable,
    required this.diameter,
    required this.weight,
    required this.type,
    required this.collection,
  });
}

class AmmoData extends BulletData {
  final Velocity muzzleVelocity;

  AmmoData({
    required super.name,
    required super.bc,
    required super.dragTable,
    required super.diameter,
    required super.weight,
    required super.type,
    required super.collection,
    required this.muzzleVelocity,
  });
}

enum AmmoType { rifle, pistol, rimfire, airgunPellet, airgunSlug, shotgun }

enum AmmoCollection { airgun, federal, rimfire, hornady }
