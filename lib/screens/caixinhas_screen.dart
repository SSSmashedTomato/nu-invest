import 'package:flutter/material.dart';

import '../data/caixinhas.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'home_screen.dart';

class CaixinhasScreen extends StatefulWidget {
  const CaixinhasScreen({super.key});

  static const route = '/caixinhas';

  @override
  State<CaixinhasScreen> createState() => _CaixinhasScreenState();
}

class _CaixinhasScreenState extends State<CaixinhasScreen> {
  bool _showBanner = true;

  void _close() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(HomeScreen.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              color: NuColors.header,
              height: 64,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 16),
              child: IconButton(
                onPressed: _close,
                icon: const Icon(Icons.close, size: 28, color: Colors.white),
                tooltip: 'Fechar',
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const _Header(),
                  if (_showBanner)
                    _TurboBanner(
                      onClose: () => setState(() => _showBanner = false),
                    ),
                  for (final c in caixinhas) _CaixinhaTile(caixinha: c),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            const _BottomBar(),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NuColors.header,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(29, 4, 29, 38),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Caixinhas',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            formatBRL(totalInvestido),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              GainText(rendimento12Meses, fontSize: 16),
              const Text(
                ' em 12 meses',
                style: TextStyle(color: NuColors.textSecondary, fontSize: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TurboBanner extends StatelessWidget {
  const _TurboBanner({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(29, 52, 29, 30),
      child: Material(
        color: NuColors.bannerBg,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => showNuSnack(context, 'Caixinha Turbo em breve!'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(19, 18, 8, 18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: 'Caixinha Turbo · '),
                            TextSpan(
                              text: 'Exclusiva',
                              style: TextStyle(color: NuColors.bannerAccent),
                            ),
                          ],
                        ),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Com rendimento especial e resgate imediato. Conheça.',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white.withValues(alpha: 0.85),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 58,
                  height: 58,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1F1C55),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Color(0xFF9B7BFF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.attach_money,
                      size: 22,
                      color: Color(0xFF3B2A99),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onClose,
                  icon: Icon(
                    Icons.close,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                  tooltip: 'Dispensar',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CaixinhaTile extends StatelessWidget {
  const _CaixinhaTile({required this.caixinha});

  final Caixinha caixinha;

  @override
  Widget build(BuildContext context) {
    final c = caixinha;
    return InkWell(
      onTap: () => showNuSnack(context, 'Abrindo "${c.nome}"'),
      child: Container(
        height: 136,
        padding: const EdgeInsets.symmetric(horizontal: 29),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: NuColors.divider)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                c.imagem,
                width: 86,
                height: 86,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (c.garantia) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: NuColors.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Usando como garantia',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    c.nome,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (c.saldo != null) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(formatBRL(c.saldo!),
                            style: const TextStyle(fontSize: 15)),
                        if (c.rendimento != null) GainText(c.rendimento!),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NuColors.background,
      padding: const EdgeInsets.fromLTRB(29, 16, 29, 28),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      formatBRL(saldoEmConta),
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const HelpIcon(),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Saldo em conta',
                  style: TextStyle(fontSize: 16, color: NuColors.textSecondary),
                ),
              ],
            ),
          ),
          PillButton(
            label: 'Criar nova',
            onPressed: () => showNuSnack(context, 'Criar nova caixinha'),
          ),
        ],
      ),
    );
  }
}
