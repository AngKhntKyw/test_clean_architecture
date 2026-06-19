import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_clean_architecture/core/widgets/errors_widget.dart';
import 'package:test_clean_architecture/core/widgets/loading_widget.dart';
import 'package:test_clean_architecture/features/booking/presentation/provider/booking_provider.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Page')),
      body: FutureBuilder(
        future: context.read<BookingProvider>().getBookings(),
        builder: (context, snapshot) {
          // waiting
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: LoadingWidget());
          }

          // error
          if (snapshot.hasError) {
            return ErrorsWidget(
              icon: Icons.error,
              errorMessage: snapshot.error.toString(),
            );
          }

          // empty
          if (snapshot.hasData && snapshot.data!.isEmpty) {
            return const Center(child: Text('No bookings available.'));
          }

          // data
          final bookings = snapshot.data;
          return ListView.builder(
            itemCount: bookings?.length ?? 0,
            itemBuilder: (context, index) {
              final booking = bookings![index];
              return ListTile(
                title: Text(booking.id.toString()),
                subtitle: Text(booking.serviceName),
              );
            },
          );
        },
      ),
    );
  }
}
