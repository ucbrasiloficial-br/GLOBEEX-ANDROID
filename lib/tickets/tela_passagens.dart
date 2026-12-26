import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

const String _ticketsApiBaseUrl = String.fromEnvironment(
  'GLOBEEX_TICKETS_API',
  defaultValue: '',
);

class _TicketPlace {
  final String id;
  final String name;

  const _TicketPlace(this.id, this.name);
}

class _BusTrip {
  final String serviceId;
  final String company;
  final String departure;
  final String arrival;
  final String travelDate;
  final String category;
  final double price;
  final int seatsAvailable;

  const _BusTrip({
    required this.serviceId,
    required this.company,
    required this.departure,
    required this.arrival,
    required this.travelDate,
    required this.category,
    required this.price,
    required this.seatsAvailable,
  });

  factory _BusTrip.fromJson(Map<String, dynamic> json) {
    double money(dynamic value) {
      if (value is num) return value.toDouble();
      return double.tryParse((value ?? '0').toString().replaceAll(',', '.')) ?? 0;
    }

    return _BusTrip(
      serviceId: (json['servico'] ?? json['serviceId'] ?? '').toString(),
      company: (json['empresa'] ?? json['company'] ?? 'Transportadora').toString(),
      departure: (json['saida'] ?? json['departure'] ?? '--:--').toString(),
      arrival: (json['chegada'] ?? json['arrival'] ?? '--:--').toString(),
      travelDate: (json['dataSaida'] ?? json['travelDate'] ?? '').toString(),
      category: (json['classe'] ?? json['category'] ?? 'Convencional').toString(),
      price: money(json['preco'] ?? json['price']),
      seatsAvailable: int.tryParse(
            (json['poltronasLivres'] ?? json['seatsAvailable'] ?? 0).toString(),
          ) ??
          0,
    );
  }
}

class _TicketsApi {
  final String baseUrl;
  final HttpClient _client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 15);

  _TicketsApi(this.baseUrl);

  bool get isConfigured => baseUrl.trim().isNotEmpty;

  Future<dynamic> _request(String path, {Map<String, dynamic>? body}) async {
    if (!isConfigured) {
      throw const HttpException('A integração ainda não foi configurada.');
    }
    final uri = Uri.parse('${baseUrl.replaceAll(RegExp(r'/+$'), '')}$path');
    final request = body == null
        ? await _client.getUrl(uri)
        : await _client.postUrl(uri);
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
    }
    final response = await request.close();
    final text = await response.transform(utf8.decoder).join();
    dynamic decoded;
    try {
      decoded = text.isEmpty ? <String, dynamic>{} : jsonDecode(text);
    } catch (_) {
      throw const HttpException('A resposta do servidor não está em JSON válido.');
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = decoded is Map
          ? (decoded['message'] ?? decoded['error'] ?? 'Serviço indisponível')
          : 'Serviço indisponível';
      throw HttpException(message.toString());
    }
    if (decoded is Map && decoded['ok'] == false) {
      throw HttpException((decoded['message'] ?? 'Falha na consulta').toString());
    }
    return decoded is Map && decoded.containsKey('data') ? decoded['data'] : decoded;
  }

  Future<List<_TicketPlace>> origins() async =>
      _places(await _request('/api/v1/tickets/origins'));

  Future<List<_TicketPlace>> destinations(String originId) async =>
      _places(await _request(
        '/api/v1/tickets/destinations?originId=${Uri.encodeQueryComponent(originId)}',
      ));

  Future<List<_BusTrip>> search({
    required String originId,
    required String destinationId,
    required DateTime date,
  }) async {
    final result = await _request(
      '/api/v1/tickets/search',
      body: {
        'originId': originId,
        'destinationId': destinationId,
        'date': '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
      },
    );
    final rows = _firstList(result, const ['lsServicos', 'corridas', 'viagens', 'results', 'items']);
    return rows
        .whereType<Map>()
        .map((item) => _BusTrip.fromJson(Map<String, dynamic>.from(item)))
        .where((trip) => trip.serviceId.isNotEmpty && trip.price > 0)
        .toList();
  }

  List<_TicketPlace> _places(dynamic data) {
    final rows = _firstList(data, const ['localidades', 'origens', 'destinos', 'items', 'results']);
    return rows.whereType<Map>().map((item) {
      final map = Map<String, dynamic>.from(item);
      final id = (map['id'] ?? map['localidadeId'] ?? map['origem'] ?? map['destino'] ?? '').toString();
      final name = (map['cidade'] ?? map['nome'] ?? map['descricao'] ?? map['localidade'] ?? '').toString();
      return _TicketPlace(id, name);
    }).where((place) => place.id.isNotEmpty && place.name.isNotEmpty).toList();
  }

  List<dynamic> _firstList(dynamic value, List<String> keys) {
    if (value is List) return value;
    if (value is Map) {
      for (final key in keys) {
        if (value[key] is List) return value[key] as List;
      }
      for (final nested in value.values) {
        if (nested is Map || nested is List) {
          final found = _firstList(nested, keys);
          if (found.isNotEmpty) return found;
        }
      }
    }
    return const [];
  }

  void close() => _client.close(force: true);
}

