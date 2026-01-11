import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A dialog widget for QR code scanning
class ScanDialog extends StatelessWidget {
  const ScanDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      contentPadding: EdgeInsets.all(16.w),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Scan QR',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            width: 180.w,
            height: 180.w,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: const Icon(
              Icons.qr_code_scanner_rounded,
              color: Colors.white,
              size: 80,
            ),
          ),
          SizedBox(height: 16.h),
          const Text('Place the QR code inside the frame to scan.'),
          SizedBox(height: 12.h),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
