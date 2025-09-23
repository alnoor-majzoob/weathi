import 'package:flutter/material.dart';
import 'package:weathi/presentation/util/build_ext.dart';

class ShowMoreDetailsButton extends StatelessWidget {
  final VoidCallback onClick;

  const ShowMoreDetailsButton({
    super.key,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick,
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.all(15),
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerLow.withOpacity(0.6),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Show more details',
                style: context.textTheme.titleSmall,
              ),
              const SizedBox(
                width: 12.5,
              ),
              const Icon(Icons.arrow_forward_rounded)
            ],
          ),
        ),
      ),
    );
  }
}
