import 'package:flutter/material.dart';
import 'widgets/feature_item_card.dart';
import 'widgets/header_profile_card.dart';

void main() {
  runApp(const WidgetsShowcaseApp());
}

class WidgetsShowcaseApp extends StatelessWidget {
  const WidgetsShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Widgets y Componetización',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List> _modules = [
    {
      'title': 'Widgets de Estructura',
      'description': 'Scaffold, AppBar y SafeArea para organizar la pantalla.',
      'category': 'Estructura',
      'icon': Icons.dashboard_customize,
      'color': Colors.indigo,
    },
    {
      'title': 'Widgets de Layout',
      'description': 'Column, Row, Expanded y Padding para alinear elementos.',
      'category': 'Diseño',
      'icon': Icons.view_quilt,
      'color': Colors.teal,
    },
    {
      'title': 'Listas Dinámicas',
      'description': 'ListView.builder para renderizar componentes bajo demanda.',
      'category': 'Rendimiento',
      'icon': Icons.list_alt,
      'color': Colors.deepOrange,
    },
    {
      'title': 'Componetización UI',
      'description': 'Widgets parametrizados y reutilizables en archivos propios.',
      'category': 'Arquitectura',
      'icon': Icons.widgets,
      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets y Componetización'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderProfileCard(
                title: 'Catálogo de Widgets Flutter',
                subtitle: 'Ejemplo práctico de reutilización de componentes',
                icon: Icons.flutter_dash,
              ),
              const SizedBox(height: 20),
              const Text(
                'Componentes Reutilizables',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: _modules.length,
                  itemBuilder: (context, index) {
                    final item = _modules[index];
                    return FeatureItemCard(
                      title: item['title'] as String,
                      description: item['description'] as String,
                      category: item['category'] as String,
                      icon: item['icon'] as IconData,
                      accentColor: item['color'] as Color,
                      onActionPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Seleccionaste: ${item['title']}'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}