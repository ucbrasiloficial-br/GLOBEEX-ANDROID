import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'tickets/tela_passagens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GlobeexApp());
}

enum ModalidadeTransporte {
  moto(
    'Moto',
    'Rápida e econômica',
    'A partir de R\$ 9,90',
    9.90,
    'Hoje em até 3 horas',
  ),
  carro(
    'Carro',
    'Conforto e segurança',
    'A partir de R\$ 14,90',
    14.90,
    'Em 1 a 2 dias úteis',
  ),
  caminhao(
    'Caminhão',
    'Grandes volumes',
    'A partir de R\$ 89,90',
    89.90,
    'Em 3 a 5 dias úteis',
  ),
  aviao(
    'Avião',
    'Entrega global expressa',
    'A partir de R\$ 299,90',
    299.90,
    'Expresso aéreo internacional',
  );

  final String rotulo;
  final String descricao;
  final String precoBaseTexto;
  final double precoBase;
  final String prazoEstimado;

  const ModalidadeTransporte(
    this.rotulo,
    this.descricao,
    this.precoBaseTexto,
    this.precoBase,
    this.prazoEstimado,
  );
}

enum EscopoEntrega {
  nacional('Nacional'),
  internacional('Internacional');

  final String rotulo;
  const EscopoEntrega(this.rotulo);
}

enum StatusEncomenda {
  emAndamento('Em andamento'),
  entregue('Entregue');

  final String rotulo;
  const StatusEncomenda(this.rotulo);
}

class EtapaRota {
  final String titulo;
  final String horario;
  final bool concluida;

  const EtapaRota({
    required this.titulo,
    required this.horario,
    required this.concluida,
  });
}

class PedidoGlobeex {
  final String codigo;
  final String titulo;
  final ModalidadeTransporte modalidade;
  final EscopoEntrega escopo;
  final String origem;
  final String destino;
  final double pesoKg;
  final double valorBrl;
  final String chegadaPrevista;
  final String distanciaTexto;
  final String horarioRegistro;
  final String formaPagamento;
  StatusEncomenda status;
  final List<EtapaRota> etapas;

  PedidoGlobeex({
    required this.codigo,
    required this.titulo,
    required this.modalidade,
    required this.escopo,
    required this.origem,
    required this.destino,
    required this.pesoKg,
    required this.valorBrl,
    required this.chegadaPrevista,
    required this.distanciaTexto,
    required this.horarioRegistro,
    required this.formaPagamento,
    required this.status,
    required this.etapas,
  });
}

class MovimentacaoCarteira {
  final String id;
  final String titulo;
  final String nomeOrigem;
  final String metodo;
  final double valorBrl;
  final bool entrada;
  final String dataTexto;
  final String observacao;

  const MovimentacaoCarteira({
    required this.id,
    required this.titulo,
    required this.nomeOrigem,
    required this.metodo,
    required this.valorBrl,
    required this.entrada,
    required this.dataTexto,
    required this.observacao,
  });
}

class CoresGlobeex {
  static const Color azulEscuro = Color(0xFF051329);
  static const Color azulMarinho = Color(0xFF0A2654);
  static const Color azulPrincipal = Color(0xFF0E5AD8);
  static const Color azulVibrante = Color(0xFF2B7FFF);
  static const Color azulCeu = Color(0xFF69B5FF);
  static const Color ouroPremium = Color(0xFFF5B841);
  static const Color fundoGelo = Color(0xFFF4F7FC);
  static const Color azulSuave = Color(0xFFE6EFFD);
  static const Color bordaAzul = Color(0xFFD6E5FA);
  static const Color textoCinza = Color(0xFF5A6B84);
  static const Color verdeSucesso = Color(0xFF15803D);
}

class GlobeexApp extends StatelessWidget {
  const GlobeexApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CoresGlobeex.azulPrincipal,
        primary: CoresGlobeex.azulPrincipal,
        secondary: CoresGlobeex.azulMarinho,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: CoresGlobeex.fundoGelo,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: CoresGlobeex.azulEscuro,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: CoresGlobeex.azulEscuro,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: CoresGlobeex.bordaAzul),
        ),
      ),
    );

    return MaterialApp(
      title: 'GLOBEEX',
      debugShowCheckedModeBanner: false,
      theme: tema,
      home: const TelaAberturaGlobeex(),
    );
  }
}

class LogoGlobeex extends StatelessWidget {
  final bool claro;
  final double tamanho;

  const LogoGlobeex({
    super.key,
    this.claro = false,
    this.tamanho = 56,
  });

  @override
  Widget build(BuildContext context) {
    final corPrincipal = claro ? Colors.white : CoresGlobeex.azulEscuro;
    final corSubtitulo = claro ? Colors.white70 : CoresGlobeex.azulMarinho;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: tamanho * 1.45,
          height: tamanho,
          child: CustomPaint(
            painter: _PintorLogoGlobeex(
              corTraco: claro ? Colors.white : CoresGlobeex.azulPrincipal,
              corDestaque:
                  claro ? CoresGlobeex.ouroPremium : CoresGlobeex.azulCeu,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'GLOBEEX',
          style: TextStyle(
            color: corPrincipal,
            fontSize: tamanho * 0.44,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'CONECTANDO O MUNDO COM VOCÊ',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: corSubtitulo,
            fontSize: (tamanho * 0.16).clamp(9.5, 12.5),
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
          ),
        ),
      ],
    );
  }
}

class _PintorLogoGlobeex extends CustomPainter {
  final Color corTraco;
  final Color corDestaque;

  _PintorLogoGlobeex({
    required this.corTraco,
    required this.corDestaque,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centro = Offset(size.width * 0.5, size.height * 0.56);
    final raio = math.min(size.width, size.height) * 0.36;

    final arcoPrincipal = Paint()
      ..color = corTraco
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.4
      ..strokeCap = StrokeCap.round;

    final arcoSecundario = Paint()
      ..color = corDestaque
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: centro, radius: raio),
      0.35,
      math.pi * 1.55,
      false,
      arcoPrincipal,
    );

    canvas.drawArc(
      Rect.fromCircle(center: centro, radius: raio + 6),
      -0.8,
      math.pi * 1.1,
      false,
      arcoSecundario,
    );

    final barraG = Paint()
      ..color = corTraco
      ..strokeWidth = 3.8
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(centro.dx, centro.dy),
      Offset(centro.dx + raio * 0.85, centro.dy),
      barraG,
    );

    final pontaAviao = Offset(centro.dx + raio * 0.72, centro.dy - raio * 0.72);
    final aviaoPaint = Paint()..color = corDestaque;
    final pathAviao = Path()
      ..moveTo(pontaAviao.dx + 8, pontaAviao.dy - 4)
      ..lineTo(pontaAviao.dx - 5, pontaAviao.dy)
      ..lineTo(pontaAviao.dx + 1, pontaAviao.dy + 6)
      ..close();
    canvas.drawPath(pathAviao, aviaoPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CenarioAereoSuave extends StatelessWidget {
  final Widget child;
  final bool escuro;

  const CenarioAereoSuave({
    super.key,
    required this.child,
    this.escuro = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: escuro
              ? const [
                  Color(0xFF030B18),
                  Color(0xFF071B3B),
                  Color(0xFF0D2F66),
                ]
              : const [
                  Color(0xFF6BB5FF),
                  Color(0xFFB7DCFF),
                  Color(0xFFEAF4FF),
                ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _PintorHorizonteAereo(escuro: escuro),
            ),
          ),
          SafeArea(child: child),
        ],
      ),
    );
  }
}

class _PintorHorizonteAereo extends CustomPainter {
  final bool escuro;

  _PintorHorizonteAereo({required this.escuro});

  @override
  void paint(Canvas canvas, Size size) {
    if (escuro) {
      final estrelas = Paint()..color = Colors.white.withValues(alpha: 0.28);
      final coords = [
        Offset(size.width * 0.14, size.height * 0.14),
        Offset(size.width * 0.32, size.height * 0.09),
        Offset(size.width * 0.68, size.height * 0.12),
        Offset(size.width * 0.85, size.height * 0.20),
        Offset(size.width * 0.22, size.height * 0.25),
        Offset(size.width * 0.76, size.height * 0.28),
      ];
      for (var i = 0; i < coords.length; i++) {
        canvas.drawCircle(coords[i], i.isEven ? 1.8 : 1.2, estrelas);
      }
    }

    final corNuvem = escuro
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.white.withValues(alpha: 0.58);

    final nuvemPaint = Paint()..color = corNuvem;

    for (var i = 0; i < 4; i++) {
      final cx = size.width * (0.18 + i * 0.22);
      final cy = size.height *
          (escuro ? 0.75 + (i % 2) * 0.05 : 0.70 + (i % 2) * 0.05);
      canvas.drawCircle(Offset(cx, cy), 34, nuvemPaint);
      canvas.drawCircle(Offset(cx + 24, cy + 4), 26, nuvemPaint);
      canvas.drawCircle(Offset(cx - 22, cy + 6), 22, nuvemPaint);
    }

    final silhuetaCidade = Paint()
      ..color = escuro
          ? const Color(0xFF040E20).withValues(alpha: 0.85)
          : const Color(0xFF2D5B9A).withValues(alpha: 0.22);

    final baseY = size.height * 0.90;
    final larguras = [26.0, 34.0, 22.0, 40.0, 28.0, 36.0, 24.0, 32.0];
    final alturas = [44.0, 68.0, 34.0, 86.0, 52.0, 76.0, 40.0, 62.0];
    var x = size.width * 0.06;

    for (var i = 0; i < larguras.length; i++) {
      final h = alturas[i];
      final w = larguras[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, baseY - h, w, h + size.height * 0.12),
          const Radius.circular(4),
        ),
        silhuetaCidade,
      );
      x += w + 8;
    }

    final trilhaVoo = Paint()
      ..color = escuro
          ? CoresGlobeex.azulCeu.withValues(alpha: 0.35)
          : CoresGlobeex.azulPrincipal.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final curva = Path()
      ..moveTo(size.width * 0.08, size.height * 0.80)
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 0.62,
        size.width * 0.88,
        size.height * 0.70,
      );
    canvas.drawPath(curva, trilhaVoo);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TelaAberturaGlobeex extends StatefulWidget {
  const TelaAberturaGlobeex({super.key});

  @override
  State<TelaAberturaGlobeex> createState() => _TelaAberturaGlobeexState();
}

