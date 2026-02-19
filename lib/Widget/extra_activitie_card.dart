

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';

class ExtraActivitieCard extends StatelessWidget {

  const ExtraActivitieCard({super.key});

  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus = RequestStatusColor.fromStatus("Approved");
    return LayoutBuilder(builder: (context, constraints) {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey.shade100,
            width: 1,
          )
        ),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Text('Date',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Text('Apr 23, 2026',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colorStatus.getStatusBackgroundColor(),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Text("Overtime",
                    style: TextStyle(
                      color: colorStatus.getStatusColor(),
                    ),
                  ),
                )
              ],
            ),
            Divider(
              height: 2,
              color: Colors.grey,
            ),
            Row(
              children: [
                Column(
                  children: [
                    Text('Instrutor Name',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Text('Seyha',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    Text('Attendee',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Text('100',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    Text('Type',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    Text('Weekend',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      );
    }
    );
  }

}