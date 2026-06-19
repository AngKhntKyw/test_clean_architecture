import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_clean_architecture/core/utils/snackbars.dart';
import 'package:test_clean_architecture/core/widgets/loading_widget.dart';
import 'package:test_clean_architecture/features/booking/date/model/booking.dart';
import 'package:test_clean_architecture/features/booking/presentation/provider/booking_provider.dart';
import 'package:test_clean_architecture/features/booking/presentation/widgets/text_fields.dart';

class AddBookingPage extends StatefulWidget {
  const AddBookingPage({super.key});

  @override
  State<AddBookingPage> createState() => _AddBookingPageState();
}

class _AddBookingPageState extends State<AddBookingPage> {
  void addBooking() async {
    final result = await context.read<BookingProvider>().addBooking(
      booking: Booking(id: 0, serviceName: "serviceName"),
    );

    if (mounted) {
      if (result) {
        showSuccessSnackBar(context, "Booking added successfully!");
      } else {
        showErrorSnackBar(
          context,
          context.read<BookingProvider>().errorMessage ?? "Fail",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Booking Page')),
      body: Column(
        children: [
          TextFields(hintText: "ID"),
          TextFields(hintText: "Service Name"),
          ElevatedButton(
            onPressed: () => addBooking(),
            child: context.watch<BookingProvider>().isLoading
                ? LoadingWidget()
                : Text('Submit Booking'),
          ),
        ],
      ),
    );
  }
}
