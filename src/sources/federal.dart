import 'dart:convert';

import 'package:ballistic/ballistic.dart';
import 'package:ballistic_data/models.dart';
import 'package:http/http.dart' as http;
import 'package:json_path/json_path.dart';

import '../utils.dart';

Future<void> federal() async {
  final client = _FederalPublicApiClient();
  final result = <AmmoData>[];

  for (final (caliber, diameter, type) in client.calibers) {
    client.pause();
    final styles = await client.postBulletStyles(caliber);

    for (final style in styles) {
      client.pause();
      final weights = await client.postBulletWeights(caliber, style);

      for (final weight in weights) {
        client.pause();
        try {
          final details = await client.postLoadDetails(
            caliber,
            style,
            weight,
            diameter,
            type,
          );
          result.add(details);
          print('added ${details.name}');
        } catch (e) {
          print('error $e, continuing');
        }
      }
    }
  }

  exportAmmoData('federal', result);
}

class _FederalPublicApiClient {
  final calibers = [
    ("17 Hornet", 0.172, AmmoType.rifle),
    ("204 Ruger", 0.204, AmmoType.rifle),
    ("22 Hornet", 0.224, AmmoType.rifle),
    ("22-250 Rem", 0.224, AmmoType.rifle),
    ("223 Rem", 0.224, AmmoType.rifle),
    ("224 Valkyrie", 0.224, AmmoType.rifle),
    ("243 Win", 0.243, AmmoType.rifle),
    ("257 Roberts +P", 0.257, AmmoType.rifle),
    ("25-06 Rem", 0.257, AmmoType.rifle),
    ("257 Weatherby Magnum", 0.257, AmmoType.rifle),
    ("264 Win", 0.264, AmmoType.rifle),
    ("26 Nosler", 0.264, AmmoType.rifle),
    ("270 Win", 0.277, AmmoType.rifle),
    ("280 Ack Imp", 0.284, AmmoType.rifle),
    ("280 Ackley Improved", 0.284, AmmoType.rifle),
    ("280 Rem", 0.284, AmmoType.rifle),
    ("284 Win", 0.284, AmmoType.rifle),
    ("30 Carbine", 0.308, AmmoType.rifle),
    ("300 Blackout", 0.308, AmmoType.rifle),
    ("30-06 Sprg", 0.308, AmmoType.rifle),
    ("300 PRC", 0.308, AmmoType.rifle),
    ("300 Savage", 0.308, AmmoType.rifle),
    ("300 Win Mag", 0.308, AmmoType.rifle),
    ("300 WSM", 0.308, AmmoType.rifle),
    ("30-06 Springfield", 0.308, AmmoType.rifle),
    ("303 British", 0.311, AmmoType.rifle),
    ("30-30 Win", 0.308, AmmoType.rifle),
    ("308 Win", 0.308, AmmoType.rifle),
    ("32 Win Special", 0.321, AmmoType.rifle),
    ("338 Federal", 0.338, AmmoType.rifle),
    ("35 Rem", 0.358, AmmoType.rifle),
    ("35 Whelen", 0.358, AmmoType.rifle),
    ("350 Legend", 0.357, AmmoType.rifle),
    ("360 Buckhammer", 0.358, AmmoType.rifle),
    ("375 H&H Magnum", 0.375, AmmoType.rifle),
    ("400 Legend", 0.400, AmmoType.rifle),
    ("416 Rem Magnum", 0.416, AmmoType.rifle),
    ("416 Rigby", 0.416, AmmoType.rifle),
    ("444 Marlin", 0.429, AmmoType.rifle),
    ("450 Bushmaster", 0.452, AmmoType.rifle),
    ("45-70 Government", 0.458, AmmoType.rifle),
    ("458 Lott", 0.458, AmmoType.rifle),
    ("458 Win Magnum", 0.458, AmmoType.rifle),
    ("470 Nitro Express", 0.474, AmmoType.rifle),
    ("500 Nitro Express", 0.510, AmmoType.rifle),
    ("6.5 Creedmoor", 0.264, AmmoType.rifle),
    ("6.5 Grendel", 0.264, AmmoType.rifle),
    ("6.5 PRC", 0.264, AmmoType.rifle),
    ("6.5-284 Norma", 0.264, AmmoType.rifle),
    ("6.5-300 WBY Mag", 0.264, AmmoType.rifle),
    ("6.8 Rem SPC", 0.277, AmmoType.rifle),
    ("6mm Creedmoor", 0.243, AmmoType.rifle),
    ("7.62x51mm NATO", 0.308, AmmoType.rifle),
    ("7mm Backcountry", 0.284, AmmoType.rifle),
    ("7mm Mauser", 0.284, AmmoType.rifle),
    ("7MM PRC", 0.284, AmmoType.rifle),
    ("7mm-08 Rem", 0.284, AmmoType.rifle),
    ("8mm Mauser", 0.323, AmmoType.rifle),
    ("9.3x74R", 0.366, AmmoType.rifle),
    ("10mm Auto", 0.400, AmmoType.pistol),
    ("25 Auto", 0.251, AmmoType.pistol),
    ("30 Super Carry", 0.312, AmmoType.pistol),
    ("32 Auto", 0.312, AmmoType.pistol),
    ("32 H&R Magnum", 0.312, AmmoType.pistol),
    ("327 Federal Magnum", 0.312, AmmoType.pistol),
    ("357 Magnum", 0.357, AmmoType.pistol),
    ("357 Sig", 0.355, AmmoType.pistol),
    ("38 Special", 0.357, AmmoType.pistol),
    ("38 Special +P", 0.357, AmmoType.pistol),
    ("38 Super +P", 0.356, AmmoType.pistol),
    ("380 Auto", 0.355, AmmoType.pistol),
    ("40 S&W", 0.400, AmmoType.pistol),
    ("41 Rem Magnum", 0.410, AmmoType.pistol),
    ("44 Rem Magnum", 0.429, AmmoType.pistol),
    ("44 Special", 0.429, AmmoType.pistol),
    ("45 Auto", 0.451, AmmoType.pistol),
    ("45 Auto +P", 0.451, AmmoType.pistol),
    ("45 Colt", 0.452, AmmoType.pistol),
    ("454 Casull", 0.452, AmmoType.pistol),
    ("460 S&W", 0.452, AmmoType.pistol),
    ("5.7x28mm", 0.224, AmmoType.pistol),
    ("50 Action Express", 0.500, AmmoType.pistol),
    ("500 S&W", 0.500, AmmoType.pistol),
    ("9mm Luger", 0.355, AmmoType.pistol),
    ("9mm Luger +P", 0.355, AmmoType.pistol),
    ("9mm NATO", 0.355, AmmoType.pistol),
    ("12 Gauge", 0.729, AmmoType.shotgun),
    ("16 Gauge", 0.662, AmmoType.shotgun),
    ("20 Gauge", 0.615, AmmoType.shotgun),
    ("410 Bore", 0.410, AmmoType.shotgun),
    ("17 HMR", 0.172, AmmoType.rifle),
    ("22 LR", 0.223, AmmoType.rifle),
    ("22 WMR", 0.224, AmmoType.rifle),
    ("7mm Rem Mag", 0.284, AmmoType.rifle),
    (".308", 0.308, AmmoType.rifle),
    ("270 WSM", 0.277, AmmoType.rifle),
    (".264", 0.264, AmmoType.rifle),
    (".277", 0.277, AmmoType.rifle),
    ("7.62x39", 0.311, AmmoType.rifle),
    ("222 Rem", 0.224, AmmoType.rifle),
    ("338 Lapua Mag", 0.338, AmmoType.rifle),
    ("10 Gauge", 0.775, AmmoType.shotgun),
    ("6.5x55 Swedish", 0.264, AmmoType.rifle),
    ("370 Sako Mag", 0.366, AmmoType.rifle),
    ("44 S&W Spl", 0.429, AmmoType.pistol),
    ("9.3x62", 0.366, AmmoType.rifle),
    ("338 Win Mag", 0.338, AmmoType.rifle),
    ("28 Nosler", 0.284, AmmoType.rifle),
    (".284", 0.284, AmmoType.rifle),
  ];

