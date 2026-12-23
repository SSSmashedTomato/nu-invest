import 'package:flutter/material.dart';

import '../data/caixinhas.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'caixinhas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const route = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hideValues = false;

  String _money(double v) => _hideValues ? 'R\$ ••••' : formatBRL(v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              _TopBar(
                hideValues: _hideValues,
                onToggleVisibility: () =>
                    setState(() => _hideValues = !_hideValues),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(29, 28, 29, 120),
                  children: [
                    _TotalInvestido(value: _money(totalInvestido)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (_hideValues)
                          const Text(
                            '••••',
                            style: TextStyle(color: NuColors.green),
                          )
                        else
                          GainText(rendimento12Meses, fontSize: 16),
                        const Text(
                          ' em 12 meses',
                          style: TextStyle(
                            color: NuColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    const _QuickActions(),
                    const SizedBox(height: 40),
                    _ObjetivosCard(
                      gain: _hideValues ? null : rendimento12Meses,
                    ),
                    const SizedBox(height: 16),
                    const _CdbCard(),
                    const SizedBox(height: 16),
                    const _CriptoCard(),
                  ],
                ),
              ),
            ],
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 24,
            child: Center(child: _BottomNav()),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.hideValues, required this.onToggleVisibility});

  final bool hideValues;
  final VoidCallback onToggleVisibility;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NuColors.purple,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 96,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: const BoxDecoration(
                        color: NuColors.purpleLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    Positioned(
                      right: -2,
                      top: 2,
                      child: Container(
                        width: 15,
                        height: 15,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: NuColors.purple, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: NuColors.purpleLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.storefront_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onToggleVisibility,
                  icon: Icon(
                    hideValues
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                  tooltip: hideValues ? 'Mostrar valores' : 'Ocultar valores',
                ),
                IconButton(
                  onPressed: () => showNuSnack(context, 'Central de ajuda'),
                  icon: const HelpIcon(size: 26),
                ),
                IconButton(
                  onPressed: () => showNuSnack(context, 'Menu'),
                  icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TotalInvestido extends StatelessWidget {
  const _TotalInvestido({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total investido',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const HelpIcon(color: NuColors.textSecondary),
                ],
              ),
            ],
          ),
        ),
        PillButton(
          label: 'Investir',
          onPressed: () => showNuSnack(context, 'Investir'),
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    const actions = [
      (Icons.check, 'Análises'),
      (Icons.swap_vert, 'Histórico'),
      (Icons.description_outlined, 'Relatórios'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final (icon, label) in actions)
          Flexible(
            child: InkWell(
              borderRadius: BorderRadius.circular(48),
              onTap: () => showNuSnack(context, label),
              child: Column(
                children: [
                  Container(
                    width: 86,
                    height: 86,
                    decoration: const BoxDecoration(
                      color: NuColors.surface,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: Colors.white, size: 26),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.child,
    required this.trailing,
    required this.onTap,
  });

  final Widget child;
  final Widget trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: NuColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: NuColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(23, 22, 23, 20),
          child: Row(
            children: [
              Expanded(child: child),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

const _cardLabel = TextStyle(fontSize: 15, color: NuColors.textSecondary);
const _cardTitle = TextStyle(fontSize: 18, fontWeight: FontWeight.w600);

class _ObjetivosCard extends StatelessWidget {
  const _ObjetivosCard({required this.gain});

  final double? gain;

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      onTap: () => Navigator.of(context).pushNamed(CaixinhasScreen.route),
      trailing: const _AvatarStack(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Objetivos', style: _cardLabel),
          const SizedBox(height: 4),
          Text('${caixinhas.length} Caixinhas', style: _cardTitle),
          const SizedBox(height: 4),
          if (gain != null)
            GainText(gain!, icon: Icons.arrow_drop_up)
          else
            const Text('••••', style: TextStyle(color: NuColors.green)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: NuColors.button,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'Turbo · 115% do CDI',
              style: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack();

  @override
  Widget build(BuildContext context) {
    const size = 32.0;
    final images = caixinhas.take(2).map((c) => c.imagem).toList();
    final extra = caixinhas.length - images.length;
    Widget circle(Widget child) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: NuColors.background, width: 2),
        color: NuColors.surface,
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
    return SizedBox(
      width: size * 3 - 16,
      height: size,
      child: Stack(
        children: [
          for (var i = 0; i < images.length; i++)
            Positioned(
              left: i * (size - 8),
              child: circle(Image.asset(images[i], fit: BoxFit.cover)),
            ),
          Positioned(
            left: images.length * (size - 8),
            child: circle(
              Center(
                child: Text(
                  '+$extra',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CdbCard extends StatelessWidget {
  const _CdbCard();

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      onTap: () => showNuSnack(context, 'CDB exclusivo'),
      trailing: SizedBox(
        width: 50,
        height: 40,
        child: Stack(
          children: [
            for (final (left, height) in [
              (0.0, 18.0),
              (11.0, 28.0),
              (22.0, 22.0),
            ])
              Positioned(
                left: left,
                bottom: 4,
                child: Container(
                  width: 10,
                  height: height,
                  decoration: BoxDecoration(
                    color: const Color(0xFFB98BFF),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFF8E5CF0),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CDB exclusivo', style: _cardLabel),
          SizedBox(height: 4),
          Text('100% do CDI', style: _cardTitle),
          SizedBox(height: 4),
          Text(
            'Resgate diário',
            style: TextStyle(fontSize: 14, color: NuColors.bannerAccent),
          ),
        ],
      ),
    );
  }
}

class _CriptoCard extends StatelessWidget {
  const _CriptoCard();

  @override
  Widget build(BuildContext context) {
    Widget coin(Color color, IconData icon) => Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 22),
    );
    return _InfoCard(
      onTap: () => showNuSnack(context, 'Criptomoedas'),
      trailing: SizedBox(
        width: 62,
        height: 36,
        child: Stack(
          children: [
            coin(const Color(0xFF2775CA), Icons.attach_money),
            Positioned(
              left: 26,
              child: coin(const Color(0xFFF7931A), Icons.currency_bitcoin),
            ),
          ],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Conheça', style: _cardLabel),
          SizedBox(height: 4),
          Text('Criptomoedas', style: _cardTitle),
          SizedBox(height: 4),
          Text('Bitcoin, Dólar digital e mais', style: _cardLabel),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [
          BoxShadow(color: Colors.black54, blurRadius: 16, spreadRadius: 4),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => showNuSnack(context, 'Pix e transferências'),
            icon: const Icon(Icons.swap_vert, color: Colors.white70),
            iconSize: 28,
            padding: const EdgeInsets.all(14),
          ),
          const SizedBox(width: 4),
          Container(
            width: 78,
            height: 66,
            decoration: BoxDecoration(
              color: const Color(0xFF4A1D73),
              borderRadius: BorderRadius.circular(33),
            ),
            child: const Icon(
              Icons.attach_money,
              color: Color(0xFFD9B8FF),
              size: 32,
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: () => showNuSnack(context, 'Celular'),
            icon: const Icon(Icons.smartphone_outlined, color: Colors.white70),
            iconSize: 28,
            padding: const EdgeInsets.all(14),
          ),
        ],
      ),
    );
  }
}
