import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kesirler/oyun_kesirler.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kesirlerConfig.title.length, 33);
    expect(kesirlerConfig.tagline.length, 33);
    for (final s in kesirlerConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(kesirlerConfig.gameId, kesirlerId);
    expect(kesirlerRules.gameId, kesirlerId);
    expect(kesirlerConfig.kidsMode, isTrue);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kesirlerRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kesirlerId, optionalMechanics: kesirlerRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kesirlerRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
