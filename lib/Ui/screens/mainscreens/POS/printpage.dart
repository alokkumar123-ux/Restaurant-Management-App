import 'package:flutter/material.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrinterHomePage extends StatefulWidget {
  const PrinterHomePage({super.key});

  @override
  State<PrinterHomePage> createState() => _PrinterHomePageState();
}

class _PrinterHomePageState extends State<PrinterHomePage> {
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;
  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _selectedDevice;
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    initBluetooth();
  }

  void initBluetooth() async {
    List<BluetoothDevice> devices = [];
    try {
      devices = await bluetooth.getBondedDevices();
    } catch (e) {
      print("Error getting bonded devices: $e");
    }

    bluetooth.onStateChanged().listen((state) {
      setState(() {
        _connected = state == BlueThermalPrinter.CONNECTED;
      });
    });

    setState(() {
      _devices = devices;
    });
  }

  void connect() async {
    if (_selectedDevice != null) {
      await bluetooth.connect(_selectedDevice!);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No device selected")));
    }
  }

  void disconnect() async {
    await bluetooth.disconnect();
  }

  void printSample() {
    bluetooth.printNewLine();
    bluetooth.printCustom("SIMPLE BILL", 1, 1);
    bluetooth.printNewLine();
    bluetooth.printLeftRight("Item", "Price", 1);
    bluetooth.printLeftRight("Burger", "Rs.99", 1);
    bluetooth.printLeftRight("Fries", "Rs.49", 1);
    bluetooth.printCustom("Total: Rs.148", 2, 2);
    bluetooth.printNewLine();
    bluetooth.printQRcode("https://example.com", 200, 200, 1);
    bluetooth.printNewLine();
    bluetooth.paperCut();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bluetooth Printer',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: yellowcolor,
        elevation: 2,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Select Printer:", style: theme.textTheme.titleMedium),
            SizedBox(height: 10.h),
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: DropdownButton<BluetoothDevice>(
                  value: _selectedDevice,
                  isExpanded: true,
                  underline: SizedBox(),
                  items: _devices
                      .map(
                        (device) => DropdownMenuItem(
                          child: Text(device.name ?? "Unknown"),
                          value: device,
                        ),
                      )
                      .toList(),
                  onChanged: (device) {
                    setState(() {
                      _selectedDevice = device;
                    });
                  },
                  hint: Text(
                    "Choose a device",
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _connected ? disconnect : connect,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: yellowcolor,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      textStyle: theme.textTheme.titleMedium,
                    ),
                    child: Text(_connected ? "Disconnect" : "Connect"),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _connected ? printSample : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      textStyle: theme.textTheme.titleMedium,
                    ),
                    child: Text("Print Sample"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
