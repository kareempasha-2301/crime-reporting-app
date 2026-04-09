import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/auth_provider.dart';
import '../providers/crime_provider.dart';
import '../utils/app_localizations.dart';
import '../widgets/crime_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CrimeProvider>(context, listen: false).fetchCrimes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final crimeProvider = Provider.of<CrimeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localization.translate('app_name')),
        actions: [
          PopupMenuButton(
            icon: Icon(Icons.more_vert),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Row(
                  children: [
                    Icon(Icons.language, size: 20),
                    SizedBox(width: 10),
                    Text('Change Language'),
                  ],
                ),
                onTap: () {
                  Future.delayed(
                    Duration.zero,
                    () => Navigator.of(context).pushNamed('/language'),
                  );
                },
              ),
              PopupMenuItem(
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20),
                    SizedBox(width: 10),
                    Text(localization.translate('logout')),
                  ],
                ),
                onTap: () async {
                  await authProvider.logout();
                  Future.delayed(
                    Duration.zero,
                    () => Navigator.of(context).pushReplacementNamed('/login'),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: crimeProvider.getCrimeTypes().map((type) {
                final isSelected = crimeProvider.selectedFilter == type;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(
                      localization.translate(type.toLowerCase().replaceAll(' ', '_')),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      crimeProvider.applyFilter(type);
                    },
                    selectedColor: Colors.blue,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Divider(height: 1),
          // Crime List
          Expanded(
            child: crimeProvider.isLoading
                ? Center(child: CircularProgressIndicator())
                : crimeProvider.crimes.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inbox,
                              size: 80,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 20),
                            Text(
                              localization.translate('no_reports'),
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => crimeProvider.fetchCrimes(),
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: crimeProvider.crimes.length,
                          itemBuilder: (context, index) {
                            final crime = crimeProvider.crimes[index];
                            return CrimeCard(crime: crime);
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).pushNamed('/report');
        },
        backgroundColor: Colors.blue,
        icon: Icon(Icons.add, color: Colors.white),
        label: Text(
          localization.translate('report_crime'),
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
