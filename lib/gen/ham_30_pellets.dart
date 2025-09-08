import 'package:ballistic/ballistic.dart';
import '../models.dart';

final ham30PelletsData = [
  BulletData(
    bc: 0.037,
    name: 'JSB 30 CAL EXACT Diabolo Pellet',
    dragTable: DragTableId.gA,
    diameter: Distance(0.3, DistanceUnit.inch),
    weight: Weight(44.75, WeightUnit.grain),
    type: AmmoType.airgunPellet,
    collection: AmmoCollection.airgun,
  ),
  BulletData(
    bc: 0.053,
    name: 'JSB 30 CAL EXACT Diabolo Pellet',
    dragTable: DragTableId.gA,
    diameter: Distance(0.3, DistanceUnit.inch),
    weight: Weight(50.15, WeightUnit.grain),
    type: AmmoType.airgunPellet,
    collection: AmmoCollection.airgun,
  ),
  BulletData(
    bc: 0.025,
    name: 'Predator 30 CAL Polymag Pellet',
    dragTable: DragTableId.gA,
    diameter: Distance(0.3, DistanceUnit.inch),
    weight: Weight(44.75, WeightUnit.grain),
    type: AmmoType.airgunPellet,
    collection: AmmoCollection.airgun,
  ),
];
