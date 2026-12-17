import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'order_success_fail_screen_widget.dart'
    show OrderSuccessFailScreenWidget;
import 'package:flutter/material.dart';

class OrderSuccessFailScreenModel
    extends FlutterFlowModel<OrderSuccessFailScreenWidget> {
  ///  Local state fields for this page.

  String? luckyID;

  String? luckyMessage;

  String? campainText;

  bool isLoadingIndicator = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (generateluckyid)] action in OrderSuccessFailScreen widget.
  ApiCallResponse? apiResultLuckyDraw;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
