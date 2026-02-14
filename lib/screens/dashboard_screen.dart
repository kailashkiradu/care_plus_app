import 'package:flutter/material.dart';
import '../widgets/vitals_chart.dart';
import '../widgets/gamified_health_card.dart';
import 'voice_assistant_screen.dart';
import '../widgets/animated_gradient_background.dart';
import '../widgets/glass_card.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.blueAccent.withOpacity(0.6),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: FloatingActionButton(
            backgroundColor: Colors.blue,
            child: Icon(Icons.smart_toy),
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => VoiceAssistantScreen(),
                  transitionsBuilder: (_, animation, __, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                ),
              );
            },
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(16),
            children: [
              Text(
                'Health Analytics',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: AnimatedMetricCard(
                      title: 'Avg BP',
                      value: '122/80',
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: AnimatedMetricCard(
                      title: 'Avg Sugar',
                      value: '145',
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GamifiedHealthCard(progress: 0.78),
              SizedBox(height: 20),
              VitalsChart(title: 'Weekly BP Trend'),
              SizedBox(height: 20),
              VitalsChart(title: 'Weekly Sugar Trend'),
              SizedBox(height: 20),
              GlassCard(
                child: ListTile(
                  leading: Icon(Icons.insights, color: Colors.white),
                  title: Text(
                    'AI Prediction',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    'Sugar may increase if diet unchanged',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              SizedBox(height: 12),
              AnimatedContainer(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: GlassCard(
                  child: ListTile(
                    leading: Icon(Icons.mic, color: Colors.white),
                    title: Text(
                      'Voice Assistant',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      'Ask your health assistant',
                      style: TextStyle(color: Colors.white70),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.white70,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (_, __, ___) => VoiceAssistantScreen(),
                          transitionsBuilder: (_, animation, __, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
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

class AnimatedMetricCard extends StatefulWidget {
  final String title;
  final String value;
  final Color color;

  AnimatedMetricCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  _AnimatedMetricCardState createState() => _AnimatedMetricCardState();
}

class _AnimatedMetricCardState extends State<AnimatedMetricCard>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );

    scaleAnimation = Tween(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.elasticOut));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: scaleAnimation,
      child: GlassCard(
        child: Column(
          children: [
            Text(widget.title, style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            Text(
              widget.value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
