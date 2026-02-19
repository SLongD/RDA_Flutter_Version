import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/notification_view_model.dart';
import 'package:provider/provider.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<StatefulWidget> createState() => _NotificationView();
}

class _NotificationView extends State<NotificationView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<NotificationItem> notifications = [
    NotificationItem(
      name: "Y Meng Sea",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Y Meng Sea from PVH class I...",
      timeAgo: "1 hour ago",
      avatarUrl: "",
      isRead: true,
    ),
    NotificationItem(
      name: "Norn So Chetra(SU25)",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Norn So Chetra from KPS clas...",
      timeAgo: "1 hour ago",
      avatarUrl: "",
      isRead: true,
    ),
    NotificationItem(
      name: "Nhanh Kimson",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Nhanh Kimson from PVH clas...",
      timeAgo: "2 hour ago",
      avatarUrl: "",
      isRead: false,
    ),
    NotificationItem(
      name: "Thun Mengse",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Thun Mengse from BTB class...",
      timeAgo: "3 hour ago",
      avatarUrl: "",
      isRead: true,
    ),
    NotificationItem(
      name: "Tun Seng Nguon",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Tun Seng Nguon from PVh cl...",
      timeAgo: "4 hour ago",
      avatarUrl: "",
      isRead: false,
    ),
    NotificationItem(
      name: "Chuo Chhungsim",
      message: "Dear teacher SOK POLEN and teacher Von Tavan my name is Chuo Chhungsim from PP cla...",
      timeAgo: "5 hour ago",
      avatarUrl: "",
      isRead: true,
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (var notification in notifications) {
        notification.isRead = true;
      }
    });
  }

 void _setIsRead(int index) {
  setState(() {
    if (index >= 0 && index < notifications.length) {
      notifications[index].isRead = true;
    }
  });
}

  int unreadCounter = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  final notificationVM  = NotificationViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                labelColor: Colors.lightBlue,
                unselectedLabelColor: Colors.grey,
                labelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                indicatorColor: Colors.lightBlue,
                indicatorWeight: 3,
                tabs: const [
                  Tab(text: "All"),
                  Tab(text: "Permission"),
                  Tab(text: "Leave"),
                  Tab(text: "Overtime"),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Recents header with Mark all as read
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Recents",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                TextButton(
                  onPressed: _markAllAsRead,
                  child: const Text(
                    "Mark all as read",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Notification list
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildNotificationList(),
                _buildNotificationList(),
                _buildNotificationList(),
                _buildNotificationList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        if (!notification.isRead){
          unreadCounter++;
        }
        return _buildNotificationCard(notification, index);
      },
    );
  }

  Widget _buildNotificationCard(NotificationItem notification, int index) {
    return InkWell(
      onTap: () {
        _setIsRead(index); 
        // Navigate or perform other actions
      },
      child:Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.white: Colors.lightBlue.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey[300],
              child: Text(
                notification.name[0],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Text(
                        notification.timeAgo,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.message,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}

class NotificationItem {
  final String name;
  final String message;
  final String timeAgo;
  final String avatarUrl;
  bool isRead;

  NotificationItem({
    required this.name,
    required this.message,
    required this.timeAgo,
    required this.avatarUrl,
    required this.isRead,
  });
}