class _TelaAberturaGlobeexState extends State<TelaAberturaGlobeex>
    with TickerProviderStateMixin {
  static const Duration duracaoTotal = Duration(seconds: 9);

  late final AnimationController _controladorOrbita;
  late final AnimationController _controladorPulso;
  Timer? _temporizador;
  double _progresso = 0.0;
  DateTime? _inicio;

  @override
  void initState() {
    super.initState();
    _controladorOrbita = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _controladorPulso = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _inicio = DateTime.now();
    _temporizador = Timer.periodic(const Duration(milliseconds: 60), (timer) {
      if (!mounted || _inicio == null) {
        timer.cancel();
        return;
      }
      final decorrido = DateTime.now().difference(_inicio!).inMilliseconds;
      final proximo = (decorrido / duracaoTotal.inMilliseconds).clamp(0.0, 1.0);
      setState(() {
        _progresso = proximo;
      });
      if (decorrido >= duracaoTotal.inMilliseconds) {
        timer.cancel();
        _irParaBoasVindas();
      }
    });
  }

  void _irParaBoasVindas() {
    if (!mounted) {
      return;
    }
    _temporizador?.cancel();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => const TelaBoasVindasGlobeex(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 450),
      ),
    );
  }

  String _etapaCarregamento(double p) {
    if (p < 0.35) {
      return 'Calibrando rotas globais...';
    }
    if (p < 0.72) {
      return 'Sincronizando rede aérea e expressa...';
    }
    return 'Preparando sua experiência GLOBEEX...';
  }

  @override
  void dispose() {
    _temporizador?.cancel();
    _controladorOrbita.dispose();
    _controladorPulso.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final percentual = (_progresso * 100).round();

    return Scaffold(
      body: CenarioAereoSuave(
        escuro: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: CoresGlobeex.ouroPremium.withValues(alpha: 0.45),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: CoresGlobeex.ouroPremium,
                          size: 13,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'GLOBEEX EXPRESS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _irParaBoasVindas,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white70,
                    ),
                    child: const Text(
                      'Pular',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LogoGlobeex(claro: true, tamanho: 70),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: 112,
                    height: 112,
                    child: AnimatedBuilder(
                      animation: Listenable.merge([
                        _controladorOrbita,
                        _controladorPulso,
                      ]),
                      builder: (context, _) {
                        return CustomPaint(
                          painter: _PintorCarregamentoPremium(
                            anguloOrbita:
                                _controladorOrbita.value * 2 * math.pi,
                            progresso: _progresso,
                            pulso: _controladorPulso.value,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 320),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _etapaCarregamento(_progresso),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: _progresso,
                            minHeight: 6,
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.12),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              CoresGlobeex.ouroPremium,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Inicializando serviços',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              '$percentual%',
                              style: const TextStyle(
                                color: CoresGlobeex.ouroPremium,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Text(
                'Logística nacional e internacional com precisão',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PintorCarregamentoPremium extends CustomPainter {
  final double anguloOrbita;
  final double progresso;
  final double pulso;

  _PintorCarregamentoPremium({
    required this.anguloOrbita,
    required this.progresso,
    required this.pulso,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centro = Offset(size.width / 2, size.height / 2);
    final raioExterno = (math.min(size.width, size.height) / 2) - 8;
    final raioInterno = raioExterno - 11;

    final halo = Paint()
      ..color = CoresGlobeex.azulCeu.withValues(alpha: 0.08 + pulso * 0.07)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(centro, raioExterno + 4, halo);

    final trilhaExterna = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    canvas.drawCircle(centro, raioExterno, trilhaExterna);

    final arcoProgresso = Paint()
      ..color = CoresGlobeex.ouroPremium
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.6;
    canvas.drawArc(
      Rect.fromCircle(center: centro, radius: raioExterno),
      -math.pi / 2,
      math.pi * 2 * progresso,
      false,
      arcoProgresso,
    );

    final arcoOrbital = Paint()
      ..color = CoresGlobeex.azulCeu
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.8;
    canvas.drawArc(
      Rect.fromCircle(center: centro, radius: raioInterno),
      anguloOrbita,
      math.pi * 0.75,
      false,
      arcoOrbital,
    );

    final pontoX = centro.dx + raioExterno * math.cos(anguloOrbita);
    final pontoY = centro.dy + raioExterno * math.sin(anguloOrbita);
    canvas.drawCircle(
      Offset(pontoX, pontoY),
      4.5,
      Paint()..color = Colors.white,
    );

    final iconPaint = Paint()..color = Colors.white;
    final aviaoPath = Path()
      ..moveTo(centro.dx + 10, centro.dy - 3)
      ..lineTo(centro.dx - 8, centro.dy + 3)
      ..lineTo(centro.dx - 2, centro.dy + 7)
      ..lineTo(centro.dx - 9, centro.dy + 11)
      ..lineTo(centro.dx + 8, centro.dy + 4)
      ..close();
    canvas.drawPath(aviaoPath, iconPaint);
  }

  @override
  bool shouldRepaint(covariant _PintorCarregamentoPremium oldDelegate) {
    return oldDelegate.anguloOrbita != anguloOrbita ||
        oldDelegate.progresso != progresso ||
        oldDelegate.pulso != pulso;
  }
}

class TelaBoasVindasGlobeex extends StatefulWidget {
  const TelaBoasVindasGlobeex({super.key});
  @override
  State<TelaBoasVindasGlobeex> createState() => _TelaBoasVindasGlobeexState();
}

class _TelaBoasVindasGlobeexState extends State<TelaBoasVindasGlobeex> {
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _mostrarSenha = false;
  @override
  void dispose() { _email.dispose(); _senha.dispose(); super.dispose(); }
  void _abrir(String nome, String email, String selo) {
    Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => AplicativoPrincipalGlobeex(nomeUsuario: nome, emailUsuario: email, telefoneUsuario: '', seloConta: selo)));
  }
  void _entrar({bool visitante = false}) {
    final email = _email.text.trim();
    if (!visitante && (email.isEmpty || !email.contains('@') || _senha.text.length < 6)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Informe um e-mail válido e uma senha com pelo menos 6 caracteres.')));
      return;
    }
    _abrir(visitante ? 'Visitante GLOBEEX' : email.split('@').first, visitante ? 'visitante@globeex.app' : email, visitante ? 'Acesso de visitante' : 'Conta GLOBEEX');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CenarioAereoSuave(escuro: false, child: SafeArea(child: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const LogoGlobeex(claro: false, tamanho: 52),
          const SizedBox(height: 16),
          Container(width: double.infinity, constraints: const BoxConstraints(maxWidth: 360),
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: CoresGlobeex.bordaAzul), boxShadow: [BoxShadow(color: CoresGlobeex.azulPrincipal.withValues(alpha: 0.10), blurRadius: 20, offset: const Offset(0, 7))]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('Bem-vindo de volta', style: TextStyle(color: CoresGlobeex.azulEscuro, fontSize: 20, fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              const Text('Entre para acompanhar suas entregas.', style: TextStyle(color: CoresGlobeex.textoCinza, fontSize: 12)),
              const SizedBox(height: 15),
              TextField(controller: _email, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next, decoration: InputDecoration(labelText: 'E-mail', prefixIcon: const Icon(Icons.mail_outline_rounded, size: 19), isDense: true, filled: true, fillColor: CoresGlobeex.fundoGelo, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), border: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: BorderSide.none))),
              const SizedBox(height: 10),
              TextField(controller: _senha, obscureText: !_mostrarSenha, textInputAction: TextInputAction.done, onSubmitted: (_) => _entrar(), decoration: InputDecoration(labelText: 'Senha', prefixIcon: const Icon(Icons.lock_outline_rounded, size: 19), suffixIcon: IconButton(visualDensity: VisualDensity.compact, onPressed: () => setState(() => _mostrarSenha = !_mostrarSenha), icon: Icon(_mostrarSenha ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 19)), isDense: true, filled: true, fillColor: CoresGlobeex.fundoGelo, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), border: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: BorderSide.none))),
              const SizedBox(height: 13),
              SizedBox(height: 44, child: ElevatedButton(onPressed: _entrar, style: ElevatedButton.styleFrom(backgroundColor: CoresGlobeex.azulPrincipal, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11))), child: const Text('Entrar', style: TextStyle(fontWeight: FontWeight.w800)))),
              TextButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => TelaCadastroGlobeex(aoConcluir: (nome, email) => _abrir(nome, email, 'Cadastro demonstrativo')))), child: const Text('Não tem conta? Criar cadastro', style: TextStyle(fontWeight: FontWeight.w800))),
              OutlinedButton.icon(onPressed: () => _entrar(visitante: true), icon: const Icon(Icons.person_outline_rounded, size: 18), label: const Text('Continuar como visitante'), style: OutlinedButton.styleFrom(foregroundColor: CoresGlobeex.azulEscuro, side: const BorderSide(color: CoresGlobeex.bordaAzul), padding: const EdgeInsets.symmetric(vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)))),
              const SizedBox(height: 7),
              const Text('Acesso demonstrativo: autenticação ainda não conectada a um serviço de contas.', textAlign: TextAlign.center, style: TextStyle(color: CoresGlobeex.textoCinza, fontSize: 9.5)),
            ]),
          ),
          const SizedBox(height: 13),
          const Text('GLOBEEX • Conectando o mundo com você', style: TextStyle(color: CoresGlobeex.azulMarinho, fontSize: 10.5, fontWeight: FontWeight.w600)),
        ]),
      )))),
    );
  }
}

class TelaCadastroGlobeex extends StatefulWidget {
  final void Function(String nome, String email) aoConcluir;
  const TelaCadastroGlobeex({super.key, required this.aoConcluir});
  @override
  State<TelaCadastroGlobeex> createState() => _TelaCadastroGlobeexState();
}

class _TelaCadastroGlobeexState extends State<TelaCadastroGlobeex> {
  final nome = TextEditingController();
  final email = TextEditingController();
  final senha = TextEditingController();
  final confirmar = TextEditingController();
  @override
  void dispose() { nome.dispose(); email.dispose(); senha.dispose(); confirmar.dispose(); super.dispose(); }
  void cadastrar() {
    if (nome.text.trim().length < 3 || !email.text.trim().contains('@') || senha.text.length < 6) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preencha nome, e-mail válido e senha com pelo menos 6 caracteres.'))); return; }
    if (senha.text != confirmar.text) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('As senhas não coincidem.'))); return; }
    widget.aoConcluir(nome.text.trim(), email.text.trim());
  }
  @override
  Widget build(BuildContext context) {
    InputDecoration campo(String label, IconData icon) => InputDecoration(labelText: label, prefixIcon: Icon(icon, size: 19), isDense: true, filled: true, fillColor: CoresGlobeex.fundoGelo, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12), border: OutlineInputBorder(borderRadius: BorderRadius.circular(11), borderSide: BorderSide.none));
    return Scaffold(backgroundColor: CoresGlobeex.fundoGelo, appBar: AppBar(title: const Text('Criar cadastro')), body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(18), child: Container(constraints: const BoxConstraints(maxWidth: 410), padding: const EdgeInsets.all(19), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: CoresGlobeex.bordaAzul)), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Icon(Icons.public_rounded, size: 40, color: CoresGlobeex.azulPrincipal),
      const SizedBox(height: 8),
      const Text('Faça parte da GLOBEEX', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: CoresGlobeex.azulEscuro)),
      const SizedBox(height: 16),
      TextField(controller: nome, textCapitalization: TextCapitalization.words, decoration: campo('Nome completo', Icons.person_outline_rounded)),
      const SizedBox(height: 10),
      TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: campo('E-mail', Icons.mail_outline_rounded)),
      const SizedBox(height: 10),
      TextField(controller: senha, obscureText: true, decoration: campo('Senha (mínimo 6 caracteres)', Icons.lock_outline_rounded)),
      const SizedBox(height: 10),
      TextField(controller: confirmar, obscureText: true, textInputAction: TextInputAction.done, onSubmitted: (_) => cadastrar(), decoration: campo('Confirmar senha', Icons.lock_reset_rounded)),
      const SizedBox(height: 16),
      SizedBox(height: 46, child: ElevatedButton(onPressed: cadastrar, style: ElevatedButton.styleFrom(backgroundColor: CoresGlobeex.azulPrincipal, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11))), child: const Text('Criar minha conta', style: TextStyle(fontWeight: FontWeight.w800)))),
      const SizedBox(height: 9),
      const Text('Cadastro demonstrativo: os dados ainda não são gravados em um serviço de autenticação.', textAlign: TextAlign.center, style: TextStyle(color: CoresGlobeex.textoCinza, fontSize: 9.5)),
    ]))))));
  }
}
class AplicativoPrincipalGlobeex extends StatefulWidget {
  final String nomeUsuario;
  final String emailUsuario;
  final String telefoneUsuario;
  final String seloConta;

