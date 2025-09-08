import 'sources/atg.dart';
// import 'sources/federal.dart';
import 'sources/ham.dart';
import 'sources/hornady.dart';

Future<void> main() async {
  await atg();
  await hornady();
  await ham();
  // await federal();
}
