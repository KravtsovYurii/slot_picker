import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:slot_picker/ingection.dart';
import 'presentation/bloc/booking_bloc.dart';
import 'presentation/bloc/booking_event.dart';
import 'presentation/pages/booking_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('uk', null);
  setupDependencies();
  runApp(const SlotPickerApp());
}

class SlotPickerApp extends StatelessWidget {
  const SlotPickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Slot Picker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: BlocProvider(
        create: (_) => sl<BookingBloc>()..add(const LoadSchedule()),
        child: const BookingPage(),
      ),
    );
  }
}
