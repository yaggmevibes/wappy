import '/flutter_flow/flutter_flow_util.dart';
import '/service_side/added_service_card/added_service_card_widget.dart';
import '/service_side/added_team_card/added_team_card_widget.dart';
import 'join_as_salon_widget.dart' show JoinAsSalonWidget;
import 'package:flutter/material.dart';

class JoinAsSalonModel extends FlutterFlowModel<JoinAsSalonWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for SalonName widget.
  FocusNode? salonNameFocusNode;
  TextEditingController? salonNameTextController;
  String? Function(BuildContext, String?)? salonNameTextControllerValidator;
  // State field(s) for SalonDescription widget.
  FocusNode? salonDescriptionFocusNode;
  TextEditingController? salonDescriptionTextController;
  String? Function(BuildContext, String?)?
      salonDescriptionTextControllerValidator;
  // State field(s) for SalonAddress widget.
  FocusNode? salonAddressFocusNode;
  TextEditingController? salonAddressTextController;
  String? Function(BuildContext, String?)? salonAddressTextControllerValidator;
  bool isDataUploading_uploadDataGam = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataGam = [];
  List<String> uploadedFileUrls_uploadDataGam = [];

  // Models for AddedServiceCard dynamic component.
  late FlutterFlowDynamicModels<AddedServiceCardModel> addedServiceCardModels;
  bool isDataUploading_uploadDataTeam = false;
  FFUploadedFile uploadedLocalFile_uploadDataTeam =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataTeam = '';

  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // Models for AddedTeamCard dynamic component.
  late FlutterFlowDynamicModels<AddedTeamCardModel> addedTeamCardModels;

  @override
  void initState(BuildContext context) {
    addedServiceCardModels =
        FlutterFlowDynamicModels(() => AddedServiceCardModel());
    addedTeamCardModels = FlutterFlowDynamicModels(() => AddedTeamCardModel());
  }

  @override
  void dispose() {
    salonNameFocusNode?.dispose();
    salonNameTextController?.dispose();

    salonDescriptionFocusNode?.dispose();
    salonDescriptionTextController?.dispose();

    salonAddressFocusNode?.dispose();
    salonAddressTextController?.dispose();

    addedServiceCardModels.dispose();
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    addedTeamCardModels.dispose();
  }
}
