import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';

callToast(
  BuildContext context,
  String msg, {
  IconData? icon = null,
  Color color = CupertinoColors.secondarySystemBackground,
}) {
  Widget toast = Container(
    clipBehavior: Clip.antiAlias,
    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25.0),
      color: color,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon == null ? SizedBox() : Icon(icon),
        SizedBox(width: icon == null ? 0 : 12),
        Flexible(child: Text(msg, overflow: TextOverflow.ellipsis)),
      ],
    ),
  );

  FToast fToast = FToast();
  fToast.init(context);

  fToast.showToast(
    child: toast,
    gravity: ToastGravity.BOTTOM,
    toastDuration: Duration(seconds: 3),
    isDismissible: true,
  );
}
