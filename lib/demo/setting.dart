import 'package:flutter/cupertino.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: CupertinoColors.black,
        barBackgroundColor: CupertinoColors.black,
      ),
      home: SettingsHome(),
    );
  }
}

class SettingsHome extends StatefulWidget {
  const SettingsHome({super.key});
  @override
  State<SettingsHome> createState() => _SettingsHomeState();
}

class _SettingsHomeState extends State<SettingsHome> {
  bool airplaneMode = false;
  bool bluetooth = true;
  bool mobileData = true;
  bool hotspot = false;
  bool notifications = true;
  bool soundHaptics = true;
  bool focus = false;
  String wifi = "RoofAI_5G";

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      backgroundColor: Color(0xFF2c3035),
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Settings'),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: CupertinoSearchTextField(
                placeholder: 'Search',
                onChanged: (_) {},
              ),
            ),
          ),
          SliverToBoxAdapter(child: _ProfileCard(theme: theme)),

          // Section: Account
          SliverToBoxAdapter(
            child: _Section(
              title: "Account",
              children: [
                _ChevronTile(
                  icon: CupertinoIcons.house_fill,
                  iconBg: const Color(0xFF34C759),
                  title: 'My Property',
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Section: Plan
          SliverToBoxAdapter(
            child: _Section(
              title: "Plan",
              children: [
                _ChevronTile(
                  icon: CupertinoIcons.info,
                  iconBg: const Color(0xFF5E5CE6),
                  title: "You're on trial plan",
                  subtitle: 'Upgrade for more features',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.creditcard_fill,
                  iconBg: const Color(0xFFFF9F0A),
                  title: 'Credit Left',
                  subtitle: '100',
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Section: Support
          SliverToBoxAdapter(
            child: _Section(
              title: "Support",
              children: [
                _ChevronTile(
                  icon: CupertinoIcons.bell,
                  iconBg: const Color(0xFFFF375F),
                  title: 'Notifications',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.gift_fill,
                  iconBg: const Color(0xFF30B0C7),
                  title: 'Refer App & Get Points',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.question_circle_fill,
                  iconBg: const Color(0xFF8E8E93),
                  title: 'Support',
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Section: Legal
          SliverToBoxAdapter(
            child: _Section(
              title: "Legal",
              children: [
                _ChevronTile(
                  icon: CupertinoIcons.doc_text,
                  iconBg: const Color(0xFF8E8E93),
                  title: 'Terms of Use',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.lock_shield_fill,
                  iconBg: const Color(0xFF30B0C7),
                  title: 'Privacy Policy',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.arrow_right_square,
                  iconBg: const Color(0xFF64D2FF),
                  title: 'Log Out',
                  onTap: () {},
                ),
                _ChevronTile(
                  icon: CupertinoIcons.delete_solid,
                  iconBg: CupertinoColors.systemRed,
                  title: 'Delete Account',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.theme});
  final CupertinoThemeData theme;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        children: [
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hemant Kumawat',
                  style: theme.textTheme.navTitleTextStyle.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Apple ID, iCloud, Media & Purchases',
                  style: TextStyle(
                    color: CupertinoColors.systemGrey2.resolveFrom(context),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const CupertinoListTileChevron(),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({this.title, required this.children});
  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final labelColor = CupertinoColors.systemGrey2.resolveFrom(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 6),
              child: Text(
                title!,
                style: TextStyle(
                  color: labelColor,
                  fontSize: 12,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
          _Card(child: _Group(children: children)),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFF1C1C1E); // iOS dark grouped background
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2C2C2E)),
      ),
      child: child,
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final divided = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      divided.add(children[i]);
      if (i != children.length - 1) {
        divided.add(const _Divider());
      }
    }
    return Column(children: divided);
  }
}

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.6,
      margin: const EdgeInsets.only(left: 56),
      color: const Color(0xFF2C2C2E),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, required this.bg});
  final IconData icon;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: bg.withOpacity(0.25),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 18, color: bg),
    );
  }
}

class _ChevronTile extends StatelessWidget {
  const _ChevronTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final titleStyle = CupertinoTheme.of(
      context,
    ).textTheme.textStyle.copyWith(fontSize: 16, fontWeight: FontWeight.w500);
    final subStyle = TextStyle(
      color: CupertinoColors.systemGrey2.resolveFrom(context),
      fontSize: 13,
    );

    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      onPressed: onTap,
      child: Row(
        children: [
          _IconBadge(icon: icon, bg: iconBg),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: titleStyle),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: subStyle),
                ],
              ],
            ),
          ),
          const CupertinoListTileChevron(),
        ],
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final Color iconBg;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final titleStyle = CupertinoTheme.of(
      context,
    ).textTheme.textStyle.copyWith(fontSize: 16, fontWeight: FontWeight.w500);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: Row(
        children: [
          _IconBadge(icon: icon, bg: iconBg),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: titleStyle)),
          CupertinoSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// A lightweight chevron identical to iOS list disclosure.
class CupertinoListTileChevron extends StatelessWidget {
  const CupertinoListTileChevron({super.key});
  @override
  Widget build(BuildContext context) {
    return const Icon(
      CupertinoIcons.chevron_forward,
      size: 18,
      color: CupertinoColors.systemGrey2,
    );
  }
}