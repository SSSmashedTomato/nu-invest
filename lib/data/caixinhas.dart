class Caixinha {
  const Caixinha({
    required this.nome,
    required this.imagem,
    this.saldo,
    this.rendimento,
    this.garantia = false,
  });

  final String nome;
  final String imagem;
  final double? saldo;
  final double? rendimento;
  final bool garantia;
}

const saldoEmConta = 50.17;

double get rendimento12Meses =>
    caixinhas.fold(0, (total, c) => total + (c.rendimento ?? 0));

const caixinhas = <Caixinha>[
  Caixinha(
    nome: 'Nu Limite Garantido',
    imagem: 'assets/images/limite.png',
    saldo: 181.60,
    rendimento: 4.81,
    garantia: true,
  ),
  Caixinha(
    nome: 'carro',
    imagem: 'assets/images/caixinha.png',
    saldo: 0.96,
    rendimento: 0.26,
  ),
  Caixinha(
    nome: 'mãe',
    imagem: 'assets/images/caixinha.png',
    saldo: 0.30,
    rendimento: 16.77,
  ),
  Caixinha(
    nome: 'Celic 1,5%  AGO 2027',
    imagem: 'assets/images/caixinha.png',
    saldo: 11537.44,
    rendimento: 315.22,
  ),
  Caixinha(nome: 'Reserva de Emergência', imagem: 'assets/images/reserva.png'),
];

double get totalInvestido =>
    caixinhas.fold(0, (total, c) => total + (c.saldo ?? 0));
