import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../generated/l10n.dart';
import '../../../../utils/utils.dart';

class AdvertisingPlanScreen extends StatelessWidget {
  const AdvertisingPlanScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final deviceData = DeviceData.init(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).myCampaigns),
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/icons/home.svg',
              height: 25,
              width: 25,
            ),
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/homePage',
                (Route<dynamic> route) => false,
              );
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 20),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.zero,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(height: 1, color: Colors.white),
            ),
          ),
        ),
        body: Container(
          height: deviceData.screenHeight,
          width: deviceData.screenWidth,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/img/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: Column(
              children: [
                TableCalendar<int>(
                  firstDay: DateTime(DateTime.now().year,
                      DateTime.now().month - 3, DateTime.now().day),
                  lastDay: DateTime(DateTime.now().year,
                      DateTime.now().month + 3, DateTime.now().day),
                  focusedDay: DateTime.now(),
                  // selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  // rangeStartDay: _rangeStart,
                  // rangeEndDay: _rangeEnd,
                  calendarFormat: CalendarFormat.month,
                  // rangeSelectionMode: _rangeSelectionMode,
                  // eventLoader: _getEventsForDay,
                  // startingDayOfWeek: StartingDayOfWeek.monday,
                  // calendarStyle: const CalendarStyle(
                  // Use `CalendarStyle` to customize the UI
                  // outsideDaysVisible: false,
                  // ),
                  // onDaySelected: (){},
                  // onRangeSelected: _onRangeSelected,
                  // onFormatChanged: (format) {
                  //   if (_calendarFormat != format) {
                  //     setState(() {
                  //       _calendarFormat = format;
                  //     });
                  //   }
                  // },
                  // onPageChanged: (focusedDay) {
                  //   _focusedDay = focusedDay;
                  // },
                ),
                const SizedBox(height: 8.0),
                // Expanded(
                //   child: ValueListenableBuilder<List<Event>>(
                //     valueListenable: _selectedEvents,
                //     builder: (context, value, _) {
                //       return ListView.builder(
                //         itemCount: value.length,
                //         itemBuilder: (context, index) {
                //           return Container(
                //             margin: const EdgeInsets.symmetric(
                //               horizontal: 12.0,
                //               vertical: 4.0,
                //             ),
                //             decoration: BoxDecoration(
                //               border: Border.all(),
                //               borderRadius: BorderRadius.circular(12.0),
                //             ),
                //             child: ListTile(
                //               onTap: () => print('${value[index]}'),
                //               title: Text('${value[index]}'),
                //             ),
                //           );
                //         },
                //       );
                //     },
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
