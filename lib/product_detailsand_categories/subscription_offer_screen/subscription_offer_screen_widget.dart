import '/backend/api_requests/api_calls.dart';
import '/components/empty_data_two_line_component/empty_data_two_line_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/backend/schema/structs/index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subscription_offer_screen_model.dart';
export 'subscription_offer_screen_model.dart';

class SubscriptionOfferScreenWidget extends StatefulWidget {
  const SubscriptionOfferScreenWidget({super.key});

  static String routeName = 'subscriptionOfferScreen';
  static String routePath = '/subscriptionOfferScreen';

  @override
  State<SubscriptionOfferScreenWidget> createState() =>
      _SubscriptionOfferScreenWidgetState();
}

class _SubscriptionOfferScreenWidgetState
    extends State<SubscriptionOfferScreenWidget> {
  late SubscriptionOfferScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubscriptionOfferScreenModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'subscriptionOfferScreen'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return FutureBuilder<ApiCallResponse>(
      future: (_model.apiRequestCompleter ??= Completer<ApiCallResponse>()
            ..complete(QuickartGroup.freedeliveryproductsCall.call(
              userid: FFAppState().userID,
              storeid: getJsonField(
                FFAppState().zoneInfo,
                r'''$.store_id''',
              ).toString(),
              zoneid: getJsonField(
                FFAppState().zoneInfo,
                r'''$.zone_id''',
              ).toString(),
              platform: FFAppState().platform,
            )))
          .future,
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FFAppConstants.whiteColor,
            body: Center(
              child: SizedBox(
                width: 60.0,
                height: 60.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(0xFF2E317E),
                  ),
                ),
              ),
            ),
          );
        }
        final subscriptionOfferScreenFreedeliveryproductsResponse =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FFAppConstants.whiteColor,
            appBar: AppBar(
              backgroundColor: FFAppConstants.appBarColor,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                icon: Icon(
                  Icons.chevron_left,
                  color: FFAppConstants.appBarIconandTitleColor,
                  size: FFAppConstants.appBarIconFont.toDouble(),
                ),
                onPressed: () async {
                  logFirebaseEvent('SUBSCRIPTION_OFFER_SCREEN_chevron_left_I');
                  logFirebaseEvent('IconButton_navigate_back');
                  context.pop();
                },
              ),
              title: Text(
                'Subscription',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: FFAppConstants.appBarIconandTitleColor,
                      fontSize: FFAppConstants.appBartitleFont.toDouble(),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Stack(
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if ((getJsonField(
                                    subscriptionOfferScreenFreedeliveryproductsResponse
                                        .jsonBody,
                                    r'''$.delivery_banner''',
                                  ) !=
                                  null) &&
                              (QuickartGroup.freedeliveryproductsCall
                                      .deliveryBaner(
                                        subscriptionOfferScreenFreedeliveryproductsResponse
                                            .jsonBody,
                                      )!
                                      .length >
                                  0))
                            Align(
                              alignment: AlignmentDirectional(0.0, 1.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width,
                                height: MediaQuery.sizeOf(context).width,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(0.0),
                                ),
                                child: Builder(
                                  builder: (context) {
                                    final imageLis = getJsonField(
                                      subscriptionOfferScreenFreedeliveryproductsResponse
                                          .jsonBody,
                                      r'''$.delivery_banner''',
                                    ).toList();

                                    return Stack(
                                      children: [
                                        PageView.builder(
                                          controller:
                                              _model.pageViewController ??=
                                                  PageController(
                                                      initialPage: max(
                                                          0,
                                                          min(
                                                              0,
                                                              imageLis.length -
                                                                  1))),
                                          scrollDirection: Axis.horizontal,
                                          itemCount: imageLis.length,
                                          itemBuilder:
                                              (context, imageLisIndex) {
                                            final imageLisItem =
                                                imageLis[imageLisIndex];
                                            return ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0.0),
                                              child: CachedNetworkImage(
                                                fadeInDuration:
                                                    Duration(milliseconds: 500),
                                                fadeOutDuration:
                                                    Duration(milliseconds: 500),
                                                imageUrl: getJsonField(
                                                  imageLisItem,
                                                  r'''$.banner_image''',
                                                ).toString(),
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                        .width,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                        .width,
                                                fit: BoxFit.contain,
                                                errorWidget: (context, error,
                                                        stackTrace) =>
                                                    Image.asset(
                                                  'assets/images/error_image.png',
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                          .width,
                                                  height:
                                                      MediaQuery.sizeOf(context)
                                                          .width,
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 1.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 2.0),
                                            child: smooth_page_indicator
                                                .SmoothPageIndicator(
                                              controller: _model
                                                      .pageViewController ??=
                                                  PageController(
                                                      initialPage: max(
                                                          0,
                                                          min(
                                                              0,
                                                              imageLis.length -
                                                                  1))),
                                              count: imageLis.length,
                                              axisDirection: Axis.horizontal,
                                              onDotClicked: (i) async {
                                                await _model.pageViewController!
                                                    .animateToPage(
                                                  i,
                                                  duration: Duration(
                                                      milliseconds: 500),
                                                  curve: Curves.ease,
                                                );
                                                safeSetState(() {});
                                              },
                                              effect: smooth_page_indicator
                                                  .ExpandingDotsEffect(
                                                expansionFactor: 3.0,
                                                spacing: 5.0,
                                                radius: 16.0,
                                                dotWidth: 8.0,
                                                dotHeight: 5.0,
                                                dotColor: Color(0xFFE0E0E0),
                                                activeDotColor:
                                                    Color(0xFF2E317E),
                                                paintStyle: PaintingStyle.fill,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 10.0),
                            child: Builder(
                              builder: (context) {
                                final repeatList =
                                    QuickartGroup.freedeliveryproductsCall
                                            .data(
                                              subscriptionOfferScreenFreedeliveryproductsResponse
                                                  .jsonBody,
                                            )
                                            ?.toList() ??
                                        [];
                                if (repeatList.isEmpty) {
                                  return Center(
                                    child: EmptyDataTwoLineComponentWidget(
                                      title: FFAppState().productMsg,
                                      msg: ' ',
                                      isShop: 1,
                                    ),
                                  );
                                }

                                return RefreshIndicator(
                                  onRefresh: () async {
                                    logFirebaseEvent(
                                        'SUBSCRIPTION_OFFER_SCREEN_ListView_lduo8');
                                    logFirebaseEvent(
                                        'ListView_refresh_database_request');
                                    safeSetState(() =>
                                        _model.apiRequestCompleter = null);
                                    await _model.waitForApiRequestCompleted();
                                  },
                                  child: ListView.separated(
                                    padding: EdgeInsets.fromLTRB(
                                      0,
                                      0,
                                      0,
                                      30.0,
                                    ),
                                    primary: false,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: repeatList.length,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(height: 5.0),
                                    itemBuilder: (context, repeatListIndex) {
                                      final repeatListItem =
                                          repeatList[repeatListIndex];
                                      return Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            5.0, 0.0, 5.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            logFirebaseEvent(
                                                'SUBSCRIPTION_OFFER_SCREEN_Container_2y27');
                                            logFirebaseEvent(
                                                'Container_navigate_to');

                                            context.pushNamed(
                                                ProductDetailsScreenWidget
                                                    .routeName);

                                            logFirebaseEvent(
                                                'Container_update_app_state');
                                            FFAppState().productID =
                                                getJsonField(
                                              repeatListItem,
                                              r'''$.product_id''',
                                            ).toString();
                                            FFAppState().productName =
                                                getJsonField(
                                              repeatListItem,
                                              r'''$.product_name''',
                                            ).toString();
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'Container_custom_action');
                                            await actions.facebookEventClass(
                                              getJsonField(
                                                repeatListItem,
                                                r'''$.product_id''',
                                              ).toString(),
                                              getJsonField(
                                                repeatListItem,
                                                r'''$.product_name''',
                                              ).toString(),
                                              'product detail',
                                              getJsonField(
                                                repeatListItem,
                                                r'''$.price''',
                                              ),
                                              0,
                                              getJsonField(
                                                repeatListItem,
                                                r'''$.mrp''',
                                              ),
                                              'productdetail',
                                              FFAppState().emptyJson,
                                              ' ',
                                              ' ',
                                              ' ',
                                              ' ',
                                              ' ',
                                            );
                                            logFirebaseEvent(
                                                'Container_google_analytics_event');
                                            logFirebaseEvent(
                                                'ProductDetailScreenAnalytics');
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            height: 155.0,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: FFAppConstants
                                                    .lightGreyColor,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(5.0, 0.0, 5.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    child: Image.network(
                                                      getJsonField(
                                                        repeatListItem,
                                                        r'''$.product_image''',
                                                      ).toString(),
                                                      width: 100.0,
                                                      height: 100.0,
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Stack(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      2.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          2.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceEvenly,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width -
                                                                        200,
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          3.0,
                                                                          0.0,
                                                                          2.0,
                                                                          0.0),
                                                                      child:
                                                                          Text(
                                                                        getJsonField(
                                                                          repeatListItem,
                                                                          r'''$.product_name''',
                                                                        )
                                                                            .toString()
                                                                            .maybeHandleOverflow(
                                                                              maxChars: 60,
                                                                              replacement: '…',
                                                                            ),
                                                                        textAlign:
                                                                            TextAlign.start,
                                                                        maxLines:
                                                                            2,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.montserrat(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FFAppConstants.blackColor0A0A0A,
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            3.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        RichText(
                                                                          textScaler:
                                                                              MediaQuery.of(context).textScaler,
                                                                          text:
                                                                              TextSpan(
                                                                            children: [
                                                                              TextSpan(
                                                                                text: getJsonField(
                                                                                  repeatListItem,
                                                                                  r'''$.quantity''',
                                                                                ).toString(),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.montserrat(
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: FFAppConstants.blackColor0A0A0A,
                                                                                      fontSize: 11.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              TextSpan(
                                                                                text: ' ',
                                                                                style: GoogleFonts.montserrat(
                                                                                  color: FFAppConstants.blackColor0A0A0A,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontSize: 10.0,
                                                                                ),
                                                                              ),
                                                                              TextSpan(
                                                                                text: getJsonField(
                                                                                  repeatListItem,
                                                                                  r'''$.unit''',
                                                                                ).toString(),
                                                                                style: GoogleFonts.montserrat(),
                                                                              ),
                                                                              TextSpan(
                                                                                text: '',
                                                                                style: GoogleFonts.montserrat(
                                                                                  color: FFAppConstants.indigoColor,
                                                                                  fontWeight: FontWeight.w500,
                                                                                  fontSize: 12.0,
                                                                                ),
                                                                              )
                                                                            ],
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.montserrat(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 12.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              10.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                              RichText(
                                                                            textScaler:
                                                                                MediaQuery.of(context).textScaler,
                                                                            text:
                                                                                TextSpan(
                                                                              children: [
                                                                                TextSpan(
                                                                                  text: 'AED ',
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.montserrat(
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        color: FFAppConstants.blackColor0A0A0A,
                                                                                        fontSize: 12.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: functions.setDecimalValue(getJsonField(
                                                                                    repeatListItem,
                                                                                    r'''$.price''',
                                                                                  ).toString())!,
                                                                                  style: GoogleFonts.montserrat(
                                                                                    color: FFAppConstants.blackColor0A0A0A,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontSize: 12.0,
                                                                                  ),
                                                                                )
                                                                              ],
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.montserrat(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    fontSize: 12.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        if (getJsonField(
                                                                              repeatListItem,
                                                                              r'''$.mrp''',
                                                                            ) !=
                                                                            getJsonField(
                                                                              repeatListItem,
                                                                              r'''$.price''',
                                                                            ))
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                10.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                RichText(
                                                                              textScaler: MediaQuery.of(context).textScaler,
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: 'AED ',
                                                                                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                          font: GoogleFonts.montserrat(
                                                                                            fontWeight: FontWeight.w600,
                                                                                            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          ),
                                                                                          color: FFAppConstants.blackColor666666,
                                                                                          fontSize: 10.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                          decoration: TextDecoration.lineThrough,
                                                                                        ),
                                                                                  ),
                                                                                  TextSpan(
                                                                                    text: getJsonField(
                                                                                      repeatListItem,
                                                                                      r'''$.mrp''',
                                                                                    ).toString(),
                                                                                    style: GoogleFonts.montserrat(
                                                                                      color: FFAppConstants.blackColor666666,
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontSize: 10.0,
                                                                                      decoration: TextDecoration.lineThrough,
                                                                                    ),
                                                                                  )
                                                                                ],
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.montserrat(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      fontSize: 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Builder(
                                                                    builder:
                                                                        (context) {
                                                                      if (FFAppConstants
                                                                              .stockNotify !=
                                                                          getJsonField(
                                                                            repeatListItem,
                                                                            r'''$.stock''',
                                                                          ).toString()) {
                                                                        return Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              10.0),
                                                                          child:
                                                                              Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.start,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.center,
                                                                            children:
                                                                                [
                                                                              if ((FFAppConstants.subscriptionAvailability ==
                                                                                      getJsonField(
                                                                                        repeatListItem,
                                                                                        r'''$.availability''',
                                                                                      ).toString()) ||
                                                                                  (FFAppConstants.allAvailability ==
                                                                                      getJsonField(
                                                                                        repeatListItem,
                                                                                        r'''$.availability''',
                                                                                      ).toString()))
                                                                                Align(
                                                                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                  child: Material(
                                                                                    color: Colors.transparent,
                                                                                    elevation: 0.0,
                                                                                    shape: RoundedRectangleBorder(
                                                                                      borderRadius: BorderRadius.circular(8.0),
                                                                                    ),
                                                                                    child: Container(
                                                                                      width: MediaQuery.sizeOf(context).width < 370.0 ? 125.0 : 145.0,
                                                                                      decoration: BoxDecoration(
                                                                                        borderRadius: BorderRadius.circular(8.0),
                                                                                      ),
                                                                                      child: Visibility(
                                                                                        visible: (FFAppConstants.subscriptionAvailability ==
                                                                                                getJsonField(
                                                                                                  repeatListItem,
                                                                                                  r'''$.availability''',
                                                                                                ).toString()) ||
                                                                                            (FFAppConstants.allAvailability ==
                                                                                                getJsonField(
                                                                                                  repeatListItem,
                                                                                                  r'''$.availability''',
                                                                                                ).toString()),
                                                                                        child: Builder(
                                                                                          builder: (context) {
                                                                                            if ((FFAppConstants.isSubcribe !=
                                                                                                    getJsonField(
                                                                                                      repeatListItem,
                                                                                                      r'''$.isSubscription''',
                                                                                                    ).toString()) &&
                                                                                                (FFAppState().qtyZeroCheck !=
                                                                                                    getJsonField(
                                                                                                      repeatListItem,
                                                                                                      r'''$.subcartQty''',
                                                                                                    ))) {
                                                                                              return Align(
                                                                                                alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                child: InkWell(
                                                                                                  splashColor: Colors.transparent,
                                                                                                  focusColor: Colors.transparent,
                                                                                                  hoverColor: Colors.transparent,
                                                                                                  highlightColor: Colors.transparent,
                                                                                                  onTap: () async {
                                                                                                    logFirebaseEvent('SUBSCRIPTION_OFFER_SCREEN_Container_7h7m');
                                                                                                    if (getJsonField(
                                                                                                          FFAppState().appInfo,
                                                                                                          r'''$.user_type''',
                                                                                                        ) !=
                                                                                                        null) {
                                                                                                      logFirebaseEvent('Container_navigate_to');

                                                                                                      context.pushNamed(DailyCartScreenWidget.routeName);
                                                                                                    } else {
                                                                                                      logFirebaseEvent('Container_navigate_to');

                                                                                                      context.pushNamed(CartSubscriptionScreenWidget.routeName);
                                                                                                    }
                                                                                                  },
                                                                                                  child: Material(
                                                                                                    color: Colors.transparent,
                                                                                                    elevation: 2.0,
                                                                                                    shape: RoundedRectangleBorder(
                                                                                                      borderRadius: BorderRadius.only(
                                                                                                        topLeft: Radius.circular(8.0),
                                                                                                        topRight: Radius.circular(8.0),
                                                                                                        bottomLeft: Radius.circular(8.0),
                                                                                                        bottomRight: Radius.circular(8.0),
                                                                                                      ),
                                                                                                    ),
                                                                                                    child: Container(
                                                                                                      width: double.infinity,
                                                                                                      height: 35.0,
                                                                                                      decoration: BoxDecoration(
                                                                                                        color: FFAppConstants.yellowColor,
                                                                                                        borderRadius: BorderRadius.only(
                                                                                                          topLeft: Radius.circular(8.0),
                                                                                                          topRight: Radius.circular(8.0),
                                                                                                          bottomLeft: Radius.circular(8.0),
                                                                                                          bottomRight: Radius.circular(8.0),
                                                                                                        ),
                                                                                                        border: Border.all(
                                                                                                          color: FFAppConstants.yellowDDC66C,
                                                                                                        ),
                                                                                                      ),
                                                                                                      child: Align(
                                                                                                        alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                        child: Text(
                                                                                                          'SUBSCRIBED',
                                                                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                font: GoogleFonts.montserrat(
                                                                                                                  fontWeight: FontWeight.w600,
                                                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                ),
                                                                                                                color: FFAppConstants.blackColor0A0A0A,
                                                                                                                fontSize: MediaQuery.sizeOf(context).width < 375.0 ? 8.0 : 11.0,
                                                                                                                letterSpacing: 0.0,
                                                                                                                fontWeight: FontWeight.w600,
                                                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                              ),
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            } else {
                                                                                              return Align(
                                                                                                alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                child: InkWell(
                                                                                                  splashColor: Colors.transparent,
                                                                                                  focusColor: Colors.transparent,
                                                                                                  hoverColor: Colors.transparent,
                                                                                                  highlightColor: Colors.transparent,
                                                                                                  onTap: () async {
                                                                                                    logFirebaseEvent('SUBSCRIPTION_OFFER_SCREEN_Container_9y6u');
                                                                                                    logFirebaseEvent('Container_custom_action');
                                                                                                    _model.checkInternet = await actions.checkInternetConnection();
                                                                                                    if (_model.checkInternet == true) {
                                                                                                      logFirebaseEvent('Container_haptic_feedback');
                                                                                                      HapticFeedback.mediumImpact();
                                                                                                      logFirebaseEvent('Container_update_page_state');
                                                                                                      _model.isLoadingIndicator = true;
                                                                                                      safeSetState(() {});
                                                                                                      logFirebaseEvent('Container_backend_call');
                                                                                                      _model.apiResultAddSubc = await QuickartGroup.addtosubcartCall.call(
                                                                                                        userid: FFAppState().userID,
                                                                                                        qty: '1',
                                                                                                        storeid: getJsonField(
                                                                                                          FFAppState().zoneInfo,
                                                                                                          r'''$.store_id''',
                                                                                                        ).toString(),
                                                                                                        varientid: getJsonField(
                                                                                                          repeatListItem,
                                                                                                          r'''$.varient_id''',
                                                                                                        ).toString(),
                                                                                                        deviceid: FFAppState().deviceID,
                                                                                                        itemName: getJsonField(
                                                                                                          repeatListItem,
                                                                                                          r'''$.product_name''',
                                                                                                        ).toString(),
                                                                                                        itemPrice: functions.setDecimalValue(getJsonField(
                                                                                                          repeatListItem,
                                                                                                          r'''$.price''',
                                                                                                        ).toString()),
                                                                                                        subTotalDelivery: '0',
                                                                                                        autoRenew: 'no',
                                                                                                        platform: isiOS ? 'ios' : 'android',
                                                                                                        featuresID: '0',
                                                                                                      );

                                                                                                      if ((_model.apiResultAddSubc?.succeeded ?? true)) {
                                                                                                        logFirebaseEvent('Container_update_page_state');
                                                                                                        _model.isLoadingIndicator = false;
                                                                                                        safeSetState(() {});
                                                                                                        logFirebaseEvent('Container_update_app_state');
                                                                                                        FFAppState().subCartTotalItem = QuickartGroup.addtosubcartCall.totalItems(
                                                                                                          (_model.apiResultAddSubc?.jsonBody ?? ''),
                                                                                                        )!;
                                                                                                        FFAppState().subCartTotalPrice = QuickartGroup.addtosubcartCall.totalPrice(
                                                                                                          (_model.apiResultAddSubc?.jsonBody ?? ''),
                                                                                                        )!;
                                                                                                        FFAppState().subCartSavingAmount = QuickartGroup.addtosubcartCall.savingPrice(
                                                                                                          (_model.apiResultAddSubc?.jsonBody ?? ''),
                                                                                                        )!;
                                                                                                        FFAppState().isDeliveryPartnerTipSelected = '0';
                                                                                                        FFAppState().isCardChange = false;
                                                                                                        FFAppState().screenName = 'subscription';
                                                                                                        FFAppState().selectedCardID = '';
                                                                                                        FFAppState().selectedCardNumber = '';
                                                                                                        FFAppState().selectedDeliveryDate = '';
                                                                                                        FFAppState().cartTotalCount = FFAppState().cartTotalCount - 1;
                                                                                                        FFAppState().selectedDeliveryTimeSlot = '';
                                                                                                        FFAppState().refreshTrigger = true;
                                                                                                        safeSetState(() {});
                                                                                                        logFirebaseEvent('Container_custom_action');
                                                                                                        await actions.facebookEventClass(
                                                                                                          getJsonField(
                                                                                                            repeatListItem,
                                                                                                            r'''$.varient_id''',
                                                                                                          ).toString(),
                                                                                                          getJsonField(
                                                                                                            repeatListItem,
                                                                                                            r'''$.product_name''',
                                                                                                          ).toString(),
                                                                                                          'subscription product',
                                                                                                          functions.stringToDouble(getJsonField(
                                                                                                            repeatListItem,
                                                                                                            r'''$.price''',
                                                                                                          ).toString()),
                                                                                                          1,
                                                                                                          functions.stringToDouble(getJsonField(
                                                                                                            repeatListItem,
                                                                                                            r'''$.mrp''',
                                                                                                          ).toString()),
                                                                                                          'add',
                                                                                                          FFAppState().emptyJson,
                                                                                                          ' subscription',
                                                                                                          ' ',
                                                                                                          ' ',
                                                                                                          ' ',
                                                                                                          ' ',
                                                                                                        );
                                                                                                        if (getJsonField(
                                                                                                              FFAppState().appInfo,
                                                                                                              r'''$.user_type''',
                                                                                                            ) ==
                                                                                                            null) {
                                                                                                          logFirebaseEvent('Container_navigate_to');

                                                                                                          context.pushNamed(CartSubscriptionScreenWidget.routeName);
                                                                                                        } else {
                                                                                                          logFirebaseEvent('Container_navigate_to');

                                                                                                          context.pushNamed(DailyCartScreenWidget.routeName);
                                                                                                        }
                                                                                                      } else {
                                                                                                        logFirebaseEvent('Container_update_page_state');
                                                                                                        _model.isLoadingIndicator = false;
                                                                                                        safeSetState(() {});
                                                                                                        logFirebaseEvent('Container_show_snack_bar');
                                                                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                                                                          SnackBar(
                                                                                                            content: Text(
                                                                                                              QuickartGroup.addtosubcartCall.message(
                                                                                                                (_model.apiResultAddSubc?.jsonBody ?? ''),
                                                                                                              )!,
                                                                                                              style: GoogleFonts.montserrat(
                                                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                fontWeight: FontWeight.w500,
                                                                                                              ),
                                                                                                            ),
                                                                                                            duration: Duration(milliseconds: 2450),
                                                                                                            backgroundColor: Color(0xFFB0B6B6),
                                                                                                          ),
                                                                                                        );
                                                                                                      }
                                                                                                    } else {
                                                                                                      logFirebaseEvent('Container_show_snack_bar');
                                                                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                                                                        SnackBar(
                                                                                                          content: Text(
                                                                                                            _model.checkInternet!.toString(),
                                                                                                            style: GoogleFonts.montserrat(
                                                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                                                              fontWeight: FontWeight.w500,
                                                                                                            ),
                                                                                                          ),
                                                                                                          duration: Duration(milliseconds: 2450),
                                                                                                          backgroundColor: Color(0xFFB0B6B6),
                                                                                                        ),
                                                                                                      );
                                                                                                    }

                                                                                                    safeSetState(() {});
                                                                                                  },
                                                                                                  child: Material(
                                                                                                    color: Colors.transparent,
                                                                                                    elevation: 0.0,
                                                                                                    shape: RoundedRectangleBorder(
                                                                                                      borderRadius: BorderRadius.only(
                                                                                                        topLeft: Radius.circular(8.0),
                                                                                                        topRight: Radius.circular(8.0),
                                                                                                        bottomLeft: Radius.circular(8.0),
                                                                                                        bottomRight: Radius.circular(8.0),
                                                                                                      ),
                                                                                                    ),
                                                                                                    child: Container(
                                                                                                      height: 30.0,
                                                                                                      decoration: BoxDecoration(
                                                                                                        color: FFAppConstants.yellowColor,
                                                                                                        borderRadius: BorderRadius.only(
                                                                                                          topLeft: Radius.circular(8.0),
                                                                                                          topRight: Radius.circular(8.0),
                                                                                                          bottomLeft: Radius.circular(8.0),
                                                                                                          bottomRight: Radius.circular(8.0),
                                                                                                        ),
                                                                                                        border: Border.all(
                                                                                                          color: FFAppConstants.yellowDDC66C,
                                                                                                          width: 1.0,
                                                                                                        ),
                                                                                                      ),
                                                                                                      child: Padding(
                                                                                                        padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 2.0, 0.0),
                                                                                                        child: Row(
                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                                                                          children: [
                                                                                                            Align(
                                                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                              child: Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 0.0, 0.0),
                                                                                                                child: Text(
                                                                                                                  'SUBSCRIBE ',
                                                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                        font: GoogleFonts.montserrat(
                                                                                                                          fontWeight: FontWeight.w600,
                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                        ),
                                                                                                                        color: FFAppConstants.blackColor0A0A0A,
                                                                                                                        fontSize: MediaQuery.sizeOf(context).width < 375.0 ? 8.0 : 11.0,
                                                                                                                        letterSpacing: 0.0,
                                                                                                                        fontWeight: FontWeight.w600,
                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                      ),
                                                                                                                ),
                                                                                                              ),
                                                                                                            ),
                                                                                                            Align(
                                                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                                                              child: Padding(
                                                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 2.0, 0.0),
                                                                                                                child: Text(
                                                                                                                  () {
                                                                                                                    if (FFAppState().nullValue ==
                                                                                                                        getJsonField(
                                                                                                                          repeatListItem,
                                                                                                                          r'''$.percentage''',
                                                                                                                        ).toString()) {
                                                                                                                      return ' ';
                                                                                                                    } else if (FFAppState().qtyZeroCheck ==
                                                                                                                        (int.parse(getJsonField(
                                                                                                                          repeatListItem,
                                                                                                                          r'''$.percentage''',
                                                                                                                        ).toString()))) {
                                                                                                                      return ' ';
                                                                                                                    } else {
                                                                                                                      return '& SAVE  ${getJsonField(
                                                                                                                        repeatListItem,
                                                                                                                        r'''$.percentage''',
                                                                                                                      ).toString()}%';
                                                                                                                    }
                                                                                                                  }(),
                                                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                                        font: GoogleFonts.montserrat(
                                                                                                                          fontWeight: FontWeight.w600,
                                                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                        ),
                                                                                                                        color: FFAppConstants.blackColor0A0A0A,
                                                                                                                        fontSize: MediaQuery.sizeOf(context).width < 375.0 ? 8.0 : 11.0,
                                                                                                                        letterSpacing: 0.0,
                                                                                                                        fontWeight: FontWeight.w600,
                                                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                                      ),
                                                                                                                ),
                                                                                                              ),
                                                                                                            ),
                                                                                                          ],
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                            ].divide(SizedBox(width: 5.0)).around(SizedBox(width: 5.0)),
                                                                          ),
                                                                        );
                                                                      } else {
                                                                        return Container(
                                                                          width:
                                                                              100.0,
                                                                          height:
                                                                              0.0,
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                          ),
                                                                        );
                                                                      }
                                                                    },
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  1.0, -1.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        2.0,
                                                                        10.0,
                                                                        10.0,
                                                                        0.0),
                                                            child: Builder(
                                                              builder:
                                                                  (context) {
                                                                if ((getJsonField(
                                                                          repeatListItem,
                                                                          r'''$.feature_tags''',
                                                                        ) !=
                                                                        null) &&
                                                                    ((getJsonField(
                                                                          repeatListItem,
                                                                          r'''$.feature_tags''',
                                                                        ).toList().map<ProductCountStruct?>(ProductCountStruct.maybeFromMap).toList() as Iterable<
                                                                                ProductCountStruct?>)
                                                                            .withoutNulls
                                                                            .length >
                                                                        FFAppConstants
                                                                            .zeroValue)) {
                                                                  return Container(
                                                                    width: 30.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                    ),
                                                                    child:
                                                                        Builder(
                                                                      builder:
                                                                          (context) {
                                                                        final featureTag =
                                                                            getJsonField(
                                                                          repeatListItem,
                                                                          r'''$.feature_tags''',
                                                                        ).toList();

                                                                        return ListView
                                                                            .builder(
                                                                          padding:
                                                                              EdgeInsets.zero,
                                                                          shrinkWrap:
                                                                              true,
                                                                          scrollDirection:
                                                                              Axis.vertical,
                                                                          itemCount:
                                                                              featureTag.length,
                                                                          itemBuilder:
                                                                              (context, featureTagIndex) {
                                                                            final featureTagItem =
                                                                                featureTag[featureTagIndex];
                                                                            return Align(
                                                                              alignment: AlignmentDirectional(0.0, 0.0),
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 2.0),
                                                                                child: Container(
                                                                                  width: 28.0,
                                                                                  height: 28.0,
                                                                                  clipBehavior: Clip.antiAlias,
                                                                                  decoration: BoxDecoration(
                                                                                    shape: BoxShape.circle,
                                                                                  ),
                                                                                  child: Image.network(
                                                                                    getJsonField(
                                                                                      featureTagItem,
                                                                                      r'''$.image''',
                                                                                    ).toString(),
                                                                                    fit: BoxFit.cover,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            );
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                  );
                                                                } else {
                                                                  return Text(
                                                                    ' ',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.readexPro(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_model.isLoadingIndicator == true)
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0x5114181B),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Container(
                          width: 100.0,
                          height: 100.0,
                          decoration: BoxDecoration(),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/images/new_loader.gif',
                              width: 100.0,
                              height: 100.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
