import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItem extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final IconData icon;
  final VoidCallback onTap;
  final String? profileImagePath;

  const NotificationItem({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.onTap,
    this.icon = Icons.person,
    this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade300, width: 1.h),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 18.r,
              backgroundColor: Colors.transparent,
              backgroundImage: profileImagePath == null
                  ? null
                  : AssetImage(profileImagePath!),
              child: profileImagePath == null
                  ? Icon(icon, size: 26.sp, color: Colors.black87)
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Post: $post',
                    style: TextStyle(fontSize: 12.sp, color: Colors.black87),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_horiz, size: 20.sp, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