class TelaPassagensOnibusGlobeex extends StatefulWidget {
  const TelaPassagensOnibusGlobeex({super.key});

  @override
  State<TelaPassagensOnibusGlobeex> createState() =>
      _TelaPassagensOnibusGlobeexState();
}

class _TelaPassagensOnibusGlobeexState
    extends State<TelaPassagensOnibusGlobeex> {
  late final _TicketsApi _api;
  final _formKey = GlobalKey<FormState>();
  List<_TicketPlace> _origins = [];
  List<_TicketPlace> _destinations = [];
  List<_BusTrip> _trips = [];
  _TicketPlace? _origin;
  _TicketPlace? _destination;
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  bool _loadingPlaces = false;
  bool _loadingDestinations = false;
  bool _searching = false;
  String? _error;
  bool _searched = false;

  @override
  void initState() {
    super.initState();
    _api = _TicketsApi(_ticketsApiBaseUrl);
    if (_api.isConfigured) _loadOrigins();
  }

  @override
  void dispose() {
    _api.close();
    super.dispose();
  }

  Future<void> _loadOrigins() async {
    setState(() {
      _loadingPlaces = true;
      _error = null;
    });
    try {
      final items = await _api.origins();
      if (!mounted) return;
      setState(() {
        _origins = items;
        _error = items.isEmpty
            ? 'A transportadora não retornou pontos de embarque para esta integração.'
            : null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loadingPlaces = false);
    }
  }

  Future<void> _loadDestinations(_TicketPlace origin) async {
    setState(() {
      _origin = origin;
      _destination = null;
      _destinations = [];
      _loadingDestinations = true;
      _searched = false;
      _trips = [];
      _error = null;
    });
    try {
      final items = await _api.destinations(origin.id);
      if (!mounted) return;
      setState(() {
        _destinations = items;
        if (items.isEmpty) _error = 'Não há destinos disponíveis para esta origem.';
      });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loadingDestinations = false);
    }
  }

  Future<void> _searchTrips() async {
    if (!_formKey.currentState!.validate() || _origin == null || _destination == null) return;
    setState(() {
      _searching = true;
      _searched = true;
      _trips = [];
      _error = null;
    });
    try {
      final trips = await _api.search(
        originId: _origin!.id,
        destinationId: _destination!.id,
        date: _date,
      );
      if (mounted) setState(() => _trips = trips);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  String _dateLabel(DateTime value) =>
      '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year}';

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF071B3A);
    const blue = Color(0xFF0756B9);
    const pale = Color(0xFFEAF2FF);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        title: const Text('Passagens de ônibus'),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF06347D), Color(0xFF1680E8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.directions_bus_rounded, color: Colors.white, size: 30),
                SizedBox(height: 12),
                Text('Sua próxima viagem começa aqui',
                    style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
                SizedBox(height: 5),
                Text('Pesquise rotas rodoviárias em todo o Brasil.',
                    style: TextStyle(color: Color(0xFFDCEBFF), fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (!_api.isConfigured)
            _notice(
              icon: Icons.link_off_rounded,
              title: 'Integração em preparação',
              message: 'A tela já está estruturada. As buscas reais serão ativadas após a liberação das credenciais de homologação da transportadora e a publicação do backend seguro.',
            ),
          if (_api.isConfigured) ...[
            Form(
              key: _formKey,
              child: Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD6E5FA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ORIGEM', style: TextStyle(fontSize: 10, color: Color(0xFF718096), fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<_TicketPlace>(
                      value: _origin,
                      isExpanded: true,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.trip_origin_rounded), hintText: 'Selecione o embarque', border: OutlineInputBorder()),
                      items: _origins.map((p) => DropdownMenuItem(value: p, child: Text(p.name, overflow: TextOverflow.ellipsis))).toList(),
                      onChanged: _loadingPlaces ? null : (p) { if (p != null) _loadDestinations(p); },
                      validator: (_) => _origin == null ? 'Selecione a origem' : null,
                    ),
                    const SizedBox(height: 14),
                    const Text('DESTINO', style: TextStyle(fontSize: 10, color: Color(0xFF718096), fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<_TicketPlace>(
                      value: _destination,
                      isExpanded: true,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.location_on_outlined), hintText: 'Selecione o destino', border: OutlineInputBorder()),
                      items: _destinations.map((p) => DropdownMenuItem(value: p, child: Text(p.name, overflow: TextOverflow.ellipsis))).toList(),
                      onChanged: _loadingDestinations ? null : (p) => setState(() => _destination = p),
                      validator: (_) => _destination == null ? 'Selecione o destino' : null,
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final chosen = await showDatePicker(
                          context: context,
                          initialDate: _date,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                          locale: const Locale('pt', 'BR'),
                        );
                        if (chosen != null) setState(() => _date = chosen);
                      },
                      icon: const Icon(Icons.calendar_month_rounded),
                      label: Text('Data da viagem: ${_dateLabel(_date)}'),
                      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _searching || _origins.isEmpty ? null : _searchTrips,
                        icon: _searching
                            ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.search_rounded),
                        label: Text(_searching ? 'Buscando viagens...' : 'Buscar passagens'),
                        style: FilledButton.styleFrom(backgroundColor: blue, minimumSize: const Size.fromHeight(52)),
                      ),
                    ),
                    if (_loadingPlaces) const Padding(padding: EdgeInsets.only(top: 12), child: LinearProgressIndicator()),
                  ],
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              _notice(icon: Icons.info_outline_rounded, title: 'Atenção', message: _error!),
            ],
            if (_searched && !_searching && _error == null && _trips.isEmpty)
              _notice(icon: Icons.event_busy_rounded, title: 'Nenhuma viagem encontrada', message: 'Não recebemos opções para essa rota e data. Tente outra data ou outro ponto de embarque.'),
            if (_trips.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text('${_trips.length} opções encontradas', style: const TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              ..._trips.map((trip) => _tripCard(trip, blue, navy, pale)),
            ],
          ],
          const SizedBox(height: 14),
          _notice(
            icon: Icons.verified_user_outlined,
            title: 'Compra protegida',
            message: 'A emissão de bilhetes e o pagamento só serão habilitados depois da homologação comercial e dos testes de venda com a transportadora. Nenhuma passagem será cobrada ou emitida nesta etapa.',
          ),
        ],
      ),
    );
  }

  Widget _tripCard(_BusTrip trip, Color blue, Color navy, Color pale) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFD6E5FA))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: Text(trip.company, style: TextStyle(color: navy, fontWeight: FontWeight.w900, fontSize: 15))),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: pale, borderRadius: BorderRadius.circular(30)), child: Text(trip.category, style: TextStyle(color: blue, fontSize: 11, fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 15),
          Row(children: [
            Expanded(child: _time(trip.departure, 'SAÍDA', navy)),
            const Icon(Icons.trending_flat_rounded, color: blue, size: 25),
            Expanded(child: _time(trip.arrival, 'CHEGADA', navy)),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              const Text('A PARTIR DE', style: TextStyle(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.w800)),
              Text('R$ ${trip.price.toStringAsFixed(2).replaceAll('.', ',')}', style: TextStyle(color: blue, fontWeight: FontWeight.w900, fontSize: 17)),
            ]),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Icon(Icons.event_seat_outlined, color: blue, size: 16),
            const SizedBox(width: 5),
            Text('${trip.seatsAvailable} poltronas informadas', style: const TextStyle(color: Color(0xFF64748B), fontSize: 11)),
            const Spacer(),
            const Text('Venda após homologação', style: TextStyle(color: Color(0xFF8A6A24), fontSize: 10, fontWeight: FontWeight.w700)),
          ]),
        ],
      ),
    );
  }

  Widget _time(String time, String label, Color navy) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(time, style: TextStyle(color: navy, fontSize: 20, fontWeight: FontWeight.w900)),
          Text(label, style: const TextStyle(color: Color(0xFF718096), fontSize: 9, fontWeight: FontWeight.w800)),
        ],
      );

  Widget _notice({required IconData icon, required String title, required String message}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFD6E5FA))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: const Color(0xFF0756B9), size: 22),
        const SizedBox(width: 11),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Color(0xFF071B3A), fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          Text(message, style: const TextStyle(color: Color(0xFF5A6B84), fontSize: 11.5, height: 1.4)),
        ])),
      ]),
    );
  }
}
