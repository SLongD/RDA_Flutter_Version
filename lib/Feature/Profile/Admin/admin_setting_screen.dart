import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AdminSettingScreen extends StatefulWidget {
  const AdminSettingScreen({super.key});

  @override
  State<AdminSettingScreen> createState() => _AdminSettingScreen();
}

class _AdminSettingScreen extends State<AdminSettingScreen> {

  bool isOpen = false;
  bool isOpen1= false;

  @override
  void initState(){
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      backgroundColor: Colors.grey.shade100,
      body: CustomScrollView(  
        slivers: [
          // SliverAppBar(
          //   floating: true,
          //   pinned: true,
          //   backgroundColor: Colors.grey.shade100,
          //   surfaceTintColor: Colors.transparent,
          // ),
          
          // Body content as SliverList
          SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                SizedBox(height: MediaQuery.of(context).padding.top),
                //Title App Bar
                const Text("Profile",style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),

                SizedBox(height:20),
                // Profile Card
                
                SizedBox(height: 25),
                
                
                // Policies Section
                Text("Policies",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                ),
                SizedBox(height: 10),
                
                // Expansion Tile 1
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      leading: Icon(LucideIcons.clock, color: Colors.orange),
                      onExpansionChanged: (value) {
                        setState(() {
                          isOpen = value;
                        });
                      },
                      title: Text(
                        "Check-In/Out Rules",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      subtitle: Text(
                        "Attendance Information",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      trailing: AnimatedRotation(
                        turns: isOpen ? 0.5 : 0,
                        duration: Duration(milliseconds: 200),
                        child: Icon(Icons.keyboard_arrow_down),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.grey,
                                width: 1,
                              )
                            ),
                            child: Column(
                              children: [
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                
                // Expansion Tile 2
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent, 
                    ),
                    child: ExpansionTile(
                      leading: Icon(Icons.arrow_circle_right_rounded),
                      onExpansionChanged: (value) {
                        setState(() {
                          isOpen1 = value;
                        });
                      },
                      title: Text(
                        "Check-In/Out Rules",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      subtitle: Text(
                        "Attendance Information",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      trailing: AnimatedRotation(
                        turns: isOpen1 ? 0.5 : 0,
                        duration: Duration(milliseconds: 200),
                        child: Icon(Icons.keyboard_arrow_down),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Colors.grey,
                                width: 1,
                              )
                            ),
                            child: Column(
                              children: [
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                                _buildRuleRow("Week day: The extra class research 06:20PM - 8:30AM"),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                
                // Sign Out Button
                ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout_sharp, 
                        size: 16,
                        color: Colors.white,
                      ),
                      SizedBox(width: 15),
                      Text("Sign Out",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 20), // Bottom padding
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(Icons.lock_clock, color: Colors.lightBlue, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(text,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey
              ),
            )
          ),
        ],
      ),
    );
  }
}



