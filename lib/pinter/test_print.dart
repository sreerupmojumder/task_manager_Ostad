import 'package:flutter/material.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';

// --- VIRTUAL & REAL PRINTER LOGIC CLASS ---
class TestPrint {
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;

  // Real printer-e print korar function
  void printToRealPrinter() async {
    if ((await bluetooth.isConnected) ?? false) {
      _generateInvoiceStructure(isVirtual: false);
    } else {
      print("Real printer connected nai!");
    }
  }

  // Printer chara computer/VS Code-e test korar function
  void printToDebugConsole() {
    _generateInvoiceStructure(isVirtual: true);
  }

  // Invoice er main design content (Common Structure)
  void _generateInvoiceStructure({required bool isVirtual}) {
    // Custom helper function to handle both real and console log
    void myPrintCustom(String text, int size, int alignment) {
      if (isVirtual) {
        String alignStr = alignment == 1
            ? "[CENTER]"
            : (alignment == 2 ? "[RIGHT]" : "[LEFT]");
        print("$alignStr (Size $size): $text");
      } else {
        bluetooth.printCustom(text, size, alignment);
      }
    }

    void myPrintLeftRight(String left, String right, int size) {
      if (isVirtual) {
        int spaceCount = 32 - (left.length + right.length);
        if (spaceCount < 1) spaceCount = 1;
        print("[LEFT] $left" + " " * spaceCount + "$right [RIGHT]");
      } else {
        bluetooth.printLeftRight(left, right, size);
      }
    }

    // --- DESIGN START ---
    if (isVirtual) print("\n=================================");
    if (isVirtual) print("=== VIRTUAL THERMAL RECEIPT ===");
    if (isVirtual) print("=================================");

    myPrintCustom("XYZ TECH LTD", 3, 1);
    myPrintCustom("123 Innovation Tower, Dhaka", 0, 1);
    myPrintCustom("BIN: 001234567-0101", 0, 1);
    myPrintCustom("--------------------------------", 1, 1);

    myPrintCustom("E-INVOICE / RECEIPT", 2, 1);
    myPrintLeftRight("Invoice: INV-2026-001", "", 0);
    myPrintLeftRight("Date: 16-07-2026", "", 0);
    myPrintLeftRight("Customer: Walk-in", "", 0);
    myPrintCustom("--------------------------------", 1, 1);

    myPrintLeftRight("Item Description", "Qty    Price", 1);
    myPrintCustom("- - - - - - - - - - - - - - - -", 1, 1);

    myPrintLeftRight("Wireless Mouse", "1 x   1,200", 0);
    myPrintLeftRight("Mechanical Keyboard", "1 x   3,500", 0);
    myPrintLeftRight("USB-C Hub 6-in-1", "2 x   1,500", 0);
    myPrintCustom("--------------------------------", 1, 1);

    myPrintLeftRight("Sub Total:", "7,700.00BDT", 1);
    myPrintLeftRight("VAT (5%):", "385.00BDT", 0);
    myPrintCustom("--------------------------------", 1, 1);

    myPrintLeftRight("GRAND TOTAL:", "8,085.00BDT", 2);
    myPrintCustom("--------------------------------", 1, 1);

    myPrintCustom("Thank You For Shopping!", 1, 1);

    if (isVirtual) {
      print("[QR CODE] https://nbr.gov.bd");
      print("=================================\n");
    } else {
      bluetooth.printQRcode("https://nbr.gov.bd", 200, 200, 1);
      bluetooth.printNewLine();
      bluetooth.printNewLine();
      bluetooth.paperCut();
    }
  }
}

// --- MAIN FLUTTER USER INTERFACE (UI) ---
class InvoicePrintPage extends StatefulWidget {
  const InvoicePrintPage({super.key});

  @override
  State<InvoicePrintPage> createState() => _InvoicePrintPageState();
}

class _InvoicePrintPageState extends State<InvoicePrintPage> {
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;
  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _device;
  bool _connected = false;
  TestPrint testPrint = TestPrint();

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Bluetooth device list load korar logic
  void initPlatformState() async {
    try {
      _devices = await bluetooth.getBondedDevices();
    } catch (e) {
      print("Bluetooth error: $e");
    }

    bluetooth.onStateChanged().listen((state) {
      switch (state) {
        case BlueThermalPrinter.CONNECTED:
          setState(() {
            _connected = true;
          });
          break;
        case BlueThermalPrinter.DISCONNECTED:
          setState(() {
            _connected = false;
          });
          break;
        default:
          break;
      }
    });

    if (mounted) setState(() {});
  }

  // Connect function
  void _connect() {
    if (_device != null) {
      bluetooth.connect(_device!).catchError((error) {
        setState(() => _connected = false);
      });
      setState(() => _connected = true);
    }
  }

  // Disconnect function
  void _disconnect() {
    bluetooth.disconnect();
    setState(() => _connected = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Invoice Thermal Print"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- BLUETOOTH DEVICE SELECTOR ---
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    const Text(
                      "Select Bluetooth Printer",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    DropdownButton<BluetoothDevice>(
                      items: _devices
                          .map(
                            (device) => DropdownMenuItem(
                              value: device,
                              child: Text(device.name ?? ""),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(() => _device = value),
                      value: _device,
                      hint: const Text("Choose a device"),
                      isExpanded: true,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: _connected ? _disconnect : _connect,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _connected
                                ? Colors.red
                                : Colors.green,
                          ),
                          child: Text(_connected ? "Disconnect" : "Connect"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // --- TESTING ACTION BUTTONS ---
            const Text(
              "Test Options:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // BUTTON 1: Printer chara computer e test korar jonno
            ElevatedButton.icon(
              onPressed: () {
                testPrint.printToDebugConsole();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Console checked! VS Code Editor-er niche Output/Debug Console dekhun।",
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.bug_report),
              label: const Text(
                "Test: Print in Debug Console (No Printer Required)",
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(15),
                backgroundColor: Colors.orange,
              ),
            ),
            const SizedBox(height: 15),

            // BUTTON 2: Real printer asle kaj korar jonno
            ElevatedButton.icon(
              onPressed: _connected
                  ? () => testPrint.printToRealPrinter()
                  : null,
              icon: const Icon(Icons.print),
              label: const Text("Print to Real Thermal Printer"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
