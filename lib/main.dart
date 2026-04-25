import 'package:flutter/material.dart';

void main() {
  runApp(const CalendarioApp());
}

class CalendarioApp extends StatelessWidget {
  const CalendarioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calendario Semanal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Segoe UI',
        brightness: Brightness.dark,
      ),
      home: const CalendarioScreen(),
    );
  }
}

class CalendarioScreen extends StatefulWidget {
  const CalendarioScreen({Key? key}) : super(key: key);

  @override
  State<CalendarioScreen> createState() => _CalendarioScreenState();
}

class _CalendarioScreenState extends State<CalendarioScreen> {
  int _selectedDay = DateTime.now().weekday - 1; // 0=Lun, 6=Dom
  final DateTime _today = DateTime.now();

  // Datos de ejemplo para eventos
  final Map<int, List<Map<String, dynamic>>> _eventos = {
    0: [
      {'hora': '08:00 - 09:30', 'titulo': 'Matemáticas', 'color': Color(0xFF6C63FF)},
      {'hora': '10:00 - 11:30', 'titulo': 'Programación', 'color': Color(0xFFFF6584)},
      {'hora': '14:00 - 15:30', 'titulo': 'Base de Datos', 'color': Color(0xFF00BFA6)},
    ],
    1: [
      {'hora': '08:00 - 09:30', 'titulo': 'Inglés', 'color': Color(0xFFFFB74D)},
      {'hora': '10:00 - 11:30', 'titulo': 'Redes', 'color': Color(0xFF6C63FF)},
      {'hora': '15:00 - 16:30', 'titulo': 'Lab. Multiplataforma', 'color': Color(0xFFFF6584)},
    ],
    2: [
      {'hora': '08:00 - 09:30', 'titulo': 'Matemáticas', 'color': Color(0xFF6C63FF)},
      {'hora': '10:00 - 11:30', 'titulo': 'Programación', 'color': Color(0xFFFF6584)},
      {'hora': '13:00 - 14:30', 'titulo': 'Sistemas ERP', 'color': Color(0xFF00BFA6)},
    ],
    3: [
      {'hora': '08:00 - 09:30', 'titulo': 'Inglés', 'color': Color(0xFFFFB74D)},
      {'hora': '10:00 - 11:30', 'titulo': 'Redes', 'color': Color(0xFF6C63FF)},
      {'hora': '14:00 - 15:30', 'titulo': 'Base de Datos', 'color': Color(0xFF00BFA6)},
    ],
    4: [
      {'hora': '08:00 - 09:30', 'titulo': 'Lab. Multiplataforma', 'color': Color(0xFFFF6584)},
      {'hora': '10:00 - 11:30', 'titulo': 'Sistemas ERP', 'color': Color(0xFF00BFA6)},
    ],
    5: [
      {'hora': '09:00 - 10:30', 'titulo': 'Tutoría', 'color': Color(0xFFFFB74D)},
    ],
    6: [],
  };

  final List<String> _diasSemana = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  final List<String> _meses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];

  // Obtener la fecha del lunes de la semana actual
  DateTime get _lunes {
    return _today.subtract(Duration(days: _today.weekday - 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFF2D1B69),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildDaySelector(),
              const SizedBox(height: 24),
              Expanded(child: _buildEventList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Calendario',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_meses[_today.month - 1]} ${_today.year}',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.calendar_today, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySelector() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 7,
        itemBuilder: (context, index) {
          final date = _lunes.add(Duration(days: index));
          final isSelected = index == _selectedDay;
          final isToday = date.day == _today.day &&
              date.month == _today.month &&
              date.year == _today.year;

          return GestureDetector(
            onTap: () => setState(() => _selectedDay = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 60,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: isToday && !isSelected
                    ? Border.all(color: Colors.white.withOpacity(0.5), width: 2)
                    : null,
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _diasSemana[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFF764ba2)
                          : Colors.white.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? const Color(0xFF764ba2)
                          : Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEventList() {
    final eventos = _eventos[_selectedDay] ?? [];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: eventos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_available, size: 64, color: Colors.white.withOpacity(0.3)),
                  const SizedBox(height: 16),
                  Text(
                    'Sin eventos este día',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              itemCount: eventos.length,
              itemBuilder: (context, index) {
                final evento = eventos[index];
                return _buildEventCard(evento, index);
              },
            ),
    );
  }

  Widget _buildEventCard(Map<String, dynamic> evento, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // Línea de tiempo
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: evento['color'],
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (evento['color'] as Color).withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
              Container(
                width: 2,
                height: 80,
                color: Colors.white.withOpacity(0.1),
              ),
            ],
          ),
          const SizedBox(width: 16),
          // Tarjeta del evento
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    (evento['color'] as Color).withOpacity(0.25),
                    (evento['color'] as Color).withOpacity(0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: (evento['color'] as Color).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded, size: 16, color: Colors.white.withOpacity(0.6)),
                      const SizedBox(width: 6),
                      Text(
                        evento['hora'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    evento['titulo'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
