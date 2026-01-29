// lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/trips.dart';
import '../widgets/package_card.dart';
import 'package_details.dart';
import '/screens/results_screen.dart';
import 'package:tours_and_travels/widgets/event_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String? selectedPlace;
  String? selectedType;
  String? selectedDuration; // store label: "1-3" etc
  int? selectedMonth;

  // Derived list of possible values (from mock data)
  late final List<String> places;
  late final List<String> types;

  List<TravelPackage> all = mockPackages;

  @override
  void initState() {
    super.initState();
    places = all.map((e) => e.place).toSet().toList();
    types = all.map((e) => e.type).toSet().toList();
  }

  // Display label for month
  String monthLabel(int m) {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return months[m - 1];
  }

  List<TravelPackage> get filtered {
    return all.where((t) {
      if (selectedPlace != null && selectedPlace!.isNotEmpty && t.place != selectedPlace) return false;
      if (selectedType != null && selectedType!.isNotEmpty && t.type != selectedType) return false;
      if (selectedDuration != null && selectedDuration!.isNotEmpty) {
        final label = selectedDuration!;
        if (label == '1-3' && !(t.durationDays >=1 && t.durationDays <=3)) return false;
        if (label == '4-6' && !(t.durationDays >=4 && t.durationDays <=6)) return false;
        if (label == '7+' && !(t.durationDays >=7)) return false;
      }
      if (selectedMonth != null && t.month != selectedMonth) return false;
      return true;
    }).toList();
  }

  // Show bottom sheet chooser
  void openChooser({required String title, required List<Widget> choices}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(top: 12, left: 16, right: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(10))),
              SizedBox(height: 12),
              Row(
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Spacer(),
                  TextButton(onPressed: () { Navigator.pop(context); }, child: Text('Close'))
                ],
              ),
              SizedBox(height: 8),
              ...choices,
              SizedBox(height: 18),
            ],
          ),
        );
      },
    );
  }

  Widget buildFilterPill({required String label, required VoidCallback onTap, bool active = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: active ? AppColors.primary : Colors.grey.shade300),
          boxShadow: active ? [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0,4))] : [],
        ),
        child: Row(
          children: [
            Text(label, style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w600)),
            SizedBox(width: 8),
            Icon(Icons.keyboard_arrow_down, size: 20, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }

  void _choosePlace() {
    openChooser(
      title: 'Select Place',
      choices: [
        for (final p in places)
          ListTile(
            title: Text(p),
            onTap: () {
              setState(() => selectedPlace = p);
              Navigator.pop(context);
            },
          ),
        ListTile(
          title: Text('Any'),
          onTap: () {
            setState(() => selectedPlace = null);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  void _chooseType() {
    openChooser(
      title: 'Select Type',
      choices: [
        for (final t in types)
          ListTile(
            title: Text(t),
            onTap: () {
              setState(() => selectedType = t);
              Navigator.pop(context);
            },
          ),
        ListTile(
          title: Text('Any'),
          onTap: () {
            setState(() => selectedType = null);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  void _chooseDuration() {
    final durations = ['1-3','4-6','7+'];
    openChooser(
      title: 'Select Duration (days)',
      choices: [
        for (final d in durations)
          ListTile(
            title: Text(d == '7+' ? '7+ days' : '$d days'),
            onTap: () {
              setState(() => selectedDuration = d);
              Navigator.pop(context);
            },
          ),
        ListTile(
          title: Text('Any'),
          onTap: () {
            setState(() => selectedDuration = null);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  void _chooseMonth() {
    final months = List.generate(12, (i) => i + 1);
    openChooser(
      title: 'Select Month',
      choices: [
        for (final m in months)
          ListTile(
            title: Text(monthLabel(m)),
            onTap: () {
              setState(() => selectedMonth = m);
              Navigator.pop(context);
            },
          ),
        ListTile(
          title: Text('Any'),
          onTap: () {
            setState(() => selectedMonth = null);
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  void _clearFilters() {
    setState(() {
      selectedPlace = null;
      selectedType = null;
      selectedDuration = null;
      selectedMonth = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final results = filtered;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Trip Explorer', style: TextStyle(color: AppColors.textDark)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Filter Panel
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0,6))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row: title + clear
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Find trips', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('Select options', style: TextStyle(color: AppColors.textLight)),
                        ],
                      ),
                      Spacer(),
                      TextButton(onPressed: _clearFilters, child: Text('Clear')),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Pills row
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      buildFilterPill(
                        label: selectedPlace ?? 'Place',
                        onTap: _choosePlace,
                        active: selectedPlace != null,
                      ),
                      buildFilterPill(
                        label: selectedType ?? 'Type',
                        onTap: _chooseType,
                        active: selectedType != null,
                      ),
                      buildFilterPill(
                        label: selectedDuration != null
                            ? (selectedDuration == '7+' ? '7+ days' : '${selectedDuration} days')
                            : 'Duration',
                        onTap: _chooseDuration,
                        active: selectedDuration != null,
                      ),
                      buildFilterPill(
                        label: selectedMonth != null ? monthLabel(selectedMonth!) : 'Month',
                        onTap: _chooseMonth,
                        active: selectedMonth != null,
                      ),
                    ],
                  ),


                  SizedBox(height: 12),

                  // Show count + Search button
                  Row(
                    children: [
                      Text('${results.length} trips', style: TextStyle(fontWeight: FontWeight.w600)),
                      Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResultsScreen(
                                results: filtered, // ✅ JUST PASS THE LIST
                              ),
                            ),
                          );
                        },


                        child: Text('Show Trips', style: TextStyle(color: Colors.white)),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
