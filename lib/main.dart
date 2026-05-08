import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp(const CyberCalendarApp());

class CyberCalendarApp extends StatelessWidget {
  const CyberCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const DualPhoneScreen(),
    );
  }
}

class DualPhoneScreen extends StatefulWidget {
  const DualPhoneScreen({super.key});

  @override
  State<DualPhoneScreen> createState() => _DualPhoneScreenState();
}

class _DualPhoneScreenState extends State<DualPhoneScreen> {
  // Estado para controlar el modo
  bool isGalaxyMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // FONDO DINÁMICO
          AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              color: isGalaxyMode ? Colors.transparent : const Color(0xFF050505),
              image: isGalaxyMode 
                ? const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1500&q=80'),
                    fit: BoxFit.cover,
                  ) 
                : null,
            ),
            child: isGalaxyMode 
              ? Container(decoration: BoxDecoration(color: Colors.black.withOpacity(0.4))) 
              : null,
          ),
          
          // CONTENIDO DE CELULARES
          Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildPhoneMockup(const CalendarView(), isGalaxyMode),
                  const SizedBox(width: 60),
                  _buildPhoneMockup(const DetailView(), isGalaxyMode),
                ],
              ),
            ),
          ),

          // BOTÓN PARA CAMBIAR MODO (SWITCHER)
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () => setState(() => isGalaxyMode = !isGalaxyMode),
                icon: Icon(isGalaxyMode ? Icons.dark_mode : Icons.auto_awesome),
                label: Text(isGalaxyMode ? "MODO OSCURO" : "MODO GALAXIA"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isGalaxyMode ? Colors.deepPurple : Colors.cyan.shade900,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: StadiumBorder(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneMockup(Widget content, bool galaxy) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      width: 360,
      height: 760,
      decoration: BoxDecoration(
        color: galaxy ? Colors.white.withOpacity(0.05) : const Color(0xFF111111),
        borderRadius: BorderRadius.circular(45),
        border: Border.all(
          color: galaxy ? Colors.white.withOpacity(0.2) : Colors.white10,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: galaxy ? Colors.purple.withOpacity(0.2) : Colors.black54,
            blurRadius: 40,
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(43),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: galaxy ? 15 : 0, sigmaY: galaxy ? 15 : 0),
          child: Stack(
            children: [
              content,
              // Notch
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 150,
                  height: 25,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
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

// --- VISTAS INTERNAS (Mantenemos tu lógica de Mayo 2026) ---

class CalendarView extends StatelessWidget {
  const CalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),
          const Text("MAYO 2026", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 30),
          _buildCalendarGrid(),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: const Color(0xFFFF00E5),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final days = ["L", "M", "M", "J", "V", "S", "D"];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: days.map((d) => Text(d, style: const TextStyle(color: Color(0xFF00F5FF), fontWeight: FontWeight.bold))).toList(),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 35,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
          itemBuilder: (context, index) {
            int day = index - 3;
            if (day < 1 || day > 31) return const SizedBox();
            bool isToday = day == 8;
            bool isEvent = day == 10 || day == 22;

            return Center(
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color: isToday ? const Color(0xFF00F5FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: isEvent ? Border.all(color: day == 10 ? const Color(0xFFFF00E5) : const Color(0xFF00F5FF)) : null,
                ),
                child: Center(
                  child: Text("$day", style: TextStyle(color: isToday ? Colors.black : Colors.white)),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class DetailView extends StatelessWidget {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),
        const ListTile(
          title: Text("Mayo", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          trailing: Icon(Icons.more_vert),
        ),
        _buildDetailCard("10", "Día de la Madre", "Evento Especial", const Color(0xFFFF00E5)),
        _buildDetailCard("22", "Cumpleaños", "Cena", const Color(0xFF00F5FF)),
      ],
    );
  }

  Widget _buildDetailCard(String day, String title, String sub, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(day, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border(left: BorderSide(color: color, width: 4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_month, size: 16, color: Colors.white24),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(sub, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}