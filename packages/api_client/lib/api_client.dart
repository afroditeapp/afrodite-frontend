//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiClient {
  ApiClient({this.basePath = 'http://localhost', this.authentication,});

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
     _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType, {
    Future<void>? abortTrigger,
  }) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty ? '?${urlEncodedQueryParams.join('&')}' : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (
        body is MultipartFile && (contentType == null ||
        !contentType.toLowerCase().startsWith('multipart/form-data'))
      ) {
        final request = AbortableStreamedRequest(method, uri, abortTrigger: abortTrigger);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
          request.sink.add,
          onDone: request.sink.close,
          // ignore: avoid_types_on_closure_parameters
          onError: (Object error, StackTrace trace) => request.sink.close(),
          cancelOnError: true,
        );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = AbortableMultipartRequest(method, uri, abortTrigger: abortTrigger);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
        ? formParams
        : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      final request = AbortableRequest(method, uri, abortTrigger: abortTrigger);
      if (nullableHeaderParams != null) {
        request.headers.addAll(nullableHeaderParams);
      }
      if (msgBody is String && msgBody.isNotEmpty) {
        request.body = msgBody;
      } else if (msgBody is List<int> && msgBody.isNotEmpty) {
        request.bodyBytes = msgBody;
      } else if (msgBody is Map<String, String>) {
        request.bodyFields = msgBody;
      }
      final response = await _client.send(request);
      return Response.fromStream(response);
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }
  }

  Future<dynamic> deserializeAsync(String value, String targetType, {bool growable = false,}) async =>
    // ignore: deprecated_member_use_from_same_package
    deserialize(value, targetType, growable: growable);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(String value, String targetType, {bool growable = false,}) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType = targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
      ? value
      : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(dynamic value, String targetType, {bool growable = false,}) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'AcceptOrReject':
          return AcceptOrRejectTypeTransformer().decode(value);
        case 'AccessToken':
          return AccessToken.fromJson(value);
        case 'AccessibleAccount':
          return AccessibleAccount.fromJson(value);
        case 'Account':
          return Account.fromJson(value);
        case 'AccountAppNotificationSettings':
          return AccountAppNotificationSettings.fromJson(value);
        case 'AccountBanReasonCategory':
          return AccountBanReasonCategory.fromJson(value);
        case 'AccountBanReasonDetails':
          return AccountBanReasonDetails.fromJson(value);
        case 'AccountBannedAdminType':
          return AccountBannedAdminTypeTypeTransformer().decode(value);
        case 'AccountContent':
          return AccountContent.fromJson(value);
        case 'AccountContentAdmin':
          return AccountContentAdmin.fromJson(value);
        case 'AccountExtraInfoSettings':
          return AccountExtraInfoSettings.fromJson(value);
        case 'AccountFilters':
          return AccountFilters.fromJson(value);
        case 'AccountId':
          return AccountId.fromJson(value);
        case 'AccountIdDbValue':
          return AccountIdDbValue.fromJson(value);
        case 'AccountLockedState':
          return AccountLockedState.fromJson(value);
        case 'AccountLoginPlatforms':
          return AccountLoginPlatforms.fromJson(value);
        case 'AccountRegistrationPlatforms':
          return AccountRegistrationPlatforms.fromJson(value);
        case 'AccountState':
          return AccountStateTypeTransformer().decode(value);
        case 'AccountStateContainer':
          return AccountStateContainer.fromJson(value);
        case 'AccountSyncVersion':
          return AccountSyncVersion.fromJson(value);
        case 'AccountVerificationConfig':
          return AccountVerificationConfig.fromJson(value);
        case 'AccountVerificationErrorFlagsValue':
          return AccountVerificationErrorFlagsValue.fromJson(value);
        case 'AccountVerificationMethodsConfig':
          return AccountVerificationMethodsConfig.fromJson(value);
        case 'AccountVerificationPlatforms':
          return AccountVerificationPlatforms.fromJson(value);
        case 'AccountVerificationQueueAdminItem':
          return AccountVerificationQueueAdminItem.fromJson(value);
        case 'AccountVerificationQueueItem':
          return AccountVerificationQueueItem.fromJson(value);
        case 'AccountVerificationQueueStatus':
          return AccountVerificationQueueStatus.fromJson(value);
        case 'AccountVerificationScope':
          return AccountVerificationScope.fromJson(value);
        case 'AccountVerificationScopesConfig':
          return AccountVerificationScopesConfig.fromJson(value);
        case 'AddFavoriteProfileResult':
          return AddFavoriteProfileResult.fromJson(value);
        case 'AddPublicKeyResult':
          return AddPublicKeyResult.fromJson(value);
        case 'AdminAccountLoginSessionInfo':
          return AdminAccountLoginSessionInfo.fromJson(value);
        case 'AdminBotAccountVerificationConfig':
          return AdminBotAccountVerificationConfig.fromJson(value);
        case 'AdminBotBaseLlmConfig':
          return AdminBotBaseLlmConfig.fromJson(value);
        case 'AdminBotConfig':
          return AdminBotConfig.fromJson(value);
        case 'AdminBotContentModerationConfig':
          return AdminBotContentModerationConfig.fromJson(value);
        case 'AdminBotContentModerationLlmConfig':
          return AdminBotContentModerationLlmConfig.fromJson(value);
        case 'AdminBotFaceVerificationConfig':
          return AdminBotFaceVerificationConfig.fromJson(value);
        case 'AdminBotFaceVerificationLlmConfig':
          return AdminBotFaceVerificationLlmConfig.fromJson(value);
        case 'AdminBotModerationBaseLlmConfig':
          return AdminBotModerationBaseLlmConfig.fromJson(value);
        case 'AdminBotNsfwDetectionConfig':
          return AdminBotNsfwDetectionConfig.fromJson(value);
        case 'AdminBotProfileStringModerationConfig':
          return AdminBotProfileStringModerationConfig.fromJson(value);
        case 'AdminBotReportProcessingConfig':
          return AdminBotReportProcessingConfig.fromJson(value);
        case 'AdminBotReportProcessingMessagesConfig':
          return AdminBotReportProcessingMessagesConfig.fromJson(value);
        case 'AdminBotReportProcessingMessagesLlmConfig':
          return AdminBotReportProcessingMessagesLlmConfig.fromJson(value);
        case 'AdminBotReportProcessingProfileContentConfig':
          return AdminBotReportProcessingProfileContentConfig.fromJson(value);
        case 'AdminBotReportProcessingProfileContentLlmConfig':
          return AdminBotReportProcessingProfileContentLlmConfig.fromJson(value);
        case 'AdminBotReportProcessingProfileStringConfig':
          return AdminBotReportProcessingProfileStringConfig.fromJson(value);
        case 'AdminBotReportProcessingProfileStringLlmConfig':
          return AdminBotReportProcessingProfileStringLlmConfig.fromJson(value);
        case 'AdminBotSecurityContentVerificationConfig':
          return AdminBotSecurityContentVerificationConfig.fromJson(value);
        case 'AdminBotSecurityContentVerificationLlmConfig':
          return AdminBotSecurityContentVerificationLlmConfig.fromJson(value);
        case 'AdminBotStringModerationLlmConfig':
          return AdminBotStringModerationLlmConfig.fromJson(value);
        case 'AdminBotStringReportBaseLlmConfig':
          return AdminBotStringReportBaseLlmConfig.fromJson(value);
        case 'AdminInfo':
          return AdminInfo.fromJson(value);
        case 'AdminNotification':
          return AdminNotification.fromJson(value);
        case 'AdminNotificationSettings':
          return AdminNotificationSettings.fromJson(value);
        case 'AgeVerificationConfig':
          return AgeVerificationConfig.fromJson(value);
        case 'AgeVerificationMethod':
          return AgeVerificationMethodTypeTransformer().decode(value);
        case 'AgeVerificationMethodsConfig':
          return AgeVerificationMethodsConfig.fromJson(value);
        case 'AgeVerificationPlatforms':
          return AgeVerificationPlatforms.fromJson(value);
        case 'ApiUsageCount':
          return ApiUsageCount.fromJson(value);
        case 'ApiUsageStatistics':
          return ApiUsageStatistics.fromJson(value);
        case 'AppAttestation':
          return AppAttestation.fromJson(value);
        case 'AppAttestationRequirements':
          return AppAttestationRequirements.fromJson(value);
        case 'AppAttestationTypeNumber':
          return AppAttestationTypeNumberTypeTransformer().decode(value);
        case 'AppleAppAttest':
          return AppleAppAttest.fromJson(value);
        case 'AssociationConfig':
          return AssociationConfig.fromJson(value);
        case 'AssociationMember':
          return AssociationMember.fromJson(value);
        case 'AssociationMembersPage':
          return AssociationMembersPage.fromJson(value);
        case 'AssociationMembership':
          return AssociationMembership.fromJson(value);
        case 'Attribute':
          return Attribute.fromJson(value);
        case 'AttributeHash':
          return AttributeHash.fromJson(value);
        case 'AttributeMode':
          return AttributeModeTypeTransformer().decode(value);
        case 'AttributeOrderMode':
          return AttributeOrderModeTypeTransformer().decode(value);
        case 'AttributeValue':
          return AttributeValue.fromJson(value);
        case 'AttributeValueOrderMode':
          return AttributeValueOrderModeTypeTransformer().decode(value);
        case 'AttributionConfig':
          return AttributionConfig.fromJson(value);
        case 'AuthPair':
          return AuthPair.fromJson(value);
        case 'AutomaticBanningConfig':
          return AutomaticBanningConfig.fromJson(value);
        case 'AutomaticBanningDayCountConfig':
          return AutomaticBanningDayCountConfig.fromJson(value);
        case 'AutomaticBanningExpectedLlmResponsesConfig':
          return AutomaticBanningExpectedLlmResponsesConfig.fromJson(value);
        case 'AutomaticProfileSearchIteratorSessionId':
          return AutomaticProfileSearchIteratorSessionId.fromJson(value);
        case 'AutomaticProfileSearchSettings':
          return AutomaticProfileSearchSettings.fromJson(value);
        case 'BackupTransferByteCount':
          return BackupTransferByteCount.fromJson(value);
        case 'BackupTransferClientRole':
          return BackupTransferClientRoleTypeTransformer().decode(value);
        case 'BackupTransferInitialMessage':
          return BackupTransferInitialMessage.fromJson(value);
        case 'BackupTransferTargetData':
          return BackupTransferTargetData.fromJson(value);
        case 'BannerPlatform':
          return BannerPlatform.fromJson(value);
        case 'BannerVisibility':
          return BannerVisibility.fromJson(value);
        case 'BooleanSetting':
          return BooleanSetting.fromJson(value);
        case 'BotAccount':
          return BotAccount.fromJson(value);
        case 'BotConfig':
          return BotConfig.fromJson(value);
        case 'ChatAppNotificationSettings':
          return ChatAppNotificationSettings.fromJson(value);
        case 'ChatConfig':
          return ChatConfig.fromJson(value);
        case 'ChatEmailNotificationSettings':
          return ChatEmailNotificationSettings.fromJson(value);
        case 'ChatMessageReport':
          return ChatMessageReport.fromJson(value);
        case 'ChatMessageReportData':
          return ChatMessageReportData.fromJson(value);
        case 'ChatPrivacySettings':
          return ChatPrivacySettings.fromJson(value);
        case 'CheckOnlineStatusConfig':
          return CheckOnlineStatusConfig.fromJson(value);
        case 'ClientConfig':
          return ClientConfig.fromJson(value);
        case 'ClientConfigSyncVersion':
          return ClientConfigSyncVersion.fromJson(value);
        case 'ClientFeaturesConfig':
          return ClientFeaturesConfig.fromJson(value);
        case 'ClientFeaturesConfigHash':
          return ClientFeaturesConfigHash.fromJson(value);
        case 'ClientInfo':
          return ClientInfo.fromJson(value);
        case 'ClientLanguage':
          return ClientLanguage.fromJson(value);
        case 'ClientMessageType':
          return ClientMessageTypeTypeTransformer().decode(value);
        case 'ClientType':
          return ClientTypeTypeTransformer().decode(value);
        case 'ClientVersion':
          return ClientVersion.fromJson(value);
        case 'ClientVersionCount':
          return ClientVersionCount.fromJson(value);
        case 'ClientVersionStatistics':
          return ClientVersionStatistics.fromJson(value);
        case 'CommandOutput':
          return CommandOutput.fromJson(value);
        case 'ConnectionStatistics':
          return ConnectionStatistics.fromJson(value);
        case 'ContentId':
          return ContentId.fromJson(value);
        case 'ContentInfo':
          return ContentInfo.fromJson(value);
        case 'ContentInfoDetailed':
          return ContentInfoDetailed.fromJson(value);
        case 'ContentInfoDetailedAdmin':
          return ContentInfoDetailedAdmin.fromJson(value);
        case 'ContentModerationState':
          return ContentModerationStateTypeTransformer().decode(value);
        case 'ContentProcessingState':
          return ContentProcessingState.fromJson(value);
        case 'ContentProcessingStateType':
          return ContentProcessingStateTypeTypeTransformer().decode(value);
        case 'ContentSlot':
          return ContentSlotTypeTransformer().decode(value);
        case 'ConversationId':
          return ConversationId.fromJson(value);
        case 'CurrentAccountInteractionState':
          return CurrentAccountInteractionStateTypeTransformer().decode(value);
        case 'CustomEmail':
          return CustomEmail.fromJson(value);
        case 'CustomEmailId':
          return CustomEmailId.fromJson(value);
        case 'CustomEmailTargetGroup':
          return CustomEmailTargetGroupTypeTransformer().decode(value);
        case 'CustomEmailTranslation':
          return CustomEmailTranslation.fromJson(value);
        case 'CustomReport':
          return CustomReport.fromJson(value);
        case 'CustomReportLanguage':
          return CustomReportLanguage.fromJson(value);
        case 'CustomReportTranslation':
          return CustomReportTranslation.fromJson(value);
        case 'CustomReportType':
          return CustomReportTypeTypeTransformer().decode(value);
        case 'CustomReportsConfig':
          return CustomReportsConfig.fromJson(value);
        case 'CustomReportsConfigHash':
          return CustomReportsConfigHash.fromJson(value);
        case 'CustomReportsOrderMode':
          return CustomReportsOrderModeTypeTransformer().decode(value);
        case 'DailyLikesConfig':
          return DailyLikesConfig.fromJson(value);
        case 'DailyLikesLeft':
          return DailyLikesLeft.fromJson(value);
        case 'DailyLikesLeftSyncVersion':
          return DailyLikesLeftSyncVersion.fromJson(value);
        case 'DataConsentSettings':
          return DataConsentSettings.fromJson(value);
        case 'DataExportName':
          return DataExportName.fromJson(value);
        case 'DataExportState':
          return DataExportState.fromJson(value);
        case 'DataExportStateType':
          return DataExportStateTypeTypeTransformer().decode(value);
        case 'DataExportType':
          return DataExportTypeTypeTransformer().decode(value);
        case 'DeliveryInfoType':
          return DeliveryInfoTypeTypeTransformer().decode(value);
        case 'DemoAccountLoginCredentials':
          return DemoAccountLoginCredentials.fromJson(value);
        case 'DemoAccountLoginResult':
          return DemoAccountLoginResult.fromJson(value);
        case 'DemoAccountLoginToAccount':
          return DemoAccountLoginToAccount.fromJson(value);
        case 'DemoAccountRegisterAccountResult':
          return DemoAccountRegisterAccountResult.fromJson(value);
        case 'DemoAccountToken':
          return DemoAccountToken.fromJson(value);
        case 'DynamicClientFeaturesConfig':
          return DynamicClientFeaturesConfig.fromJson(value);
        case 'DynamicClientFeaturesConfigHash':
          return DynamicClientFeaturesConfigHash.fromJson(value);
        case 'DynamicServerConfig':
          return DynamicServerConfig.fromJson(value);
        case 'EditVerificationProfileAgeRange':
          return EditVerificationProfileAgeRange.fromJson(value);
        case 'EditVerificationProfileName':
          return EditVerificationProfileName.fromJson(value);
        case 'EditVerificationSecurityContent':
          return EditVerificationSecurityContent.fromJson(value);
        case 'EditVerificationValues':
          return EditVerificationValues.fromJson(value);
        case 'EmailAddressState':
          return EmailAddressState.fromJson(value);
        case 'EmailAddressStateAdmin':
          return EmailAddressStateAdmin.fromJson(value);
        case 'EmailLogin':
          return EmailLogin.fromJson(value);
        case 'EmailLoginToken':
          return EmailLoginToken.fromJson(value);
        case 'EmailRegistrationDomainLists':
          return EmailRegistrationDomainLists.fromJson(value);
        case 'EmailRegistrationPlatforms':
          return EmailRegistrationPlatforms.fromJson(value);
        case 'FavoriteProfilesPage':
          return FavoriteProfilesPage.fromJson(value);
        case 'FeaturesConfig':
          return FeaturesConfig.fromJson(value);
        case 'FeedbackCategory':
          return FeedbackCategory.fromJson(value);
        case 'FeedbackConfig':
          return FeedbackConfig.fromJson(value);
        case 'FirstImageConfig':
          return FirstImageConfig.fromJson(value);
        case 'GetAccountBanTimeResult':
          return GetAccountBanTimeResult.fromJson(value);
        case 'GetAccountDeletionRequestResult':
          return GetAccountDeletionRequestResult.fromJson(value);
        case 'GetAccountIdFromEmailResult':
          return GetAccountIdFromEmailResult.fromJson(value);
        case 'GetAccountLoginSessionInfo':
          return GetAccountLoginSessionInfo.fromJson(value);
        case 'GetAccountVerificationQueueNextItemResult':
          return GetAccountVerificationQueueNextItemResult.fromJson(value);
        case 'GetAllAdminsResult':
          return GetAllAdminsResult.fromJson(value);
        case 'GetApiUsageStatisticsResult':
          return GetApiUsageStatisticsResult.fromJson(value);
        case 'GetApiUsageStatisticsSettings':
          return GetApiUsageStatisticsSettings.fromJson(value);
        case 'GetAssociationMember':
          return GetAssociationMember.fromJson(value);
        case 'GetAssociationMembersOnlyInfo':
          return GetAssociationMembersOnlyInfo.fromJson(value);
        case 'GetAssociationMembersPage':
          return GetAssociationMembersPage.fromJson(value);
        case 'GetAssociationMembership':
          return GetAssociationMembership.fromJson(value);
        case 'GetBotsResult':
          return GetBotsResult.fromJson(value);
        case 'GetChatMessageReports':
          return GetChatMessageReports.fromJson(value);
        case 'GetClientFeaturesConfigResult':
          return GetClientFeaturesConfigResult.fromJson(value);
        case 'GetClientLanguage':
          return GetClientLanguage.fromJson(value);
        case 'GetClientVersionStatisticsResult':
          return GetClientVersionStatisticsResult.fromJson(value);
        case 'GetClientVersionStatisticsSettings':
          return GetClientVersionStatisticsSettings.fromJson(value);
        case 'GetContentProcessingState':
          return GetContentProcessingState.fromJson(value);
        case 'GetConversationId':
          return GetConversationId.fromJson(value);
        case 'GetCustomEmailConfig':
          return GetCustomEmailConfig.fromJson(value);
        case 'GetCustomReportsConfigResult':
          return GetCustomReportsConfigResult.fromJson(value);
        case 'GetDynamicClientFeaturesConfigResult':
          return GetDynamicClientFeaturesConfigResult.fromJson(value);
        case 'GetInitialProfileAgeResult':
          return GetInitialProfileAgeResult.fromJson(value);
        case 'GetIpAddressStatisticsResult':
          return GetIpAddressStatisticsResult.fromJson(value);
        case 'GetIpAddressStatisticsSettings':
          return GetIpAddressStatisticsSettings.fromJson(value);
        case 'GetIpCountryStatisticsResult':
          return GetIpCountryStatisticsResult.fromJson(value);
        case 'GetIpCountryStatisticsSettings':
          return GetIpCountryStatisticsSettings.fromJson(value);
        case 'GetLatestPublicKeyId':
          return GetLatestPublicKeyId.fromJson(value);
        case 'GetMediaContentFaceVerifiedNullList':
          return GetMediaContentFaceVerifiedNullList.fromJson(value);
        case 'GetMediaContentResult':
          return GetMediaContentResult.fromJson(value);
        case 'GetMediaContentStates':
          return GetMediaContentStates.fromJson(value);
        case 'GetMyProfileResult':
          return GetMyProfileResult.fromJson(value);
        case 'GetNewsItemResult':
          return GetNewsItemResult.fromJson(value);
        case 'GetPrivatePublicKeyInfo':
          return GetPrivatePublicKeyInfo.fromJson(value);
        case 'GetProfileAgeAndName':
          return GetProfileAgeAndName.fromJson(value);
        case 'GetProfileContentResult':
          return GetProfileContentResult.fromJson(value);
        case 'GetProfileFilters':
          return GetProfileFilters.fromJson(value);
        case 'GetProfileResult':
          return GetProfileResult.fromJson(value);
        case 'GetProfileStatisticsHistoryResult':
          return GetProfileStatisticsHistoryResult.fromJson(value);
        case 'GetProfileStatisticsResult':
          return GetProfileStatisticsResult.fromJson(value);
        case 'GetProfileStringState':
          return GetProfileStringState.fromJson(value);
        case 'GetPushNotificationInfo':
          return GetPushNotificationInfo.fromJson(value);
        case 'GetReportList':
          return GetReportList.fromJson(value);
        case 'GetReportQueuePage':
          return GetReportQueuePage.fromJson(value);
        case 'GetSentMessage':
          return GetSentMessage.fromJson(value);
        case 'ImageProcessingDynamicConfig':
          return ImageProcessingDynamicConfig.fromJson(value);
        case 'ImageProcessingWarnings':
          return ImageProcessingWarnings.fromJson(value);
        case 'InfoBanner':
          return InfoBanner.fromJson(value);
        case 'InfoBannerMode':
          return InfoBannerModeTypeTransformer().decode(value);
        case 'InfoBannerUrlButton':
          return InfoBannerUrlButton.fromJson(value);
        case 'InfoBannersConfig':
          return InfoBannersConfig.fromJson(value);
        case 'InitEmailChange':
          return InitEmailChange.fromJson(value);
        case 'InitEmailChangeAdmin':
          return InitEmailChangeAdmin.fromJson(value);
        case 'InitEmailChangeResult':
          return InitEmailChangeResult.fromJson(value);
        case 'InitialProfileAge':
          return InitialProfileAge.fromJson(value);
        case 'IpAddressInfo':
          return IpAddressInfo.fromJson(value);
        case 'IpCountryStatistics':
          return IpCountryStatistics.fromJson(value);
        case 'IpCountryStatisticsType':
          return IpCountryStatisticsTypeTypeTransformer().decode(value);
        case 'IpCountryStatisticsValue':
          return IpCountryStatisticsValue.fromJson(value);
        case 'JitsiMeetUrl':
          return JitsiMeetUrl.fromJson(value);
        case 'Language':
          return Language.fromJson(value);
        case 'LastSeenTimeFilter':
          return LastSeenTimeFilter.fromJson(value);
        case 'LatestSeenMessageInfo':
          return LatestSeenMessageInfo.fromJson(value);
        case 'LatestSeenMessageInfoList':
          return LatestSeenMessageInfoList.fromJson(value);
        case 'LikesConfig':
          return LikesConfig.fromJson(value);
        case 'LimitedActionStatus':
          return LimitedActionStatusTypeTransformer().decode(value);
        case 'Location':
          return Location.fromJson(value);
        case 'LoginMethod':
          return LoginMethodTypeTransformer().decode(value);
        case 'LoginPhaseOneResult':
          return LoginPhaseOneResult.fromJson(value);
        case 'LoginPhaseTwoResult':
          return LoginPhaseTwoResult.fromJson(value);
        case 'LoginPhaseTwoToken':
          return LoginPhaseTwoToken.fromJson(value);
        case 'LoginResult':
          return LoginResult.fromJson(value);
        case 'LoginSessionInfo':
          return LoginSessionInfo.fromJson(value);
        case 'MaintenanceTask':
          return MaintenanceTask.fromJson(value);
        case 'ManagerInstanceNameList':
          return ManagerInstanceNameList.fromJson(value);
        case 'ManualAssociationMembershipRegistry':
          return ManualAssociationMembershipRegistry.fromJson(value);
        case 'ManualAssociationMembershipRegistryInput':
          return ManualAssociationMembershipRegistryInput.fromJson(value);
        case 'ManualServerMaintenanceInfoForAnotherServer':
          return ManualServerMaintenanceInfoForAnotherServer.fromJson(value);
        case 'MapBounds':
          return MapBounds.fromJson(value);
        case 'MapConfig':
          return MapConfig.fromJson(value);
        case 'MapCoordinate':
          return MapCoordinate.fromJson(value);
        case 'MapZoom':
          return MapZoom.fromJson(value);
        case 'MarkReceivedLikesViewed':
          return MarkReceivedLikesViewed.fromJson(value);
        case 'MatchId':
          return MatchId.fromJson(value);
        case 'MatchesIteratorState':
          return MatchesIteratorState.fromJson(value);
        case 'MatchesPage':
          return MatchesPage.fromJson(value);
        case 'MaxDistanceKm':
          return MaxDistanceKm.fromJson(value);
        case 'MediaAppNotificationSettings':
          return MediaAppNotificationSettings.fromJson(value);
        case 'MediaContentExtraInfoSettings':
          return MediaContentExtraInfoSettings.fromJson(value);
        case 'MediaContentFaceVerifiedNullByAccount':
          return MediaContentFaceVerifiedNullByAccount.fromJson(value);
        case 'MediaContentFilters':
          return MediaContentFilters.fromJson(value);
        case 'MediaContentIdDbValue':
          return MediaContentIdDbValue.fromJson(value);
        case 'MediaContentIterationPage':
          return MediaContentIterationPage.fromJson(value);
        case 'MediaContentIterationValue':
          return MediaContentIterationValue.fromJson(value);
        case 'MediaContentIteratorPage':
          return MediaContentIteratorPage.fromJson(value);
        case 'MediaContentIteratorPageValue':
          return MediaContentIteratorPageValue.fromJson(value);
        case 'MediaContentIteratorSettings':
          return MediaContentIteratorSettings.fromJson(value);
        case 'MediaContentModerationQueuePage':
          return MediaContentModerationQueuePage.fromJson(value);
        case 'MediaContentModerationQueueType':
          return MediaContentModerationQueueTypeTypeTransformer().decode(value);
        case 'MediaContentModerationRejectedReasonCategory':
          return MediaContentModerationRejectedReasonCategory.fromJson(value);
        case 'MediaContentModerationRejectedReasonDetails':
          return MediaContentModerationRejectedReasonDetails.fromJson(value);
        case 'MediaContentModerationType':
          return MediaContentModerationTypeTypeTransformer().decode(value);
        case 'MediaContentPendingModeration':
          return MediaContentPendingModeration.fromJson(value);
        case 'MediaContentSyncVersion':
          return MediaContentSyncVersion.fromJson(value);
        case 'MediaContentType':
          return MediaContentTypeTypeTransformer().decode(value);
        case 'MediaContentUploadType':
          return MediaContentUploadTypeTypeTransformer().decode(value);
        case 'MediaVerificationStatus':
          return MediaVerificationStatus.fromJson(value);
        case 'MembershipType':
          return MembershipType.fromJson(value);
        case 'MessageDeliveryInfo':
          return MessageDeliveryInfo.fromJson(value);
        case 'MessageDeliveryInfoIdList':
          return MessageDeliveryInfoIdList.fromJson(value);
        case 'MessageDeliveryInfoList':
          return MessageDeliveryInfoList.fromJson(value);
        case 'MessageId':
          return MessageId.fromJson(value);
        case 'MessageNumber':
          return MessageNumber.fromJson(value);
        case 'MinDistanceKm':
          return MinDistanceKm.fromJson(value);
        case 'ModerationAction':
          return ModerationActionTypeTransformer().decode(value);
        case 'MyContentInfo':
          return MyContentInfo.fromJson(value);
        case 'MyProfileContent':
          return MyProfileContent.fromJson(value);
        case 'NewReceivedLikesCount':
          return NewReceivedLikesCount.fromJson(value);
        case 'NewReceivedLikesCountResult':
          return NewReceivedLikesCountResult.fromJson(value);
        case 'NewsConfig':
          return NewsConfig.fromJson(value);
        case 'NewsId':
          return NewsId.fromJson(value);
        case 'NewsItem':
          return NewsItem.fromJson(value);
        case 'NewsItemSimple':
          return NewsItemSimple.fromJson(value);
        case 'NewsIteratorState':
          return NewsIteratorState.fromJson(value);
        case 'NewsPage':
          return NewsPage.fromJson(value);
        case 'NewsSyncVersion':
          return NewsSyncVersion.fromJson(value);
        case 'NewsTranslationVersion':
          return NewsTranslationVersion.fromJson(value);
        case 'NsfwDetectionThresholds':
          return NsfwDetectionThresholds.fromJson(value);
        case 'PartialProfileAttributesConfig':
          return PartialProfileAttributesConfig.fromJson(value);
        case 'PendingAppNotification':
          return PendingAppNotification.fromJson(value);
        case 'PendingAppNotificationToDelete':
          return PendingAppNotificationToDelete.fromJson(value);
        case 'PendingAppNotificationType':
          return PendingAppNotificationTypeTypeTransformer().decode(value);
        case 'PendingChatNotification':
          return PendingChatNotification.fromJson(value);
        case 'PendingChatNotificationToDelete':
          return PendingChatNotificationToDelete.fromJson(value);
        case 'PendingMessageAcknowledgementList':
          return PendingMessageAcknowledgementList.fromJson(value);
        case 'PendingMessageId':
          return PendingMessageId.fromJson(value);
        case 'PerfMetricQuery':
          return PerfMetricQuery.fromJson(value);
        case 'PerfMetricQueryResult':
          return PerfMetricQueryResult.fromJson(value);
        case 'PerfMetricValueArea':
          return PerfMetricValueArea.fromJson(value);
        case 'PerfMetricValues':
          return PerfMetricValues.fromJson(value);
        case 'Permissions':
          return Permissions.fromJson(value);
        case 'PlayIntegrityAppAttestation':
          return PlayIntegrityAppAttestation.fromJson(value);
        case 'PortNumber':
          return PortNumber.fromJson(value);
        case 'PostAccountVerificationQueueItemResult':
          return PostAccountVerificationQueueItemResult.fromJson(value);
        case 'PostAccountVerificationQueueRemoveNextItem':
          return PostAccountVerificationQueueRemoveNextItem.fromJson(value);
        case 'PostAgeVerification':
          return PostAgeVerification.fromJson(value);
        case 'PostAgeVerificationResult':
          return PostAgeVerificationResult.fromJson(value);
        case 'PostMediaContentFaceDetectedValue':
          return PostMediaContentFaceDetectedValue.fromJson(value);
        case 'PostMediaContentFaceVerifiedValue':
          return PostMediaContentFaceVerifiedValue.fromJson(value);
        case 'PostMediaContentFaceVerifiedValueItem':
          return PostMediaContentFaceVerifiedValueItem.fromJson(value);
        case 'PostModerateMediaContent':
          return PostModerateMediaContent.fromJson(value);
        case 'PostModerateProfileString':
          return PostModerateProfileString.fromJson(value);
        case 'PostProfileAgeRangeVerifiedValue':
          return PostProfileAgeRangeVerifiedValue.fromJson(value);
        case 'PostProfileNameVerifiedValue':
          return PostProfileNameVerifiedValue.fromJson(value);
        case 'PostSecurityContentVerifiedValue':
          return PostSecurityContentVerifiedValue.fromJson(value);
        case 'PostStartDataExport':
          return PostStartDataExport.fromJson(value);
        case 'PostVideoCallUrlResult':
          return PostVideoCallUrlResult.fromJson(value);
        case 'PredefinedBanner':
          return PredefinedBannerTypeTransformer().decode(value);
        case 'ProcessReport':
          return ProcessReport.fromJson(value);
        case 'ProcessReports':
          return ProcessReports.fromJson(value);
        case 'Profile':
          return Profile.fromJson(value);
        case 'ProfileAgeCounts':
          return ProfileAgeCounts.fromJson(value);
        case 'ProfileAgeRangeVerificationAdminInfo':
          return ProfileAgeRangeVerificationAdminInfo.fromJson(value);
        case 'ProfileAppNotificationSettings':
          return ProfileAppNotificationSettings.fromJson(value);
        case 'ProfileAttributeFilterValue':
          return ProfileAttributeFilterValue.fromJson(value);
        case 'ProfileAttributeFilterValueUpdate':
          return ProfileAttributeFilterValueUpdate.fromJson(value);
        case 'ProfileAttributeInfo':
          return ProfileAttributeInfo.fromJson(value);
        case 'ProfileAttributeValue':
          return ProfileAttributeValue.fromJson(value);
        case 'ProfileAttributeValueUpdate':
          return ProfileAttributeValueUpdate.fromJson(value);
        case 'ProfileAttributesConfigQuery':
          return ProfileAttributesConfigQuery.fromJson(value);
        case 'ProfileAttributesConfigQueryItem':
          return ProfileAttributesConfigQueryItem.fromJson(value);
        case 'ProfileAttributesConfigQueryResult':
          return ProfileAttributesConfigQueryResult.fromJson(value);
        case 'ProfileAttributesSchemaExport':
          return ProfileAttributesSchemaExport.fromJson(value);
        case 'ProfileConfig':
          return ProfileConfig.fromJson(value);
        case 'ProfileContent':
          return ProfileContent.fromJson(value);
        case 'ProfileContentVersion':
          return ProfileContentVersion.fromJson(value);
        case 'ProfileCreatedTimeFilter':
          return ProfileCreatedTimeFilter.fromJson(value);
        case 'ProfileEditedTimeFilter':
          return ProfileEditedTimeFilter.fromJson(value);
        case 'ProfileFiltersUpdate':
          return ProfileFiltersUpdate.fromJson(value);
        case 'ProfileIteratorPage':
          return ProfileIteratorPage.fromJson(value);
        case 'ProfileIteratorPageItem':
          return ProfileIteratorPageItem.fromJson(value);
        case 'ProfileIteratorPageValue':
          return ProfileIteratorPageValue.fromJson(value);
        case 'ProfileIteratorSessionId':
          return ProfileIteratorSessionId.fromJson(value);
        case 'ProfileIteratorSettings':
          return ProfileIteratorSettings.fromJson(value);
        case 'ProfileLink':
          return ProfileLink.fromJson(value);
        case 'ProfileNameVerificationAdminInfo':
          return ProfileNameVerificationAdminInfo.fromJson(value);
        case 'ProfilePage':
          return ProfilePage.fromJson(value);
        case 'ProfilePrivacySettings':
          return ProfilePrivacySettings.fromJson(value);
        case 'ProfileStatisticsHistoryValue':
          return ProfileStatisticsHistoryValue.fromJson(value);
        case 'ProfileStatisticsHistoryValueType':
          return ProfileStatisticsHistoryValueTypeTypeTransformer().decode(value);
        case 'ProfileStringIterationPage':
          return ProfileStringIterationPage.fromJson(value);
        case 'ProfileStringIterationValue':
          return ProfileStringIterationValue.fromJson(value);
        case 'ProfileStringModerationContentType':
          return ProfileStringModerationContentTypeTypeTransformer().decode(value);
        case 'ProfileStringModerationInfo':
          return ProfileStringModerationInfo.fromJson(value);
        case 'ProfileStringModerationQueuePage':
          return ProfileStringModerationQueuePage.fromJson(value);
        case 'ProfileStringModerationQueueType':
          return ProfileStringModerationQueueTypeTypeTransformer().decode(value);
        case 'ProfileStringModerationRejectedReasonCategory':
          return ProfileStringModerationRejectedReasonCategory.fromJson(value);
        case 'ProfileStringModerationRejectedReasonDetails':
          return ProfileStringModerationRejectedReasonDetails.fromJson(value);
        case 'ProfileStringModerationState':
          return ProfileStringModerationStateTypeTransformer().decode(value);
        case 'ProfileStringPendingModeration':
          return ProfileStringPendingModeration.fromJson(value);
        case 'ProfileSyncVersion':
          return ProfileSyncVersion.fromJson(value);
        case 'ProfileTextMaxCharactersFilter':
          return ProfileTextMaxCharactersFilter.fromJson(value);
        case 'ProfileTextMinCharactersFilter':
          return ProfileTextMinCharactersFilter.fromJson(value);
        case 'ProfileUpdate':
          return ProfileUpdate.fromJson(value);
        case 'ProfileVerificationStatus':
          return ProfileVerificationStatus.fromJson(value);
        case 'ProfileVerificationStatusFilter':
          return ProfileVerificationStatusFilter.fromJson(value);
        case 'ProfileVersion':
          return ProfileVersion.fromJson(value);
        case 'ProfileVisibility':
          return ProfileVisibilityTypeTransformer().decode(value);
        case 'PublicKeyId':
          return PublicKeyId.fromJson(value);
        case 'PublicationId':
          return PublicationId.fromJson(value);
        case 'PushNotificationDeviceToken':
          return PushNotificationDeviceToken.fromJson(value);
        case 'PushNotificationEncryptionKey':
          return PushNotificationEncryptionKey.fromJson(value);
        case 'PushNotificationInfoSyncVersion':
          return PushNotificationInfoSyncVersion.fromJson(value);
        case 'PutContentToContentSlotResult':
          return PutContentToContentSlotResult.fromJson(value);
        case 'PutSignInWithApple':
          return PutSignInWithApple.fromJson(value);
        case 'PutSignInWithGoogle':
          return PutSignInWithGoogle.fromJson(value);
        case 'PutSignInWithResult':
          return PutSignInWithResult.fromJson(value);
        case 'ReasoningEffortConfig':
          return ReasoningEffortConfigTypeTransformer().decode(value);
        case 'ReceivedLikeId':
          return ReceivedLikeId.fromJson(value);
        case 'ReceivedLikesIteratorState':
          return ReceivedLikesIteratorState.fromJson(value);
        case 'ReceivedLikesPage':
          return ReceivedLikesPage.fromJson(value);
        case 'ReceivedLikesPageItem':
          return ReceivedLikesPageItem.fromJson(value);
        case 'ReceivedLikesSyncVersion':
          return ReceivedLikesSyncVersion.fromJson(value);
        case 'RefreshToken':
          return RefreshToken.fromJson(value);
        case 'RemoteBotLogin':
          return RemoteBotLogin.fromJson(value);
        case 'RemoteBotPassword':
          return RemoteBotPassword.fromJson(value);
        case 'ReportAccountInfo':
          return ReportAccountInfo.fromJson(value);
        case 'ReportChatInfo':
          return ReportChatInfo.fromJson(value);
        case 'ReportChatInfoInteractionState':
          return ReportChatInfoInteractionStateTypeTransformer().decode(value);
        case 'ReportContent':
          return ReportContent.fromJson(value);
        case 'ReportDetailed':
          return ReportDetailed.fromJson(value);
        case 'ReportDetailedInfo':
          return ReportDetailedInfo.fromJson(value);
        case 'ReportId':
          return ReportId.fromJson(value);
        case 'ReportIteratorMode':
          return ReportIteratorModeTypeTransformer().decode(value);
        case 'ReportIteratorQuery':
          return ReportIteratorQuery.fromJson(value);
        case 'ReportProcessingState':
          return ReportProcessingStateTypeTransformer().decode(value);
        case 'ReportQueueType':
          return ReportQueueTypeTypeTransformer().decode(value);
        case 'ReportType':
          return ReportType.fromJson(value);
        case 'RequestAppAttestChallenge':
          return RequestAppAttestChallenge.fromJson(value);
        case 'RequestAppAttestChallengeResult':
          return RequestAppAttestChallengeResult.fromJson(value);
        case 'RequestEmailLoginToken':
          return RequestEmailLoginToken.fromJson(value);
        case 'RequestEmailLoginTokenResult':
          return RequestEmailLoginTokenResult.fromJson(value);
        case 'ResetNewsIteratorResult':
          return ResetNewsIteratorResult.fromJson(value);
        case 'ResetReceivedLikesIteratorResult':
          return ResetReceivedLikesIteratorResult.fromJson(value);
        case 'SaveInfoBanners':
          return SaveInfoBanners.fromJson(value);
        case 'ScheduledTaskStatus':
          return ScheduledTaskStatus.fromJson(value);
        case 'ScheduledTaskType':
          return ScheduledTaskTypeTypeTransformer().decode(value);
        case 'ScheduledTaskTypeValue':
          return ScheduledTaskTypeValue.fromJson(value);
        case 'SearchAgeRange':
          return SearchAgeRange.fromJson(value);
        case 'SearchGroups':
          return SearchGroups.fromJson(value);
        case 'SecurityContentAdminInfo':
          return SecurityContentAdminInfo.fromJson(value);
        case 'SeenMessage':
          return SeenMessage.fromJson(value);
        case 'SendCustomEmail':
          return SendCustomEmail.fromJson(value);
        case 'SendFeedback':
          return SendFeedback.fromJson(value);
        case 'SendFeedbackResult':
          return SendFeedbackResult.fromJson(value);
        case 'SendLike':
          return SendLike.fromJson(value);
        case 'SendLikeResult':
          return SendLikeResult.fromJson(value);
        case 'SendMessageResult':
          return SendMessageResult.fromJson(value);
        case 'SendVerifyEmailMessageResult':
          return SendVerifyEmailMessageResult.fromJson(value);
        case 'SentBlocksPage':
          return SentBlocksPage.fromJson(value);
        case 'SentLikeId':
          return SentLikeId.fromJson(value);
        case 'SentLikesIteratorState':
          return SentLikesIteratorState.fromJson(value);
        case 'SentLikesPage':
          return SentLikesPage.fromJson(value);
        case 'SentMessageIdList':
          return SentMessageIdList.fromJson(value);
        case 'ServerMaintenanceStatus':
          return ServerMaintenanceStatus.fromJson(value);
        case 'ServerMessageType':
          return ServerMessageTypeTypeTransformer().decode(value);
        case 'ServerVersion':
          return ServerVersion.fromJson(value);
        case 'SetAccountBanState':
          return SetAccountBanState.fromJson(value);
        case 'SetEmailLoginEnabled':
          return SetEmailLoginEnabled.fromJson(value);
        case 'SetEmailVerified':
          return SetEmailVerified.fromJson(value);
        case 'SetInitialEmail':
          return SetInitialEmail.fromJson(value);
        case 'SetProfileContent':
          return SetProfileContent.fromJson(value);
        case 'SetProfileName':
          return SetProfileName.fromJson(value);
        case 'SignInWithAppleInfo':
          return SignInWithAppleInfo.fromJson(value);
        case 'SignInWithGoogleInfo':
          return SignInWithGoogleInfo.fromJson(value);
        case 'SignInWithLoginInfo':
          return SignInWithLoginInfo.fromJson(value);
        case 'SignInWithState':
          return SignInWithState.fromJson(value);
        case 'SoftwareInfo':
          return SoftwareInfo.fromJson(value);
        case 'SoftwareUpdateState':
          return SoftwareUpdateStateTypeTransformer().decode(value);
        case 'SoftwareUpdateStatus':
          return SoftwareUpdateStatus.fromJson(value);
        case 'StatisticsProfileVisibility':
          return StatisticsProfileVisibilityTypeTransformer().decode(value);
        case 'StringResource':
          return StringResource.fromJson(value);
        case 'SyncVersion':
          return SyncVersion.fromJson(value);
        case 'SystemInfo':
          return SystemInfo.fromJson(value);
        case 'TextInfoBanner':
          return TextInfoBanner.fromJson(value);
        case 'TimeGranularity':
          return TimeGranularityTypeTransformer().decode(value);
        case 'Translation':
          return Translation.fromJson(value);
        case 'TypingIndicatorConfig':
          return TypingIndicatorConfig.fromJson(value);
        case 'UnixTime':
          return UnixTime.fromJson(value);
        case 'UnreadNewsCount':
          return UnreadNewsCount.fromJson(value);
        case 'UnreadNewsCountResult':
          return UnreadNewsCountResult.fromJson(value);
        case 'UnsignedIntegerAttributeConfig':
          return UnsignedIntegerAttributeConfig.fromJson(value);
        case 'UpdateAssociationMembership':
          return UpdateAssociationMembership.fromJson(value);
        case 'UpdateAssociationMembershipType':
          return UpdateAssociationMembershipType.fromJson(value);
        case 'UpdateChatMessageReports':
          return UpdateChatMessageReports.fromJson(value);
        case 'UpdateCustomEmail':
          return UpdateCustomEmail.fromJson(value);
        case 'UpdateCustomReportEmpty':
          return UpdateCustomReportEmpty.fromJson(value);
        case 'UpdateCustomReportString':
          return UpdateCustomReportString.fromJson(value);
        case 'UpdateDataConsentSettings':
          return UpdateDataConsentSettings.fromJson(value);
        case 'UpdateNewsTranslation':
          return UpdateNewsTranslation.fromJson(value);
        case 'UpdateNewsTranslationResult':
          return UpdateNewsTranslationResult.fromJson(value);
        case 'UpdateProfileAttributesSchema':
          return UpdateProfileAttributesSchema.fromJson(value);
        case 'UpdateProfileContentReport':
          return UpdateProfileContentReport.fromJson(value);
        case 'UpdateProfileContentResult':
          return UpdateProfileContentResult.fromJson(value);
        case 'UpdateProfileNameReport':
          return UpdateProfileNameReport.fromJson(value);
        case 'UpdateProfileTextReport':
          return UpdateProfileTextReport.fromJson(value);
        case 'UpdateReportResult':
          return UpdateReportResult.fromJson(value);
        case 'VapidPublicKey':
          return VapidPublicKey.fromJson(value);
        case 'VerificationMethod':
          return VerificationMethodTypeTransformer().decode(value);
        case 'VerifyAppAttestationLogin':
          return VerifyAppAttestationLogin.fromJson(value);
        default:
          dynamic match;
          if (value is List && (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toList(growable: growable);
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toSet();
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,)),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(HttpStatus.internalServerError, 'Exception during deserialization.', error, trace,);
    }
    throw ApiException(HttpStatus.internalServerError, 'Could not find a suitable class for deserialization',);
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : ApiClient.fromJson(
        json.decode(message.json),
        targetType,
        growable: message.growable,
      );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async => value == null ? '' : json.encode(value);
