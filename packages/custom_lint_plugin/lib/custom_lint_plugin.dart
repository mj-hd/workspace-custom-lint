import 'package:analyzer/error/error.dart' hide LintCode;
import 'package:analyzer/error/listener.dart';
import 'package:custom_lint_builder/custom_lint_builder.dart';

PluginBase createPlugin() => _ExampleLinter();

class _ExampleLinter extends PluginBase {
  @override
  List<LintRule> getLintRules(CustomLintConfigs configs) => [
    CustomLint(
      severity:
          configs.rules['custom_lint_plugin']?.json['severity'].toString() ??
          'error',
    ),
  ];
}

class CustomLint extends DartLintRule {
  CustomLint({required String severity})
    : super(
        code: LintCode(
          name: 'custom_lint_plugin',
          problemMessage: 'This is the description of our custom lint',
          errorSeverity: switch (severity) {
            'info' => ErrorSeverity.INFO,
            'warning' => ErrorSeverity.WARNING,
            'error' => ErrorSeverity.ERROR,
            _ => ErrorSeverity.ERROR,
          },
        ),
      );

  @override
  void run(
    CustomLintResolver resolver,
    ErrorReporter reporter,
    CustomLintContext context,
  ) {
    context.registry.addVariableDeclaration((node) {
      reporter.atNode(node, code);
    });
  }
}
