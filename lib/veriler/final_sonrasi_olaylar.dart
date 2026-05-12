import '../modeller/olay.dart';
import 'generik_ve_faz1_olaylar.dart';
import 'faz2_olaylar.dart';
import 'faz3_olaylar.dart';
import 'hikaye_olaylar.dart';

List<GameEvent> buildPostFinaleEvents() {
  return [
    ...buildGenericVeFaz1Events(),
    ...buildFaz2Events(),
    ...buildFaz3Events(),
    ...buildHikayeEvents(),
  ];
}
