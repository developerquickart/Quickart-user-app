import '/components/empty_data_two_line_component/empty_data_two_line_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'lucky_draw_entry_screen_widget.dart' show LuckyDrawEntryScreenWidget;
import 'package:flutter/material.dart';

class LuckyDrawEntryScreenModel
    extends FlutterFlowModel<LuckyDrawEntryScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyDataTwoLineComponent component.
  late EmptyDataTwoLineComponentModel emptyDataTwoLineComponentModel;

  @override
  void initState(BuildContext context) {
    emptyDataTwoLineComponentModel =
        createModel(context, () => EmptyDataTwoLineComponentModel());
  }

  @override
  void dispose() {
    emptyDataTwoLineComponentModel.dispose();
  }
}
