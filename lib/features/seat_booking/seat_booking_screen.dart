import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/constants/app_icons.dart';
import 'package:movies/core/seat_booking/model/seat_booking_layout_model.dart';
import 'package:movies/core/seat_booking/seat_booking_utils/seat_state.dart';
import 'package:movies/core/seat_booking/widgets/seat_layout_widget.dart';
import 'package:movies/core/widgets/button.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:nb_utils/nb_utils.dart';

class SeatBookingScreen extends StatefulWidget {
  final MovieModel movie;
  const SeatBookingScreen({super.key, required this.movie});

  @override
  State<SeatBookingScreen> createState() => _SeatBookingScreenState();
}

class _SeatBookingScreenState extends State<SeatBookingScreen> {
  Set<SeatNumber> selectedSeats = {};
  late List<List<SeatState>> seatArrangement;

  @override
  void initState() {
    super.initState();
    _initializeSeatArrangement();
  }

  void _initializeSeatArrangement() {
    seatArrangement = List.generate(
      10,
      (row) => List.generate(26, (col) {
        if (col == 5 || col == 20) {
          return SeatState.empty;
        }
        if (row < 4 && (col == 0 || col == 25)) {
          return SeatState.empty;
        }
        if (row == 0 && (col < 3 || col > 22)) {
          return SeatState.empty;
        }
        List<SeatState> statesOtherThanEmpty = [
          SeatState.disabled,
          SeatState.sold,
          SeatState.unselected,
        ];
        return statesOtherThanEmpty[Random().nextInt(3)];
      }),
    );
  }

  void onSeatStateChanged(int rowI, int colI, SeatState seatState) {
    setState(() {
      if (seatState == SeatState.selected) {
        selectedSeats.add(SeatNumber(rowI: rowI, colI: colI));
      } else {
        selectedSeats.remove(SeatNumber(rowI: rowI, colI: colI));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
            )),
        centerTitle: true,
        title: Text(
          widget.movie.title,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 16,
            ),
            SvgPicture.asset(AppIcons.screenIcon),
            Text(
              "SCREEN",
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.grey, fontSize: 8.0),
            ),
            const SizedBox(
              height: 32,
            ),
            Flexible(
              child: SizedBox(
                width: double.infinity,
                height: 500,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SeatLayoutWidget(
                    onSeatStateChanged: onSeatStateChanged,
                    stateModel: SeatLayoutStateModel(
                      rows: 10,
                      cols: 26,
                      seatSvgSize: 15,
                      pathSelectedSeat: AppIcons.seatSelectedIcon,
                      pathDisabledSeat: AppIcons.seatDisabledIcon,
                      pathSoldSeat: AppIcons.seatVipIcon,
                      pathUnSelectedSeat: AppIcons.seatRegularIcon,
                      currentSeatsState: seatArrangement,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      iconWidget(
                        icon: AppIcons.seatSelectedIcon,
                        text: "Selected",
                      ),
                      iconWidget(
                        icon: AppIcons.seatDisabledIcon,
                        text: "Not Available",
                      ),
                    ],
                  ),
                  10.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      iconWidget(
                        icon: AppIcons.seatVipIcon,
                        text: "VIP(\$200)",
                      ),
                      iconWidget(
                        icon: AppIcons.seatRegularIcon,
                        text: "Regular(\$100)",
                      ),
                    ],
                  ),
                  20.height,
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: AppColors.lightGreyColor.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(5)),
                    child: Text("Selected Seats: ${selectedSeats.length}"),
                  ),
                  const SizedBox(height: 20),
                  MyButton(text: "Proceed to Pay", onTap: () {})
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row iconWidget({required String icon, required String text}) {
    return Row(
      children: [
        SvgPicture.asset(icon),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class SeatNumber {
  final int rowI;
  final int colI;

  const SeatNumber({required this.rowI, required this.colI});

  @override
  bool operator ==(Object other) {
    return rowI == (other as SeatNumber).rowI && colI == other.colI;
  }

  @override
  int get hashCode => rowI.hashCode ^ colI.hashCode;

  @override
  String toString() {
    return '[$rowI][$colI]';
  }
}
