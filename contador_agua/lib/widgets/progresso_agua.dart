import 'package:material_ui/material_ui.dart';

class ProgressoAgua extends StatelessWidget {
  const ProgressoAgua({super.key, required this.total, required this.meta});

  final int total;
  final int meta;

  @override
  Widget build(BuildContext context) {
    final progresso = (total / meta).clamp(0.0, 1.0);

    return Column(
      children: [
        Text('$total ml', style: Theme.of(context).textTheme.displayMedium),
        Text('Meta: $meta ml'),
        const SizedBox(height: 16),
        LinearProgressIndicator(value: progresso, minHeight: 12),
        const SizedBox(height: 8),
        Text(total >= meta ? 'Meta batida!' : 'Faltam ${meta - total} ml'),
      ],
    );
  }
}