  Future<void> pause() async {
    await Future.delayed(Duration(milliseconds: 250));
  }

  Future<Iterable<String>> postBulletStyles(String caliber) async {
    final res = await http.post(
      Uri.parse(
        "https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-BulletStyles",
      ),
      body: {"caliber": caliber},
    );

    return JsonPath(
      r'$.bulletStyles[0]',
    ).readValues(jsonDecode(res.body)).whereType<String>();
  }

  Future<Iterable<String>> postBulletWeights(
    String caliber,
    String style,
  ) async {
    final res = await http.post(
      Uri.parse(
        "https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-BulletWeights",
      ),
      body: {"caliber": caliber, "bulletStyle": style},
    );

    return JsonPath(
      r'$.bulletWeights[*].bulletWeight',
    ).readValues(jsonDecode(res.body)).whereType<String>();
  }

  Future<AmmoData> postLoadDetails(
    String caliber,
    String style,
    String bulletWeight,
    double diameter,
    AmmoType type,
  ) async {
    final res = await http.post(
      Uri.parse(
        "https://www.federalpremium.com/on/demandware.store/Sites-VistaFederal-Site/default/BallisticCalculator-LoadDetails",
      ),
      body: {
        "caliber": caliber,
        "bulletStyle": style,
        "bulletWeight": bulletWeight,
      },
    );

    final data = JsonPath(
      r'$.loadDetails',
    ).readValues(jsonDecode(res.body)).first;

    data as Map;

    return AmmoData(
      name: data['loadProductNames'].first,
      bc: double.parse(data['bc']),
      dragTable: DragTableId.g1,
      diameter: Distance(diameter, DistanceUnit.inch),
      weight: Weight(double.parse(bulletWeight), WeightUnit.grain),
      type: type,
      muzzleVelocity: Velocity(double.parse(data['mv']), VelocityUnit.fps),
      collection: AmmoCollection.federal,
    );
  }
}
