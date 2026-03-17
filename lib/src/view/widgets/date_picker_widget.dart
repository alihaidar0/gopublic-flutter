import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class DatePickerWidget extends StatelessWidget {
  const DatePickerWidget({
    Key? key,
    required this.deliveryDay,
    required this.label,
    required this.size,
    required this.onChanged,
  }) : super(key: key);

  final DateTime deliveryDay;
  final String label;
  final double size;
  final ValueChanged<DateTime> onChanged;

  String getText(dateTime) {
    if (dateTime == null) {
      return 'Select Date';
    } else {
      return DateFormat('dd/MM/yyyy').format(dateTime);
    }
  }

  Future pickDate(BuildContext context) async {
    final initialDate = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    final newDate = await showDatePicker(
      // initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      ),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (newDate == null) {
      return null;
    } else {
      return newDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
      child: MaterialButton(
        elevation: 0,
        padding: EdgeInsets.zero,
        onPressed: () => pickDate(context).then(
          (value) => onChanged(value),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: SvgPicture.asset(
                'assets/icons/drawer-icon/calendar.svg',
                height: 20,
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  label == ''?
                  getText(deliveryDay): label,
                  style: Theme.of(context).textTheme.headline5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
