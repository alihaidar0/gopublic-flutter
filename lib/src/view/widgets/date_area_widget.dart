import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateAreaWidget extends StatelessWidget {
  final DateTime date;
  final String area;
  final bool active;
  final bool pressed;

  const DateAreaWidget({
    Key? key,
    required this.date,
    required this.area,
    required this.active,
    required this.pressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: active
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.primaryContainer,
              ),
              color: active && pressed
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
            ),
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
            child: Text(
              DateFormat('yyyy/MM/dd').format(date),
              style: active
                  ? Theme.of(context).textTheme.headline6
                  : Theme.of(context).textTheme.headline6?.merge(
                        TextStyle(
                          color: Theme.of(context).colorScheme.primaryContainer,
                        ),
                      ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              area,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: active
                  ? Theme.of(context).textTheme.headline6
                  : Theme.of(context).textTheme.headline6?.merge(
                        TextStyle(
                          color: Theme.of(context).colorScheme.primaryContainer,
                        ),
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
