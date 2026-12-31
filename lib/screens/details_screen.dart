import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import '../core/theme/app_colors.dart';
import '../models/planet_model.dart';

class DetailsScreen extends StatefulWidget {
  final PlanetModel planet;

  const DetailsScreen({super.key, required this.planet});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final Flutter3DController _controller = Flutter3DController();

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: '$label : ',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.white,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.planet;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 175,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Transform.flip(
                    flipY: true,
                    child: Image.asset(
                      'assets/header_moon.jpg',
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppColors.background,
                          Color(0xD90E0E0E),
                          Color(0x330E0E0E),
                        ],
                        stops: [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 44,
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.red,
                                    foregroundColor: AppColors.white,
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: const CircleBorder(),
                                  ),
                                  child: const Icon(Icons.arrow_back, size: 22),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    p.name,
                                    style: Theme.of(context).textTheme.titleLarge,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 44),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            p.title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 330,
              width: double.infinity,
              child: Flutter3DViewer(
                controller: _controller,
                src: p.model3d,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.about,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 18),
                  _statRow('Distance from Sun (km)', p.distanceFromSunKm),
                  _statRow('Length of Day (hours)', p.lengthOfDayHours),
                  _statRow('Orbital Period (Earth years)', p.orbitalPeriodYears),
                  _statRow('Radius (km)', p.radiusKm),
                  _statRow('Mass (kg)', p.massKg),
                  _statRow('Gravity (m/s²)', p.gravityMs2),
                  _statRow('Surface Area (km²)', p.surfaceAreaKm2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}