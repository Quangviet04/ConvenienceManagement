import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/dashboard/provider/manager_dashboard_provider.dart';
import 'package:mobile_app/features/manager/inventory/provider/manager_inventory_provider.dart';
import 'package:mobile_app/features/manager/report/provider/manager_report_provider.dart';
import 'package:mobile_app/features/manager/staff/provider/manager_staff_provider.dart';
import 'package:provider/provider.dart';

import 'features/auth/provider/auth_provider.dart';
import 'features/auth/screen/login_screen.dart';
import 'features/cart/provider/cart_provider.dart';
import 'features/product/provider/product_provider.dart';
import 'features/order/provider/order_provider.dart';
import 'features/feedback/provider/feedback_provider.dart';
import 'features/customer/provider/customer_provider.dart';
import 'features/voucher/provider/voucher_provider.dart';
import 'features/staff/inventory/provider/inventory_provider.dart';
import 'features/staff/report/provider/report_provider.dart';
import 'features/staff/shift/provider/shift_provider.dart';
import 'features/staff/order/provider/staff_order_provider.dart';
import 'features/manager/product/provider/manager_product_provider.dart';
import 'features/manager/voucher/provider/manager_voucher_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        ChangeNotifierProvider(create: (_) => ProductProvider()),

        ChangeNotifierProvider(create: (_) => CartProvider()),

        ChangeNotifierProvider(create: (_) => OrderProvider()),

        ChangeNotifierProvider(create: (_) => FeedbackProvider()),

        ChangeNotifierProvider(create: (_) => CustomerProvider()),

        ChangeNotifierProvider(create: (_) => VoucherProvider()),

        ChangeNotifierProvider(create: (_) => InventoryProvider()),

        ChangeNotifierProvider(create: (_) => ReportProvider()),

        ChangeNotifierProvider(create: (_) => ShiftProvider()),

        ChangeNotifierProvider(create: (_) => StaffOrderProvider()),

        ChangeNotifierProvider(create: (_) => ManagerProductProvider()),

        ChangeNotifierProvider(create: (_) => ManagerInventoryProvider()),

        ChangeNotifierProvider(create: (_) => ManagerVoucherProvider()),

        ChangeNotifierProvider(create: (_) => ManagerStaffProvider()),

        ChangeNotifierProvider(create: (_) => ManagerReportProvider()),

        ChangeNotifierProvider(create: (_) => ManagerDashboardProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Convenience Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
