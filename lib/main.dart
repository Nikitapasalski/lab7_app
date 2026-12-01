import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Віджет без стану: тільки отримує дані та параметри й малює їх.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Container configurator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ConfiguratorPage(),
    );
  }
}

// Віджет зі станом: зберігає ширину, висоту та радіус кутка.
class ConfiguratorPage extends StatefulWidget {
  const ConfiguratorPage({super.key});

  @override
  State<ConfiguratorPage> createState() => _ConfiguratorPageState();
}

class _ConfiguratorPageState extends State<ConfiguratorPage> {
  static const double _minSize = 50;
  static const double _maxSize = 300;

  double _width = 150;
  double _height = 150;
  double _radius = 0;

  // Найбільший допустимий радіус залежить від меншої сторони контейнера.
  double get _maxRadius => math.min(_width, _height) / 2;

  void _setWidth(double value) {
    setState(() {
      _width = value;
      _radius = math.min(_radius, _maxRadius);
    });
  }

  void _setHeight(double value) {
    setState(() {
      _height = value;
      _radius = math.min(_radius, _maxRadius);
    });
  }

  void _setRadius(double value) {
    setState(() {
      _radius = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Container configurator'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: _width,
                height: _height,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(_radius),
                  ),
                ),
              ),
            ),
          ),
          SliderRow(
            label: 'Width',
            value: _width,
            min: _minSize,
            max: _maxSize,
            onChanged: _setWidth,
          ),
          SliderRow(
            label: 'Height',
            value: _height,
            min: _minSize,
            max: _maxSize,
            onChanged: _setHeight,
          ),
          SliderRow(
            label: 'Top-right radius',
            value: _radius,
            min: 0,
            max: _maxRadius,
            onChanged: _setRadius,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// Віджет без стану: рядок із підписом, поточним значенням і повзунком.
class SliderRow extends StatelessWidget {
  const SliderRow({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 170,
            child: Text('$label: ${value.round()}'),
          ),
          Expanded(
            child: Slider(
              value: value.clamp(min, max).toDouble(),
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
