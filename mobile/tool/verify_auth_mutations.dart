import 'dart:io';

Future<void> main() async {
  final source = File('lib/core/network/session_interceptor.dart');
  if (!source.existsSync()) {
    stderr.writeln('Run this command from the mobile directory.');
    exitCode = 2;
    return;
  }

  final original = await source.readAsString();
  final mutants = <_Mutation>[
    const _Mutation(
      name: 'single-flight refresh guard',
      testName: 'three simultaneous 401 responses share exactly one refresh',
      needle:
          'if (existing != null && _refreshInFlightGeneration == generation) {',
      replacement:
          'if (false && existing != null && '
          '_refreshInFlightGeneration == generation) {',
    ),
    const _Mutation(
      name: 'late stale-401 replay guard',
      testName: 'a late 401 for an old token replays without a second refresh',
      needle: 'if (currentToken != null && currentToken != sentToken) {',
      replacement:
          'if (false && currentToken != null && currentToken != sentToken) {',
    ),
    const _Mutation(
      name: 'refresh-429 credential preservation guard',
      testName: 'a 429 from refresh preserves both credentials',
      needle: '''
if (error.response?.statusCode == 401 &&
          generation == tokens.sessionGeneration) {''',
      replacement: 'if (generation == tokens.sessionGeneration) {',
    ),
  ];

  try {
    for (final mutation in mutants) {
      final current = await source.readAsString();
      if (!current.contains(mutation.needle)) {
        throw StateError('Mutation target not found: ${mutation.name}');
      }
      await source.writeAsString(
        current.replaceFirst(mutation.needle, mutation.replacement),
      );

      final executable = Platform.isWindows ? 'flutter.bat' : 'flutter';
      final result = await Process.run(executable, [
        'test',
        'test/core/network/session_interceptor_test.dart',
        '--plain-name',
        mutation.testName,
      ], runInShell: Platform.isWindows);
      stdout.write(result.stdout);
      stderr.write(result.stderr);
      await source.writeAsString(original);

      final output = '${result.stdout}\n${result.stderr}';
      if (result.exitCode == 0 || !output.contains('Some tests failed')) {
        throw StateError(
          'Mutation survived or failed for an unrelated reason: '
          '${mutation.name}',
        );
      }
      stdout.writeln('MUTANT KILLED: ${mutation.name}');
    }
    stdout.writeln('All three security mutations were killed.');
  } finally {
    await source.writeAsString(original);
  }
}

class _Mutation {
  const new({
    required this.name,
    required this.testName,
    required this.needle,
    required this.replacement,
  });

  final String name;
  final String testName;
  final String needle;
  final String replacement;
}