  const AplicativoPrincipalGlobeex({
    super.key,
    required this.nomeUsuario,
    required this.emailUsuario,
    required this.telefoneUsuario,
    required this.seloConta,
  });

  @override
  State<AplicativoPrincipalGlobeex> createState() =>
      _AplicativoPrincipalGlobeexState();
}

class _AplicativoPrincipalGlobeexState
    extends State<AplicativoPrincipalGlobeex> {
  int _abaAtual = 0;
  String _codigoRastreioAtivo = '#GX78452';
  String _filtroHistorico = 'Todos';

  late String _nomeUsuario;
  late String _emailUsuario;
  late String _telefoneUsuario;
  double _saldoCarteira = 340.00;
  String _metodoPagamentoPadrao = 'Pix';

  final List<String> _enderecosSalvos = [
    'Av. Eduardo Ribeiro, 520 • Centro, Manaus - AM',
    'Av. Paulista, 1578 • Bela Vista, São Paulo - SP',
  ];

  final List<MovimentacaoCarteira> _movimentacoes = [
    const MovimentacaoCarteira(
      id: 'MOV-001',
      titulo: 'Recarga de saldo',
      nomeOrigem: 'Larissa Fernandes',
      metodo: 'Pix instantâneo',
      valorBrl: 340.00,
      entrada: true,
      dataTexto: 'Hoje • 08:30',
      observacao: 'Crédito confirmado na carteira GLOBEEX',
    ),
  ];

  final List<PedidoGlobeex> _pedidos = [
    PedidoGlobeex(
      codigo: '#GX78452',
      titulo: 'Encomenda expressa',
      modalidade: ModalidadeTransporte.carro,
      escopo: EscopoEntrega.nacional,
      origem: 'Manaus - AM',
      destino: 'São Paulo - SP',
      pesoKg: 2.0,
      valorBrl: 22.50,
      chegadaPrevista: '14 min',
      distanciaTexto: '12,8 km',
      horarioRegistro: 'Hoje • 14:32',
      formaPagamento: 'Pix',
      status: StatusEncomenda.emAndamento,
      etapas: const [
        EtapaRota(
          titulo: 'Pedido confirmado',
          horario: '09:42',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Em rota de entrega',
          horario: '09:50',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Chegada ao destino',
          horario: '—',
          concluida: false,
        ),
      ],
    ),
    PedidoGlobeex(
      codigo: '#GX78451',
      titulo: 'Pacote regional',
      modalidade: ModalidadeTransporte.carro,
      escopo: EscopoEntrega.nacional,
      origem: 'Manaus - AM',
      destino: 'Belém - PA',
      pesoKg: 3.5,
      valorBrl: 48.00,
      chegadaPrevista: 'Hoje',
      distanciaTexto: '35,0 km',
      horarioRegistro: 'Hoje • 11:20',
      formaPagamento: 'Cartão de Crédito',
      status: StatusEncomenda.emAndamento,
      etapas: const [
        EtapaRota(
          titulo: 'Pedido confirmado',
          horario: '08:10',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Em rota de entrega',
          horario: '11:20',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Chegada ao destino',
          horario: '—',
          concluida: false,
        ),
      ],
    ),
    PedidoGlobeex(
      codigo: '#GX78450',
      titulo: 'Carga aérea',
      modalidade: ModalidadeTransporte.aviao,
      escopo: EscopoEntrega.internacional,
      origem: 'São Paulo - SP',
      destino: 'Lisboa - Portugal',
      pesoKg: 5.0,
      valorBrl: 389.90,
      chegadaPrevista: 'Entregue',
      distanciaTexto: 'Rota aérea internacional',
      horarioRegistro: 'Ontem • 18:45',
      formaPagamento: 'Pix',
      status: StatusEncomenda.entregue,
      etapas: const [
        EtapaRota(
          titulo: 'Pedido confirmado',
          horario: 'Ontem • 09:00',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Em rota de entrega',
          horario: 'Ontem • 14:20',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Chegada ao destino',
          horario: 'Ontem • 18:45',
          concluida: true,
        ),
      ],
    ),
    PedidoGlobeex(
      codigo: '#GX78449',
      titulo: 'Entrega urbana',
      modalidade: ModalidadeTransporte.moto,
      escopo: EscopoEntrega.nacional,
      origem: 'Curitiba - PR',
      destino: 'Florianópolis - SC',
      pesoKg: 1.2,
      valorBrl: 19.90,
      chegadaPrevista: 'Entregue',
      distanciaTexto: '9,4 km',
      horarioRegistro: 'Ontem • 16:10',
      formaPagamento: 'Cartão de Débito',
      status: StatusEncomenda.entregue,
      etapas: const [
        EtapaRota(
          titulo: 'Pedido confirmado',
          horario: 'Ontem • 14:50',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Em rota de entrega',
          horario: 'Ontem • 15:25',
          concluida: true,
        ),
        EtapaRota(
          titulo: 'Chegada ao destino',
          horario: 'Ontem • 16:10',
          concluida: true,
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _nomeUsuario = widget.nomeUsuario;
    _emailUsuario = widget.emailUsuario;
    _telefoneUsuario = widget.telefoneUsuario;
  }

  void _adicionarSaldoCarteira({
    required double valor,
    required String nomeTitular,
    required String metodo,
    required String observacao,
  }) {
    if (valor <= 0) {
      return;
    }
    final nomeFinal =
        nomeTitular.trim().isEmpty ? _nomeUsuario : nomeTitular.trim();
    setState(() {
      _saldoCarteira += valor;
      _metodoPagamentoPadrao = metodo;
      _movimentacoes.insert(
        0,
        MovimentacaoCarteira(
          id: 'MOV-${DateTime.now().millisecondsSinceEpoch % 10000}',
          titulo: 'Recarga de saldo',
          nomeOrigem: nomeFinal,
          metodo: metodo,
          valorBrl: valor,
          entrada: true,
          dataTexto: 'Hoje • Agora',
          observacao: observacao.trim().isEmpty
              ? 'Adicionado na carteira GLOBEEX'
              : observacao.trim(),
        ),
      );
    });
  }

  void _abrirSolicitarEntrega({
    ModalidadeTransporte modalidadeInicial = ModalidadeTransporte.moto,
    EscopoEntrega escopoInicial = EscopoEntrega.nacional,
  }) {
    final modalidadeEfetiva = escopoInicial == EscopoEntrega.internacional
        ? ModalidadeTransporte.aviao
        : modalidadeInicial;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaSolicitarEntregaGlobeex(
          modalidadeInicial: modalidadeEfetiva,
          escopoInicial: escopoInicial,
          metodoPagamentoInicial: _metodoPagamentoPadrao,
          aoConcluirPedido: (novoPedido) {
            setState(() {
              _pedidos.insert(0, novoPedido);
              _codigoRastreioAtivo = novoPedido.codigo;
              _filtroHistorico = 'Todos';
              _metodoPagamentoPadrao = novoPedido.formaPagamento;
              _movimentacoes.insert(
                0,
                MovimentacaoCarteira(
                  id: 'MOV-${DateTime.now().millisecondsSinceEpoch % 10000}',
                  titulo: 'Envio ${novoPedido.codigo}',
                  nomeOrigem: _nomeUsuario,
                  metodo: novoPedido.formaPagamento,
                  valorBrl: novoPedido.valorBrl,
                  entrada: false,
                  dataTexto: 'Hoje • Agora',
                  observacao:
                      '${novoPedido.modalidade.rotulo} • ${novoPedido.origem} → ${novoPedido.destino}',
                ),
              );
              _abaAtual = 1;
            });
          },
          aoVoltarInicio: () => setState(() => _abaAtual = 0),
        ),
      ),
    );
  }

  void _abrirAcompanhamento([String? codigo]) {
    if (codigo != null && codigo.trim().isNotEmpty) {
      _codigoRastreioAtivo = codigo.trim();
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaAcompanhamentoGlobeex(
          codigoInicial: _codigoRastreioAtivo,
          pedidos: _pedidos,
        ),
      ),
    );
  }

  void _abrirCalculadoraFrete({
    EscopoEntrega escopoInicial = EscopoEntrega.nacional,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaCalculadoraFreteGlobeex(
          escopoInicial: escopoInicial,
          aoProsseguirEntrega: (escopo, origem, destino, peso, valor) {
            _abrirSolicitarEntrega(
              modalidadeInicial: escopo == EscopoEntrega.internacional
                  ? ModalidadeTransporte.aviao
                  : ModalidadeTransporte.carro,
              escopoInicial: escopo,
            );
          },
        ),
      ),
    );
  }

  void _abrirPassagensOnibus() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const TelaPassagensOnibusGlobeex(),
      ),
    );
  }

  void _abrirCentralAjuda() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const TelaCentralAjudaGlobeex(),
      ),
    );
  }

  void _abrirDadosPessoais() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaDadosPessoaisGlobeex(
          nomeInicial: _nomeUsuario,
          emailInicial: _emailUsuario,
          telefoneInicial: _telefoneUsuario,
          aoSalvar: (novoNome, novoEmail, novoTelefone) {
            setState(() {
              _nomeUsuario = novoNome;
              _emailUsuario = novoEmail;
              _telefoneUsuario = novoTelefone;
            });
          },
        ),
      ),
    );
  }

  void _abrirEnderecos() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaEnderecosGlobeex(
          enderecos: _enderecosSalvos,
          aoAdicionar: (endereco) {
            setState(() {
              _enderecosSalvos.add(endereco);
            });
          },
          aoRemover: (index) {
            setState(() {
              _enderecosSalvos.removeAt(index);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final telas = [
      AbaInicioGlobeex(
        nomeUsuario: _nomeUsuario,
        pedidos: _pedidos,
        aoSelecionarModalidade: (mod) =>
            _abrirSolicitarEntrega(modalidadeInicial: mod),
        aoAbrirInternacional: () => _abrirSolicitarEntrega(
          modalidadeInicial: ModalidadeTransporte.aviao,
          escopoInicial: EscopoEntrega.internacional,
        ),
        aoAbrirCalculadora: () => _abrirCalculadoraFrete(),
        aoAcompanharPedido: (codigo) => _abrirAcompanhamento(codigo),
        aoVerTodasEntregas: () => setState(() => _abaAtual = 1),
        aoAbrirPerfil: () => setState(() => _abaAtual = 3),
        aoAbrirCarteira: () => setState(() => _abaAtual = 2),
        aoAbrirPassagens: _abrirPassagensOnibus,
      ),
      AbaHistoricoEntregasGlobeex(
        pedidos: _pedidos,
        filtroInicial: _filtroHistorico,
        aoAcompanhar: (codigo) => _abrirAcompanhamento(codigo),
        aoNovoPedido: () => _abrirSolicitarEntrega(),
      ),
      AbaCarteiraGlobeex(
        nomeUsuario: _nomeUsuario,
        saldoBrl: _saldoCarteira,
        metodoPadrao: _metodoPagamentoPadrao,
        movimentacoes: _movimentacoes,
        aoAdicionarSaldo: _adicionarSaldoCarteira,
        aoAlterarMetodo: (metodo) =>
            setState(() => _metodoPagamentoPadrao = metodo),
        aoAbrirCalculadora: () => _abrirCalculadoraFrete(),
        aoAbrirSolicitar: () => _abrirSolicitarEntrega(),
      ),
      AbaMeuPerfilGlobeex(
        nomeUsuario: _nomeUsuario,
        emailUsuario: _emailUsuario,
        telefoneUsuario: _telefoneUsuario,
        seloConta: widget.seloConta,
        metodoPagamentoPadrao: _metodoPagamentoPadrao,
        quantidadeEnderecos: _enderecosSalvos.length,
        aoEditarDados: _abrirDadosPessoais,
        aoIrParaPedidos: () => setState(() => _abaAtual = 1),
        aoIrParaCarteira: () => setState(() => _abaAtual = 2),
        aoAbrirEnderecos: _abrirEnderecos,
        aoAbrirAjuda: _abrirCentralAjuda,
        aoSairParaLogin: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => const TelaBoasVindasGlobeex(),
            ),
          );
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: KeyedSubtree(
            key: ValueKey<int>(_abaAtual),
            child: telas[_abaAtual],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(top: BorderSide(color: CoresGlobeex.bordaAzul)),
          boxShadow: [
            BoxShadow(
              color: CoresGlobeex.azulEscuro.withValues(alpha: 0.05),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _abaAtual,
          backgroundColor: Colors.white,
          indicatorColor: CoresGlobeex.azulSuave,
          onDestinationSelected: (idx) => setState(() => _abaAtual = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(
                Icons.home_rounded,
                color: CoresGlobeex.azulPrincipal,
              ),
              label: 'Início',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(
                Icons.inventory_2_rounded,
                color: CoresGlobeex.azulPrincipal,
              ),
              label: 'Entregas',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: Icon(
                Icons.account_balance_wallet_rounded,
                color: CoresGlobeex.azulPrincipal,
              ),
              label: 'Atividade',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(
                Icons.person_rounded,
                color: CoresGlobeex.azulPrincipal,
              ),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }
}

class AbaInicioGlobeex extends StatefulWidget {
  final String nomeUsuario;
  final List<PedidoGlobeex> pedidos;
  final ValueChanged<ModalidadeTransporte> aoSelecionarModalidade;
  final VoidCallback aoAbrirInternacional;
  final VoidCallback aoAbrirCalculadora;
  final ValueChanged<String> aoAcompanharPedido;
  final VoidCallback aoVerTodasEntregas;
  final VoidCallback aoAbrirPerfil;
  final VoidCallback aoAbrirCarteira;
  final VoidCallback aoAbrirPassagens;

  const AbaInicioGlobeex({
    super.key,
    required this.nomeUsuario,
    required this.pedidos,
    required this.aoSelecionarModalidade,
    required this.aoAbrirInternacional,
    required this.aoAbrirCalculadora,
    required this.aoAcompanharPedido,
    required this.aoVerTodasEntregas,
    required this.aoAbrirPerfil,
    required this.aoAbrirCarteira,
    required this.aoAbrirPassagens,
  });

  @override
  State<AbaInicioGlobeex> createState() => _AbaInicioGlobeexState();
}

class _AbaInicioGlobeexState extends State<AbaInicioGlobeex> {
  late final PageController _bannerController;
  Timer? _bannerTimer;
  int _indiceBanner = 0;

  @override
  void initState() {
    super.initState();
    _bannerController = PageController(viewportFraction: 0.94);
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_bannerController.hasClients) {
        return;
      }
      final proximo = (_indiceBanner + 1) % 3;
      _bannerController.animateToPage(
        proximo,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primeiroNome = widget.nomeUsuario.split(' ').first;
    final emAndamento = widget.pedidos
        .where((p) => p.status == StatusEncomenda.emAndamento)
        .toList();
    final destaque =
        emAndamento.isNotEmpty ? emAndamento.first : widget.pedidos.first;

    final banners = [
      (
        'ENVIO GLOBAL',
        'Entrega internacional sem fronteiras!',
        'Exclusivamente via aérea • Brasil → Mundo',
        'Solicitar aéreo',
        Icons.flight_takeoff_rounded,
        const [Color(0xFF072356), Color(0xFF1355C2), Color(0xFF2B84FF)],
        widget.aoAbrirInternacional,
      ),
      (
        'VANTAGEM GLOBEEX',
        'Condições especiais para envios nacionais',
        'Tarifas para moto, carro e entregas aéreas',
        'Calcular frete',
        Icons.local_offer_rounded,
        const [Color(0xFF0A2C6B), Color(0xFF1A66E0), Color(0xFF4CA1FF)],
        widget.aoAbrirCalculadora,
      ),
      (
        'CARTEIRA DIGITAL',
        'Recarregue com Pix e acompanhe seu extrato',
        'Saldo instantâneo para agilizar suas entregas',
        'Abrir carteira',
        Icons.account_balance_wallet_rounded,
        const [Color(0xFF08204A), Color(0xFF0F4C9C), Color(0xFF2475DB)],
        widget.aoAbrirCarteira,
      ),
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF06347D),
                Color(0xFF0878E8),
                Color(0xFF56B4FF),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.white),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.public_rounded, size: 15, color: CoresGlobeex.azulPrincipal),
                        SizedBox(width: 5),
                        Text(
                          'BRASIL + MUNDO',
                          style: TextStyle(
                            color: CoresGlobeex.azulMarinho,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'GLOBEEX',
                    style: TextStyle(
                      color: CoresGlobeex.azulEscuro,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                      fontSize: 15,
                    ),
                  ),
                  InkWell(
                    onTap: widget.aoAbrirPerfil,
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.8),
                          width: 1.5,
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 17,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person_rounded,
                          color: CoresGlobeex.azulPrincipal,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Olá, $primeiroNome!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'Para onde vamos hoje?',
                style: TextStyle(
                  color: Color(0xFFE7F3FF),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              InkWell(
                onTap: widget.aoAbrirCalculadora,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: CoresGlobeex.bordaAzul),
                    boxShadow: [
                      BoxShadow(
                        color:
                            CoresGlobeex.azulPrincipal.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.search_rounded,
                        color: CoresGlobeex.azulPrincipal,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Buscar destinos ou simular frete...',
                          style: TextStyle(
                            color: CoresGlobeex.textoCinza,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.tune_rounded,
                        color: CoresGlobeex.azulPrincipal,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: _AtalhoModalidade(
                  icone: Icons.two_wheeler_rounded,
                  rotulo: 'Moto',
                  aoTocar: () =>
                      widget.aoSelecionarModalidade(ModalidadeTransporte.moto),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _AtalhoModalidade(
                  icone: Icons.directions_car_rounded,
                  rotulo: 'Carro',
                  aoTocar: () =>
                      widget.aoSelecionarModalidade(ModalidadeTransporte.carro),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _AtalhoModalidade(
                  icone: Icons.flight_rounded,
                  rotulo: 'Avião',
                  aoTocar: () =>
                      widget.aoSelecionarModalidade(ModalidadeTransporte.aviao),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: InkWell(
            onTap: widget.aoAbrirPassagens,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: CoresGlobeex.bordaAzul),
                boxShadow: [
                  BoxShadow(
                    color: CoresGlobeex.azulPrincipal.withValues(alpha: 0.06),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: CoresGlobeex.azulSuave,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.directions_bus_rounded,
                      color: CoresGlobeex.azulPrincipal,
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Passagens de ônibus',
                          style: TextStyle(
                            color: CoresGlobeex.azulEscuro,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Pesquise viagens para todo o Brasil',
                          style: TextStyle(
                            color: CoresGlobeex.textoCinza,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded,
                      color: CoresGlobeex.azulPrincipal, size: 16),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 168,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: banners.length,
            onPageChanged: (idx) => setState(() => _indiceBanner = idx),
            itemBuilder: (context, idx) {
              final item = banners[idx];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: item.$6,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: item.$6.first.withValues(alpha: 0.25),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                item.$1,
                                style: const TextStyle(
                                  color: CoresGlobeex.ouroPremium,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            Text(
                              item.$2,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16.5,
                                fontWeight: FontWeight.w900,
                                height: 1.18,
                              ),
                            ),
                            Text(
                              item.$3,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(
                              height: 32,
                              child: ElevatedButton(
                                onPressed: item.$7,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: CoresGlobeex.azulEscuro,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  item.$4,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Icon(
                          item.$5,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(banners.length, (idx) {
            final ativo = _indiceBanner == idx;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: ativo ? 22 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: ativo
                    ? CoresGlobeex.azulPrincipal
                    : CoresGlobeex.bordaAzul,
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Em andamento',
                style: TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton(
                onPressed: widget.aoVerTodasEntregas,
                child: const Text('Ver todos >'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: CoresGlobeex.bordaAzul),
              boxShadow: [
                BoxShadow(
                  color: CoresGlobeex.azulEscuro.withValues(alpha: 0.04),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ListTile(
              onTap: () => widget.aoAcompanharPedido(destaque.codigo),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: CoresGlobeex.azulSuave,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _iconeModalidade(destaque.modalidade),
                  color: CoresGlobeex.azulPrincipal,
                ),
              ),
              title: Text(
                '${destaque.codigo} • ${destaque.destino}',
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontWeight: FontWeight.w900,
                ),
              ),
              subtitle: Text(
                '${destaque.status.rotulo} • Previsão: ${destaque.chegadaPrevista}',
                style: const TextStyle(
                  color: CoresGlobeex.azulPrincipal,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: CoresGlobeex.azulEscuro,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Explore a GLOBEEX', style: TextStyle(color: CoresGlobeex.azulEscuro, fontSize: 16, fontWeight: FontWeight.w900)),
              TextButton(onPressed: widget.aoAbrirCalculadora, child: const Text('Simular envio')),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
          child: Row(
            children: [
              Expanded(child: _CartaoExplorarGlobeex(
                icone: Icons.calculate_rounded,
                titulo: 'Calcular frete',
                descricao: 'Veja opções e valores',
                cor: Color(0xFFE7F1FF),
                aoTocar: widget.aoAbrirCalculadora,
              )),
              const SizedBox(width: 10),
              Expanded(child: _CartaoExplorarGlobeex(
                icone: Icons.public_rounded,
                titulo: 'Envio global',
                descricao: 'Brasil e exterior',
                cor: Color(0xFFE5F7FF),
                aoTocar: widget.aoAbrirInternacional,
              )),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: CoresGlobeex.bordaAzul),
            ),
            child: Row(
              children: [
                const Icon(Icons.support_agent_rounded, color: CoresGlobeex.azulPrincipal, size: 30),
                const SizedBox(width: 12),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Precisa de ajuda?', style: TextStyle(color: CoresGlobeex.azulEscuro, fontWeight: FontWeight.w900, fontSize: 13)),
                    SizedBox(height: 3),
                    Text('Nossa central está aqui para orientar você.', style: TextStyle(color: CoresGlobeex.textoCinza, fontSize: 10.5)),
                  ],
                )),
                IconButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TelaCentralAjudaGlobeex())),
                  icon: const Icon(Icons.arrow_forward_rounded, color: CoresGlobeex.azulPrincipal),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CartaoExplorarGlobeex extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String descricao;
  final Color cor;
  final VoidCallback aoTocar;
  const _CartaoExplorarGlobeex({required this.icone, required this.titulo, required this.descricao, required this.cor, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: aoTocar,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(17), border: Border.all(color: CoresGlobeex.bordaAzul)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 40, height: 40, decoration: BoxDecoration(color: cor, borderRadius: BorderRadius.circular(12)), child: Icon(icone, color: CoresGlobeex.azulPrincipal)),
            const SizedBox(height: 11),
            Text(titulo, style: const TextStyle(color: CoresGlobeex.azulEscuro, fontWeight: FontWeight.w900, fontSize: 12)),
            const SizedBox(height: 4),
            Text(descricao, style: const TextStyle(color: CoresGlobeex.textoCinza, fontSize: 10)),
          ]),
        ),
      ),
    );
  }
}

class _AtalhoModalidade extends StatelessWidget {
  final IconData icone;
  final String rotulo;
  final VoidCallback aoTocar;

  const _AtalhoModalidade({
    required this.icone,
    required this.rotulo,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: CoresGlobeex.bordaAzul),
        boxShadow: [
          BoxShadow(
            color: CoresGlobeex.azulEscuro.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: aoTocar,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 4),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: CoresGlobeex.azulSuave,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icone,
                  color: CoresGlobeex.azulPrincipal,
                  size: 22,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                rotulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TelaSolicitarEntregaGlobeex extends StatefulWidget {
  final ModalidadeTransporte modalidadeInicial;
  final EscopoEntrega escopoInicial;
  final String metodoPagamentoInicial;
  final ValueChanged<PedidoGlobeex> aoConcluirPedido;
  final VoidCallback aoVoltarInicio;

  const TelaSolicitarEntregaGlobeex({
    super.key,
    required this.modalidadeInicial,
    required this.escopoInicial,
    required this.metodoPagamentoInicial,
    required this.aoConcluirPedido,
    required this.aoVoltarInicio,
  });

  @override
  State<TelaSolicitarEntregaGlobeex> createState() =>
      _TelaSolicitarEntregaGlobeexState();
}

class _TelaSolicitarEntregaGlobeexState
    extends State<TelaSolicitarEntregaGlobeex> {
  late EscopoEntrega _escopo;
  late ModalidadeTransporte _modalidade;
  final _origemCtrl = TextEditingController(text: 'Manaus - AM');
  final _destinoCtrl = TextEditingController(text: 'São Paulo - SP');
  double _pesoKg = 2.0;

  @override
  void initState() {
    super.initState();
    _escopo = widget.escopoInicial;
    _modalidade = _escopo == EscopoEntrega.internacional
        ? ModalidadeTransporte.aviao
        : widget.modalidadeInicial;
    if (_escopo == EscopoEntrega.internacional &&
        _destinoCtrl.text.trim() == 'São Paulo - SP') {
      _destinoCtrl.text = 'Lisboa - Portugal';
    }
  }

  @override
  void dispose() {
    _origemCtrl.dispose();
    _destinoCtrl.dispose();
    super.dispose();
  }

  List<ModalidadeTransporte> get _modalidadesDisponiveis {
    if (_escopo == EscopoEntrega.internacional) {
      return const [ModalidadeTransporte.aviao];
    }
    return ModalidadeTransporte.values;
  }

  void _selecionarEscopo(EscopoEntrega novoEscopo) {
    setState(() {
      _escopo = novoEscopo;
      if (_escopo == EscopoEntrega.internacional) {
        _modalidade = ModalidadeTransporte.aviao;
        if (_destinoCtrl.text.trim() == 'São Paulo - SP') {
          _destinoCtrl.text = 'Lisboa - Portugal';
        }
      } else if (_destinoCtrl.text.trim() == 'Lisboa - Portugal') {
        _destinoCtrl.text = 'São Paulo - SP';
      }
    });
  }

  double _valorCalculado() {
    final fatorEscopo = _escopo == EscopoEntrega.internacional ? 2.4 : 1.0;
    return (_modalidade.precoBase + (_pesoKg * 4.5)) * fatorEscopo;
  }

  void _abrirPagamento() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TelaPagamentoGlobeex(
          valorBrl: _valorCalculado(),
          metodoInicial: widget.metodoPagamentoInicial,
          aoConfirmarPagamento: (metodoPagamento) {
            final codigo =
                '#GX${(DateTime.now().millisecondsSinceEpoch % 89999) + 10000}';
            final origem = _origemCtrl.text.trim().isEmpty
                ? 'Origem não informada'
                : _origemCtrl.text.trim();
            final destino = _destinoCtrl.text.trim().isEmpty
                ? 'Destino não informado'
                : _destinoCtrl.text.trim();

            final pedido = PedidoGlobeex(
              codigo: codigo,
              titulo: 'Entrega ${_modalidade.rotulo}',
              modalidade: _modalidade,
              escopo: _escopo,
              origem: origem,
              destino: destino,
              pesoKg: _pesoKg,
              valorBrl: _valorCalculado(),
              chegadaPrevista: _escopo == EscopoEntrega.internacional
                  ? '3 a 5 dias úteis'
                  : '14 min',
              distanciaTexto: _escopo == EscopoEntrega.internacional
                  ? 'Rota aérea internacional'
                  : '12,8 km',
              horarioRegistro: 'Hoje • Agora',
              formaPagamento: metodoPagamento,
              status: StatusEncomenda.emAndamento,
              etapas: const [
                EtapaRota(
                  titulo: 'Pedido confirmado',
                  horario: 'Agora',
                  concluida: true,
                ),
                EtapaRota(
                  titulo: 'Em rota de entrega',
                  horario: 'Em breve',
                  concluida: false,
                ),
                EtapaRota(
                  titulo: 'Chegada ao destino',
                  horario: '—',
                  concluida: false,
                ),
              ],
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => TelaConfirmacaoPedidoGlobeex(
                  codigoPedido: codigo,
                  aoVerMeusPedidos: () {
                    Navigator.of(context).pop();
                    widget.aoConcluirPedido(pedido);
                  },
                  aoVoltarInicio: () {
                    Navigator.of(context).pop();
                    widget.aoVoltarInicio();
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final modalidades = _modalidadesDisponiveis;

    return Scaffold(
      appBar: AppBar(title: const Text('Solicitar Entrega')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: EscopoEntrega.values.map((item) {
              final selecionado = _escopo == item;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: item == EscopoEntrega.nacional ? 6 : 0,
                    left: item == EscopoEntrega.internacional ? 6 : 0,
                  ),
                  child: InkWell(
                    onTap: () => _selecionarEscopo(item),
                    borderRadius: BorderRadius.circular(14),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: selecionado
                            ? CoresGlobeex.azulPrincipal
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selecionado
                              ? CoresGlobeex.azulPrincipal
                              : CoresGlobeex.bordaAzul,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        item.rotulo,
                        style: TextStyle(
                          color: selecionado
                              ? Colors.white
                              : CoresGlobeex.azulEscuro,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _origemCtrl,
            decoration: const InputDecoration(
              labelText: 'Origem',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _destinoCtrl,
            decoration: const InputDecoration(
              labelText: 'Destino',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  const Text(
                    'Peso:',
                    style: TextStyle(
                      color: CoresGlobeex.azulEscuro,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: _pesoKg,
                      min: 0.5,
                      max: 25.0,
                      divisions: 49,
                      onChanged: (v) => setState(() => _pesoKg = v),
                    ),
                  ),
                  Text(
                    '${_pesoKg.toStringAsFixed(1)} kg',
                    style: const TextStyle(
                      color: CoresGlobeex.azulPrincipal,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            _escopo == EscopoEntrega.internacional
                ? 'Modalidade internacional disponível'
                : 'Escolha a modalidade',
            style: const TextStyle(
              color: CoresGlobeex.azulEscuro,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (_escopo == EscopoEntrega.internacional) ...[
            const SizedBox(height: 6),
            const Text(
              'Envios internacionais operam exclusivamente via avião.',
              style: TextStyle(
                color: CoresGlobeex.textoCinza,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 10),
          ...modalidades.map((mod) {
            final selecionada = _modalidade == mod;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                  color: selecionada
                      ? CoresGlobeex.azulPrincipal
                      : CoresGlobeex.bordaAzul,
                  width: selecionada ? 1.8 : 1.0,
                ),
              ),
              child: ListTile(
                onTap: () => setState(() => _modalidade = mod),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: CoresGlobeex.azulSuave,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _iconeModalidade(mod),
                    color: CoresGlobeex.azulPrincipal,
                  ),
                ),
                title: Text(
                  mod.rotulo,
                  style: const TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  '${mod.descricao}\n${mod.precoBaseTexto}',
                  style: const TextStyle(fontSize: 12),
                ),
                isThreeLine: true,
                trailing: Icon(
                  selecionada
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selecionada
                      ? CoresGlobeex.azulPrincipal
                      : CoresGlobeex.textoCinza,
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _abrirPagamento,
              style: ElevatedButton.styleFrom(
                backgroundColor: CoresGlobeex.azulPrincipal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(
                'Continuar • R\$ ${_valorCalculado().toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaPagamentoGlobeex extends StatefulWidget {
  final double valorBrl;
  final String metodoInicial;
  final ValueChanged<String> aoConfirmarPagamento;

  const TelaPagamentoGlobeex({
    super.key,
    required this.valorBrl,
    required this.metodoInicial,
    required this.aoConfirmarPagamento,
  });

  @override
  State<TelaPagamentoGlobeex> createState() => _TelaPagamentoGlobeexState();
}

class _TelaPagamentoGlobeexState extends State<TelaPagamentoGlobeex> {
  late String _metodoSelecionado;

  @override
  void initState() {
    super.initState();
    _metodoSelecionado = widget.metodoInicial;
  }

  @override
  Widget build(BuildContext context) {
    final opcoes = <(String, String, IconData)>[
      ('Pix', 'Pagamento instantâneo', Icons.pix_rounded),
      (
        'Cartão de Crédito',
        'Visa, Mastercard e outros',
        Icons.credit_card_rounded,
      ),
      ('Cartão de Débito', 'Débito à vista', Icons.payment_rounded),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escolha o método',
              style: TextStyle(
                color: CoresGlobeex.azulEscuro,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            ...opcoes.map((op) {
              final ativo = _metodoSelecionado == op.$1;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: ativo
                        ? CoresGlobeex.azulPrincipal
                        : CoresGlobeex.bordaAzul,
                    width: ativo ? 1.8 : 1.0,
                  ),
                ),
                child: ListTile(
                  onTap: () => setState(() => _metodoSelecionado = op.$1),
                  leading: Icon(op.$3, color: CoresGlobeex.azulPrincipal),
                  title: Text(
                    op.$1,
                    style: const TextStyle(
                      color: CoresGlobeex.azulEscuro,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  subtitle: Text(op.$2),
                  trailing: Icon(
                    ativo
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: ativo
                        ? CoresGlobeex.azulPrincipal
                        : CoresGlobeex.textoCinza,
                  ),
                ),
              );
            }),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      color: CoresGlobeex.azulPrincipal,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Pagamento seguro',
                            style: TextStyle(
                              color: CoresGlobeex.azulEscuro,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Seus dados protegidos • Valor: R\$ ${widget.valorBrl.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: CoresGlobeex.textoCinza,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => widget.aoConfirmarPagamento(_metodoSelecionado),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CoresGlobeex.azulPrincipal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Confirmar Pagamento',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaConfirmacaoPedidoGlobeex extends StatelessWidget {
  final String codigoPedido;
  final VoidCallback aoVerMeusPedidos;
  final VoidCallback aoVoltarInicio;

  const TelaConfirmacaoPedidoGlobeex({
    super.key,
    required this.codigoPedido,
    required this.aoVerMeusPedidos,
    required this.aoVoltarInicio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CenarioAereoSuave(
        escuro: false,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: const BoxDecoration(
                  color: CoresGlobeex.azulPrincipal,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 44,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Entrega solicitada\ncom sucesso!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Código $codigoPedido • Acompanhe sua entrega pelo painel de rotas.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: CoresGlobeex.azulMarinho,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: aoVerMeusPedidos,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CoresGlobeex.azulPrincipal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Ver meus pedidos',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: aoVoltarInicio,
                child: const Text(
                  'Voltar para o início',
                  style: TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TelaAcompanhamentoGlobeex extends StatefulWidget {
  final String codigoInicial;
  final List<PedidoGlobeex> pedidos;

  const TelaAcompanhamentoGlobeex({
    super.key,
    required this.codigoInicial,
    required this.pedidos,
  });

  @override
  State<TelaAcompanhamentoGlobeex> createState() =>
      _TelaAcompanhamentoGlobeexState();
}

class _TelaAcompanhamentoGlobeexState
    extends State<TelaAcompanhamentoGlobeex> {
  late String _codigoSelecionado;

  @override
  void initState() {
    super.initState();
    _codigoSelecionado = widget.codigoInicial;
  }

  PedidoGlobeex get _pedidoAtual {
    for (final p in widget.pedidos) {
      if (p.codigo == _codigoSelecionado) {
        return p;
      }
    }
    return widget.pedidos.first;
  }

  @override
  Widget build(BuildContext context) {
    final pedido = _pedidoAtual;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Acompanhamento'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.my_location_rounded),
            onSelected: (codigo) => setState(() => _codigoSelecionado = codigo),
            itemBuilder: (_) => widget.pedidos
                .map(
                  (p) => PopupMenuItem(
                    value: p.codigo,
                    child: Text('${p.codigo} • ${p.destino}'),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 220,
            width: double.infinity,
            child: Stack(
              children: [
                CustomPaint(
                  size: const Size(double.infinity, 220),
                  painter: _PintorMapaRota(corRota: CoresGlobeex.azulPrincipal),
                ),
                Positioned(
                  top: 10,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${pedido.codigo} • ${pedido.origem} → ${pedido.destino}',
                      style: const TextStyle(
                        color: CoresGlobeex.azulEscuro,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView(
                children: [
                  const Text(
                    'Chegada prevista',
                    style: TextStyle(
                      color: CoresGlobeex.textoCinza,
                      fontSize: 12,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        pedido.chegadaPrevista,
                        style: const TextStyle(
                          color: CoresGlobeex.azulEscuro,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        pedido.distanciaTexto,
                        style: const TextStyle(
                          color: CoresGlobeex.textoCinza,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: CoresGlobeex.fundoGelo,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: CoresGlobeex.bordaAzul),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: CoresGlobeex.azulSuave,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(11),
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: CoresGlobeex.azulPrincipal,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Carregando dados do motorista...',
                                style: TextStyle(
                                  color: CoresGlobeex.azulEscuro,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'As informações do motorista serão atualizadas em breve.',
                                style: TextStyle(
                                  color: CoresGlobeex.textoCinza,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...pedido.etapas.map(
                    (etapa) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Icon(
                            etapa.concluida
                                ? Icons.radio_button_checked_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color: etapa.concluida
                                ? CoresGlobeex.azulPrincipal
                                : CoresGlobeex.textoCinza,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              etapa.titulo,
                              style: TextStyle(
                                color: etapa.concluida
                                    ? CoresGlobeex.azulEscuro
                                    : CoresGlobeex.textoCinza,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            etapa.horario,
                            style: const TextStyle(
                              color: CoresGlobeex.textoCinza,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PintorMapaRota extends CustomPainter {
  final Color corRota;

  _PintorMapaRota({required this.corRota});

  @override
  void paint(Canvas canvas, Size size) {
    final fundo = Paint()..color = const Color(0xFFD6E4F5);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), fundo);

    final quadra = Paint()..color = const Color(0xFFC2D5EC);
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 5; c++) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              14 + c * (size.width / 5),
              14 + r * (size.height / 3.2),
              (size.width / 5) - 22,
              (size.height / 3.2) - 20,
            ),
            const Radius.circular(6),
          ),
          quadra,
        );
      }
    }

    final caminho = Path()
      ..moveTo(size.width * 0.20, size.height * 0.72)
      ..lineTo(size.width * 0.45, size.height * 0.56)
      ..lineTo(size.width * 0.62, size.height * 0.62)
      ..lineTo(size.width * 0.82, size.height * 0.24);

    final linha = Paint()
      ..color = corRota
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(caminho, linha);

    canvas.drawCircle(
      Offset(size.width * 0.20, size.height * 0.72),
      8,
      Paint()..color = CoresGlobeex.azulPrincipal,
    );
    canvas.drawCircle(
      Offset(size.width * 0.82, size.height * 0.24),
      8,
      Paint()..color = const Color(0xFFD93848),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AbaHistoricoEntregasGlobeex extends StatefulWidget {
  final List<PedidoGlobeex> pedidos;
  final String filtroInicial;
  final ValueChanged<String> aoAcompanhar;
  final VoidCallback aoNovoPedido;

  const AbaHistoricoEntregasGlobeex({
    super.key,
    required this.pedidos,
    required this.filtroInicial,
    required this.aoAcompanhar,
    required this.aoNovoPedido,
  });

  @override
  State<AbaHistoricoEntregasGlobeex> createState() =>
      _AbaHistoricoEntregasGlobeexState();
}

class _AbaHistoricoEntregasGlobeexState
    extends State<AbaHistoricoEntregasGlobeex> {
  late String _filtro;

  @override
  void initState() {
    super.initState();
    _filtro = widget.filtroInicial;
  }

  @override
  Widget build(BuildContext context) {
    final opcoesFiltro = ['Todos', 'Entregues', 'Em andamento'];
    final listaFiltrada = widget.pedidos.where((p) {
      if (_filtro == 'Entregues') {
        return p.status == StatusEncomenda.entregue;
      }
      if (_filtro == 'Em andamento') {
        return p.status == StatusEncomenda.emAndamento;
      }
      return true;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Histórico',
              style: TextStyle(
                color: CoresGlobeex.azulEscuro,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            TextButton.icon(
              onPressed: widget.aoNovoPedido,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Solicitar'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: opcoesFiltro.map((rotulo) {
            final ativo = _filtro == rotulo;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(rotulo),
                selected: ativo,
                selectedColor: CoresGlobeex.azulPrincipal,
                labelStyle: TextStyle(
                  color: ativo ? Colors.white : CoresGlobeex.azulEscuro,
                  fontWeight: FontWeight.w700,
                ),
                onSelected: (_) => setState(() => _filtro = rotulo),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        if (listaFiltrada.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 40,
                    color: CoresGlobeex.textoCinza,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Nenhuma entrega encontrada',
                    style: TextStyle(
                      color: CoresGlobeex.azulEscuro,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Altere o filtro ou solicite uma nova entrega.',
                    style: TextStyle(
                      color: CoresGlobeex.textoCinza,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...listaFiltrada.map(
            (pedido) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => widget.aoAcompanhar(pedido.codigo),
                leading: Container(
                  width: 52,
                  height: 44,
                  decoration: BoxDecoration(
                    color: CoresGlobeex.azulSuave,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _iconeModalidade(pedido.modalidade),
                    color: CoresGlobeex.azulPrincipal,
                  ),
                ),
                title: Text(
                  '${pedido.codigo} • ${pedido.destino}',
                  style: const TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                subtitle: Text(
                  '${pedido.status.rotulo}\n${pedido.horarioRegistro} • R\$ ${pedido.valorBrl.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: pedido.status == StatusEncomenda.entregue
                        ? CoresGlobeex.verdeSucesso
                        : CoresGlobeex.azulPrincipal,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ),
          ),
      ],
    );
  }
}

class AbaCarteiraGlobeex extends StatefulWidget {
  final String nomeUsuario;
  final double saldoBrl;
  final String metodoPadrao;
  final List<MovimentacaoCarteira> movimentacoes;
  final void Function({
    required double valor,
    required String nomeTitular,
    required String metodo,
    required String observacao,
  }) aoAdicionarSaldo;
  final ValueChanged<String> aoAlterarMetodo;
  final VoidCallback aoAbrirCalculadora;
  final VoidCallback aoAbrirSolicitar;

  const AbaCarteiraGlobeex({
    super.key,
    required this.nomeUsuario,
    required this.saldoBrl,
    required this.metodoPadrao,
    required this.movimentacoes,
    required this.aoAdicionarSaldo,
    required this.aoAlterarMetodo,
    required this.aoAbrirCalculadora,
    required this.aoAbrirSolicitar,
  });

  @override
  State<AbaCarteiraGlobeex> createState() => _AbaCarteiraGlobeexState();
}

class _AbaCarteiraGlobeexState extends State<AbaCarteiraGlobeex> {
  String _filtroExtrato = 'Todos';

  void _abrirDialogoRecarga(BuildContext context) {
    final valorCtrl = TextEditingController(text: '100,00');
    final nomeCtrl = TextEditingController(text: widget.nomeUsuario);
    final obsCtrl = TextEditingController();
    String metodoEscolhido = widget.metodoPadrao;

    showDialog<void>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Adicionar saldo'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: valorCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Valor adicionado (R\$)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nomeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nome de quem adicionou',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: metodoEscolhido,
                      decoration: const InputDecoration(
                        labelText: 'Método de pagamento',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Pix', child: Text('Pix')),
                        DropdownMenuItem(
                          value: 'Cartão de Crédito',
                          child: Text('Cartão de Crédito'),
                        ),
                        DropdownMenuItem(
                          value: 'Cartão de Débito',
                          child: Text('Cartão de Débito'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) {
                          setDialogState(() => metodoEscolhido = v);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: obsCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Observação (opcional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final parsed = double.tryParse(
                          valorCtrl.text.replaceAll(',', '.').trim(),
                        ) ??
                        0;
                    if (parsed > 0) {
                      widget.aoAdicionarSaldo(
                        valor: parsed,
                        nomeTitular: nomeCtrl.text,
                        metodo: metodoEscolhido,
                        observacao: obsCtrl.text,
                      );
                    }
                    Navigator.of(ctx).pop();
                  },
                  child: const Text('Confirmar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _abrirDetalhesExtrato(
    BuildContext context,
    MovimentacaoCarteira mov,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CoresGlobeex.bordaAzul,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                mov.titulo,
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${mov.entrada ? '+' : '-'} R\$ ${mov.valorBrl.toStringAsFixed(2)}',
                style: TextStyle(
                  color: mov.entrada
                      ? CoresGlobeex.verdeSucesso
                      : CoresGlobeex.azulPrincipal,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              _LinhaDetalheExtrato(
                rotulo: 'Adicionado por',
                valor: mov.nomeOrigem,
              ),
              _LinhaDetalheExtrato(
                rotulo: 'Valor movimentado',
                valor: 'R\$ ${mov.valorBrl.toStringAsFixed(2)}',
              ),
              _LinhaDetalheExtrato(
                rotulo: 'Forma',
                valor: mov.metodo,
              ),
              _LinhaDetalheExtrato(
                rotulo: 'Data / Horário',
                valor: mov.dataTexto,
              ),
              _LinhaDetalheExtrato(
                rotulo: 'Identificador',
                valor: mov.id,
              ),
              _LinhaDetalheExtrato(
                rotulo: 'Detalhes',
                valor: mov.observacao,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalEntradas = widget.movimentacoes
        .where((m) => m.entrada)
        .fold<double>(0, (acc, m) => acc + m.valorBrl);
    final totalSaidas = widget.movimentacoes
        .where((m) => !m.entrada)
        .fold<double>(0, (acc, m) => acc + m.valorBrl);

    final extratoFiltrado = widget.movimentacoes.where((m) {
      if (_filtroExtrato == 'Entradas') {
        return m.entrada;
      }
      if (_filtroExtrato == 'Saídas') {
        return !m.entrada;
      }
      return true;
    }).toList();

    final metodos = [
      ('Pix', 'Transferência instantânea', Icons.pix_rounded),
      (
        'Cartão de Crédito',
        'Parcelamento e cobrança automática',
        Icons.credit_card_rounded,
      ),
      ('Cartão de Débito', 'Débito à vista', Icons.payment_rounded),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
      children: [
        const Text(
          'Carteira',
          style: TextStyle(
            color: CoresGlobeex.azulEscuro,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [CoresGlobeex.azulMarinho, CoresGlobeex.azulPrincipal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: CoresGlobeex.azulPrincipal.withValues(alpha: 0.24),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Saldo disponível',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      widget.metodoPadrao,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'R\$ ${widget.saldoBrl.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 31,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _abrirDialogoRecarga(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: CoresGlobeex.azulEscuro,
                    ),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Adicionar saldo'),
                  ),
                  OutlinedButton(
                    onPressed: widget.aoAbrirSolicitar,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white60),
                    ),
                    child: const Text('Solicitar Entrega'),
                  ),
                  OutlinedButton(
                    onPressed: widget.aoAbrirCalculadora,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white60),
                    ),
                    child: const Text('Calcular Frete'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total adicionado',
                        style: TextStyle(
                          color: CoresGlobeex.textoCinza,
                          fontSize: 11.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '+ R\$ ${totalEntradas.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: CoresGlobeex.verdeSucesso,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total utilizado',
                        style: TextStyle(
                          color: CoresGlobeex.textoCinza,
                          fontSize: 11.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '- R\$ ${totalSaidas.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: CoresGlobeex.azulEscuro,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Métodos de pagamento',
          style: TextStyle(
            color: CoresGlobeex.azulEscuro,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        ...metodos.map((m) {
          final selecionado = widget.metodoPadrao == m.$1;
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: selecionado
                    ? CoresGlobeex.azulPrincipal
                    : CoresGlobeex.bordaAzul,
                width: selecionado ? 1.6 : 1.0,
              ),
            ),
            child: ListTile(
              onTap: () => widget.aoAlterarMetodo(m.$1),
              leading: Icon(m.$3, color: CoresGlobeex.azulPrincipal),
              title: Text(
                m.$1,
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontWeight: FontWeight.w800,
                ),
              ),
              subtitle: Text(m.$2),
              trailing: Icon(
                selecionado
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selecionado
                    ? CoresGlobeex.azulPrincipal
                    : CoresGlobeex.textoCinza,
              ),
            ),
          );
        }),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Extrato completo',
              style: TextStyle(
                color: CoresGlobeex.azulEscuro,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              '${extratoFiltrado.length} registros',
              style: const TextStyle(
                color: CoresGlobeex.textoCinza,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: ['Todos', 'Entradas', 'Saídas'].map((rotulo) {
            final ativo = _filtroExtrato == rotulo;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(rotulo),
                selected: ativo,
                selectedColor: CoresGlobeex.azulPrincipal,
                labelStyle: TextStyle(
                  color: ativo ? Colors.white : CoresGlobeex.azulEscuro,
                  fontWeight: FontWeight.w700,
                ),
                onSelected: (_) => setState(() => _filtroExtrato = rotulo),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        if (extratoFiltrado.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Nenhuma movimentação encontrada para este filtro.',
                textAlign: TextAlign.center,
                style: TextStyle(color: CoresGlobeex.textoCinza),
              ),
            ),
          )
        else
          ...extratoFiltrado.map(
            (mov) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                onTap: () => _abrirDetalhesExtrato(context, mov),
                leading: CircleAvatar(
                  backgroundColor: mov.entrada
                      ? const Color(0xFFDCFCE7)
                      : CoresGlobeex.azulSuave,
                  child: Icon(
                    mov.entrada
                        ? Icons.south_west_rounded
                        : Icons.north_east_rounded,
                    color: mov.entrada
                        ? CoresGlobeex.verdeSucesso
                        : CoresGlobeex.azulPrincipal,
                    size: 18,
                  ),
                ),
                title: Text(
                  mov.titulo,
                  style: const TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  'Por: ${mov.nomeOrigem}\n${mov.metodo} • ${mov.dataTexto}',
                  style: const TextStyle(fontSize: 12),
                ),
                isThreeLine: true,
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${mov.entrada ? '+' : '-'} R\$ ${mov.valorBrl.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: mov.entrada
                            ? CoresGlobeex.verdeSucesso
                            : CoresGlobeex.azulEscuro,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Ver detalhes',
                      style: TextStyle(
                        color: CoresGlobeex.azulPrincipal,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _LinhaDetalheExtrato extends StatelessWidget {
  final String rotulo;
  final String valor;

  const _LinhaDetalheExtrato({
    required this.rotulo,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              rotulo,
              style: const TextStyle(
                color: CoresGlobeex.textoCinza,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              valor,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: CoresGlobeex.azulEscuro,
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AbaMeuPerfilGlobeex extends StatefulWidget {
  final String nomeUsuario;
  final String emailUsuario;
  final String telefoneUsuario;
  final String seloConta;
  final String metodoPagamentoPadrao;
  final int quantidadeEnderecos;
  final VoidCallback aoEditarDados;
  final VoidCallback aoIrParaPedidos;
  final VoidCallback aoIrParaCarteira;
  final VoidCallback aoAbrirEnderecos;
  final VoidCallback aoAbrirAjuda;
  final VoidCallback aoSairParaLogin;

  const AbaMeuPerfilGlobeex({
    super.key,
    required this.nomeUsuario,
    required this.emailUsuario,
    required this.telefoneUsuario,
    required this.seloConta,
    required this.metodoPagamentoPadrao,
    required this.quantidadeEnderecos,
    required this.aoEditarDados,
    required this.aoIrParaPedidos,
    required this.aoIrParaCarteira,
    required this.aoAbrirEnderecos,
    required this.aoAbrirAjuda,
    required this.aoSairParaLogin,
  });

  @override
  State<AbaMeuPerfilGlobeex> createState() => _AbaMeuPerfilGlobeexState();
}

class _AbaMeuPerfilGlobeexState extends State<AbaMeuPerfilGlobeex> {
  bool _notificacoesAtivas = true;

  @override
  Widget build(BuildContext context) {
    final itens = <(IconData, String, String, VoidCallback)>[
      (
        Icons.person_outline_rounded,
        'Dados Pessoais',
        widget.telefoneUsuario.isEmpty
            ? 'Editar nome e e-mail'
            : widget.telefoneUsuario,
        widget.aoEditarDados,
      ),
      (
        Icons.receipt_long_rounded,
        'Meus Pedidos',
        'Acompanhar envios e histórico',
        widget.aoIrParaPedidos,
      ),
      (
        Icons.location_on_outlined,
        'Meus Endereços',
        '${widget.quantidadeEnderecos} endereços cadastrados',
        widget.aoAbrirEnderecos,
      ),
      (
        Icons.account_balance_wallet_outlined,
        'Carteira e Extrato',
        'Método principal: ${widget.metodoPagamentoPadrao}',
        widget.aoIrParaCarteira,
      ),
      (
        Icons.headset_mic_outlined,
        'Central de Ajuda e Suporte',
        'Atendimento e dúvidas frequentes',
        widget.aoAbrirAjuda,
      ),
      (
        Icons.info_outline_rounded,
        'Sobre o GLOBEEX',
        'Plataforma logística nacional e internacional',
        () => _mostrarAviso(
          context,
          'GLOBEEX • Conectando o mundo com você.',
        ),
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
      children: [
        const Center(
          child: Text(
            'Meu Perfil',
            style: TextStyle(
              color: CoresGlobeex.azulEscuro,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: CoresGlobeex.azulSuave,
                child: Icon(
                  Icons.person_rounded,
                  size: 46,
                  color: CoresGlobeex.azulPrincipal,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.nomeUsuario,
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                widget.emailUsuario,
                style: const TextStyle(
                  color: CoresGlobeex.textoCinza,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4D6),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      color: Color(0xFFD97706),
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      widget.seloConta,
                      style: const TextStyle(
                        color: Color(0xFF92400E),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: SwitchListTile(
            secondary: const Icon(
              Icons.notifications_none_rounded,
              color: CoresGlobeex.azulMarinho,
            ),
            title: const Text(
              'Notificações de Entrega',
              style: TextStyle(
                color: CoresGlobeex.azulEscuro,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            subtitle: const Text(
              'Avisos sobre coleta, rota e chegada',
              style: TextStyle(fontSize: 12),
            ),
            value: _notificacoesAtivas,
            onChanged: (v) {
              setState(() => _notificacoesAtivas = v);
              _mostrarAviso(
                context,
                v
                    ? 'Notificações de entrega ativadas.'
                    : 'Notificações de entrega silenciadas.',
              );
            },
          ),
        ),
        ...itens.map(
          (item) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              onTap: item.$4,
              leading: Icon(item.$1, color: CoresGlobeex.azulMarinho),
              title: Text(
                item.$2,
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                item.$3,
                style: const TextStyle(
                  color: CoresGlobeex.textoCinza,
                  fontSize: 12,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: widget.aoSairParaLogin,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFB91C1C),
              side: const BorderSide(color: Color(0xFFFECACA)),
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const Icon(Icons.logout_rounded, size: 19),
            label: const Text(
              'Sair da conta',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }

  void _mostrarAviso(BuildContext context, String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }
}

class TelaDadosPessoaisGlobeex extends StatefulWidget {
  final String nomeInicial;
  final String emailInicial;
  final String telefoneInicial;
  final void Function(String nome, String email, String telefone) aoSalvar;

  const TelaDadosPessoaisGlobeex({
    super.key,
    required this.nomeInicial,
    required this.emailInicial,
    required this.telefoneInicial,
    required this.aoSalvar,
  });

  @override
  State<TelaDadosPessoaisGlobeex> createState() =>
      _TelaDadosPessoaisGlobeexState();
}

class _TelaDadosPessoaisGlobeexState extends State<TelaDadosPessoaisGlobeex> {
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _telefoneCtrl;

  @override
  void initState() {
    super.initState();
    _nomeCtrl = TextEditingController(text: widget.nomeInicial);
    _emailCtrl = TextEditingController(text: widget.emailInicial);
    _telefoneCtrl = TextEditingController(text: widget.telefoneInicial);
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _emailCtrl.dispose();
    _telefoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dados Pessoais')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(
            controller: _nomeCtrl,
            decoration: const InputDecoration(
              labelText: 'Nome completo',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'E-mail',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _telefoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Telefone / WhatsApp',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final nome = _nomeCtrl.text.trim();
                final email = _emailCtrl.text.trim();
                final tel = _telefoneCtrl.text.trim();
                widget.aoSalvar(
                  nome.isEmpty ? widget.nomeInicial : nome,
                  email.isEmpty ? widget.emailInicial : email,
                  tel,
                );
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: CoresGlobeex.azulPrincipal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Salvar alterações',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaEnderecosGlobeex extends StatefulWidget {
  final List<String> enderecos;
  final ValueChanged<String> aoAdicionar;
  final ValueChanged<int> aoRemover;

  const TelaEnderecosGlobeex({
    super.key,
    required this.enderecos,
    required this.aoAdicionar,
    required this.aoRemover,
  });

  @override
  State<TelaEnderecosGlobeex> createState() => _TelaEnderecosGlobeexState();
}

class _TelaEnderecosGlobeexState extends State<TelaEnderecosGlobeex> {
  final _novoEnderecoCtrl = TextEditingController();

  @override
  void dispose() {
    _novoEnderecoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meus Endereços')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _novoEnderecoCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Novo endereço',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  final texto = _novoEnderecoCtrl.text.trim();
                  if (texto.isEmpty) {
                    return;
                  }
                  widget.aoAdicionar(texto);
                  _novoEnderecoCtrl.clear();
                  setState(() {});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: CoresGlobeex.azulPrincipal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
                child: const Text('Adicionar'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(widget.enderecos.length, (idx) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(
                  Icons.location_on_rounded,
                  color: CoresGlobeex.azulPrincipal,
                ),
                title: Text(
                  widget.enderecos[idx],
                  style: const TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline_rounded),
                  onPressed: () {
                    widget.aoRemover(idx);
                    setState(() {});
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class TelaCalculadoraFreteGlobeex extends StatefulWidget {
  final EscopoEntrega escopoInicial;
  final void Function(
    EscopoEntrega escopo,
    String origem,
    String destino,
    double pesoKg,
    double valorBrl,
  ) aoProsseguirEntrega;

  const TelaCalculadoraFreteGlobeex({
    super.key,
    required this.escopoInicial,
    required this.aoProsseguirEntrega,
  });

  @override
  State<TelaCalculadoraFreteGlobeex> createState() =>
      _TelaCalculadoraFreteGlobeexState();
}

class _TelaCalculadoraFreteGlobeexState
    extends State<TelaCalculadoraFreteGlobeex> {
  late EscopoEntrega _escopo;
  final _origemCtrl = TextEditingController(text: 'Manaus - AM');
  final _destinoCtrl = TextEditingController(text: 'São Paulo - SP');
  final _pesoCtrl = TextEditingController(text: '2,0');
  double? _freteEstimado;

  @override
  void initState() {
    super.initState();
    _escopo = widget.escopoInicial;
    if (_escopo == EscopoEntrega.internacional) {
      _destinoCtrl.text = 'Lisboa - Portugal';
    }
    _calcular();
  }

  @override
  void dispose() {
    _origemCtrl.dispose();
    _destinoCtrl.dispose();
    _pesoCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    final textoPeso = _pesoCtrl.text.replaceAll(',', '.').trim();
    final peso = double.tryParse(textoPeso) ?? 2.0;
    final pesoValido = peso <= 0 ? 1.0 : peso;
    final base = _escopo == EscopoEntrega.internacional ? 195.0 : 12.90;
    setState(() {
      _freteEstimado = base + (pesoValido * 3.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final valor = _freteEstimado ?? 18.90;

    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Frete')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Row(
            children: EscopoEntrega.values.map((item) {
              final ativo = _escopo == item;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: item == EscopoEntrega.nacional ? 6 : 0,
                    left: item == EscopoEntrega.internacional ? 6 : 0,
                  ),
                  child: ChoiceChip(
                    label: Center(child: Text(item.rotulo)),
                    selected: ativo,
                    onSelected: (_) {
                      setState(() {
                        _escopo = item;
                        if (_escopo == EscopoEntrega.internacional &&
                            _destinoCtrl.text.trim() == 'São Paulo - SP') {
                          _destinoCtrl.text = 'Lisboa - Portugal';
                        } else if (_escopo == EscopoEntrega.nacional &&
                            _destinoCtrl.text.trim() == 'Lisboa - Portugal') {
                          _destinoCtrl.text = 'São Paulo - SP';
                        }
                      });
                      _calcular();
                    },
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _origemCtrl,
            decoration: const InputDecoration(
              labelText: 'Origem',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _destinoCtrl,
            decoration: const InputDecoration(
              labelText: 'Destino',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _pesoCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Peso (kg)',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calcular,
              style: ElevatedButton.styleFrom(
                backgroundColor: CoresGlobeex.azulPrincipal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Calcular Frete',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              onTap: () {
                final peso =
                    double.tryParse(_pesoCtrl.text.replaceAll(',', '.')) ?? 2.0;
                widget.aoProsseguirEntrega(
                  _escopo,
                  _origemCtrl.text,
                  _destinoCtrl.text,
                  peso,
                  valor,
                );
              },
              title: const Text(
                'Frete estimado',
                style: TextStyle(
                  color: CoresGlobeex.textoCinza,
                  fontSize: 12,
                ),
              ),
              subtitle: Text(
                'R\$ ${valor.toStringAsFixed(2)} • Prazo: ${_escopo == EscopoEntrega.internacional ? "3 a 6 dias úteis (via aérea)" : "1 dia útil"}',
                style: const TextStyle(
                  color: CoresGlobeex.azulEscuro,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              trailing: const Icon(
                Icons.flight_takeoff_rounded,
                color: CoresGlobeex.azulPrincipal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TelaCentralAjudaGlobeex extends StatefulWidget {
  const TelaCentralAjudaGlobeex({super.key});

  @override
  State<TelaCentralAjudaGlobeex> createState() =>
      _TelaCentralAjudaGlobeexState();
}

class _TelaCentralAjudaGlobeexState extends State<TelaCentralAjudaGlobeex> {
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    final topicos = [
      (
        Icons.help_outline_rounded,
        'Perguntas Frequentes',
        'Informações sobre envios nacionais, internacionais via aérea, prazos e status.',
      ),
      (
        Icons.chat_bubble_outline_rounded,
        'Falar com o Suporte',
        'Atendimento GLOBEEX disponível dentro do aplicativo.',
      ),
      (
        Icons.description_outlined,
        'Termos de Uso',
        'Condições gerais de utilização da plataforma GLOBEEX.',
      ),
      (
        Icons.shield_outlined,
        'Política de Privacidade',
        'Proteção e tratamento dos seus dados na plataforma GLOBEEX.',
      ),
      (
        Icons.info_outline_rounded,
        'Sobre o GLOBEEX',
        'Mais que entregas, conectamos pessoas, mercados e sonhos.',
      ),
    ].where((t) {
      if (_busca.trim().isEmpty) {
        return true;
      }
      return t.$2.toLowerCase().contains(_busca.toLowerCase()) ||
          t.$3.toLowerCase().contains(_busca.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Central de Ajuda')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(
            onChanged: (v) => setState(() => _busca = v),
            decoration: InputDecoration(
              hintText: 'Buscar dúvidas...',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...topicos.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(item.$1, color: CoresGlobeex.azulMarinho),
                title: Text(
                  item.$2,
                  style: const TextStyle(
                    color: CoresGlobeex.azulEscuro,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(
                  item.$3,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.$2}: ${item.$3}')),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [CoresGlobeex.azulMarinho, CoresGlobeex.azulPrincipal],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Precisa de ajuda?\nEstamos online!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Atendimento GLOBEEX iniciado.'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: CoresGlobeex.azulEscuro,
                  ),
                  child: const Text('Iniciar Chat'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

IconData _iconeModalidade(ModalidadeTransporte modalidade) {
  return switch (modalidade) {
    ModalidadeTransporte.moto => Icons.two_wheeler_rounded,
    ModalidadeTransporte.carro => Icons.directions_car_rounded,
    ModalidadeTransporte.caminhao => Icons.local_shipping_rounded,
    ModalidadeTransporte.aviao => Icons.flight_rounded,
  };
}
