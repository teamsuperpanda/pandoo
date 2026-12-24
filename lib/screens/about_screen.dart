import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/widgets/shared/content_width.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key, this.versionOverride});

  /// Test hook: skips the platform plugin and shows this version string.
  final String? versionOverride;

  static const String sourceUrl = 'https://github.com/teamsuperpanda/pandoo';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.teamsuperpanda.pandoo';
  static const String appStoreUrl =
      'https://apps.apple.com/us/app/pandoo/id1559676245';

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String? _version;

  @override
  void initState() {
    super.initState();
    final override = widget.versionOverride;
    if (override != null) {
      _version = override;
    } else {
      unawaited(
        PackageInfo.fromPlatform().then((info) {
          if (!mounted) return;
          setState(() {
            _version = '${info.version} (${info.buildNumber})';
          });
        }),
      );
    }
  }

  Future<void> _copySourceLink() async {
    final l10n = context.l10n;
    var message = l10n.linkCopied;
    try {
      await Clipboard.setData(const ClipboardData(text: AboutScreen.sourceUrl));
    } on Object catch (error) {
      debugPrint('AboutScreen: clipboard unavailable: $error');
      message = l10n.linkCopyFailed;
    }
    if (!mounted) return;
    _showMessage(message);
  }

  Future<void> _openLink(String url) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } on Object catch (error) {
      debugPrint('AboutScreen: could not open $url: $error');
    }
    if (!mounted || opened) return;
    _showMessage(context.l10n.deepLinkNotFoundTitle);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final version = _version;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.about)),
      body: SafeArea(
        child: ContentWidth(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            children: [
              Center(
                child: Image.asset(
                  'assets/images/icon/icon.png',
                  height: 88,
                  semanticLabel: l10n.appTitle,
                ),
              ),
              const SizedBox(height: 16),
              Semantics(
                header: true,
                child: Text(
                  l10n.appTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: 8),
              if (version != null)
                Text(
                  l10n.versionLabel(version),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
              const SizedBox(height: 4),
              Text(
                l10n.builtBy,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              _InfoCard(
                children: [
                  _InfoTile(
                    icon: Icons.code,
                    label: l10n.sourceCode,
                    value: AboutScreen.sourceUrl,
                    onTap: () => unawaited(_openLink(AboutScreen.sourceUrl)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.copyLink,
                          icon: const Icon(Icons.copy, size: 20),
                          onPressed: () => unawaited(_copySourceLink()),
                        ),
                        const Icon(Icons.open_in_new, size: 20),
                      ],
                    ),
                  ),
                  _divider(context),
                  _InfoTile(
                    icon: Icons.shop_outlined,
                    label: l10n.googlePlay,
                    value: AboutScreen.playStoreUrl,
                    onTap: () => unawaited(_openLink(AboutScreen.playStoreUrl)),
                    trailing: const Icon(Icons.open_in_new, size: 20),
                  ),
                  _divider(context),
                  _InfoTile(
                    icon: Icons.apple,
                    label: l10n.appStore,
                    value: AboutScreen.appStoreUrl,
                    onTap: () => unawaited(_openLink(AboutScreen.appStoreUrl)),
                    trailing: const Icon(Icons.open_in_new, size: 20),
                  ),
                  _divider(context),
                  _InfoTile(
                    icon: Icons.gavel,
                    label: l10n.license,
                    value: l10n.mitLicense,
                  ),
                  _divider(context),
                  _InfoTile(
                    icon: Icons.lock_outline,
                    label: l10n.privacy,
                    value: l10n.privacyStatement,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: Text(l10n.thirdPartyLicenses),
                subtitle: Text(l10n.mitLicense),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: l10n.appTitle,
                  applicationVersion: version,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _divider(BuildContext context) {
  return ExcludeSemantics(
    child: Divider(
      height: 1,
      thickness: 1,
      indent: AppSpacing.gapMd,
      endIndent: AppSpacing.gapMd,
      color: Theme.of(
        context,
      ).colorScheme.outlineVariant.withValues(alpha: 0.5),
    ),
  );
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      child: Column(children: children),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    this.value,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gapMd,
          vertical: AppSpacing.gapSm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22, color: colorScheme.primary),
            const SizedBox(width: AppSpacing.gapMd),
            Expanded(child: _labels(context)),
            ?trailing,
          ],
        ),
      ),
    );
  }

  Widget _labels(BuildContext context) {
    final theme = Theme.of(context);
    final value = this.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (value != null) ...[
          const SizedBox(height: 2),
          // A selectable value owns the tap, so link rows keep plain text.
          if (onTap == null)
            SelectableText(value, style: const TextStyle(height: 1.3))
          else
            Text(value, style: const TextStyle(height: 1.3)),
        ],
      ],
    );
  }
}
