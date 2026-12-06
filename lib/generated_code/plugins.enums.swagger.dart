// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

enum AmazonRuntimeChecksumValidationStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('NOT_VALIDATED')
  notValidated('NOT_VALIDATED'),
  @JsonValue('PENDING_RESPONSE_READ')
  pendingResponseRead('PENDING_RESPONSE_READ'),
  @JsonValue('SUCCESSFUL')
  successful('SUCCESSFUL'),
  @JsonValue('INVALID')
  invalid('INVALID');

  final String? value;

  const AmazonRuntimeChecksumValidationStatus(this.value);
}

enum AmazonRuntimeCoreChecksumAlgorithm {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('NONE')
  none('NONE'),
  @JsonValue('CRC32C')
  crc32c('CRC32C'),
  @JsonValue('CRC32')
  crc32('CRC32'),
  @JsonValue('SHA256')
  sha256('SHA256'),
  @JsonValue('SHA1')
  sha1('SHA1'),
  @JsonValue('CRC64NVME')
  crc64nvme('CRC64NVME');

  final String? value;

  const AmazonRuntimeCoreChecksumAlgorithm(this.value);
}

enum FwStandardModulesPluginsAmazonWebServicesS3BucketOwnershipStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Unknown')
  unknown('Unknown'),
  @JsonValue('Available')
  available('Available'),
  @JsonValue('OwnedByUs')
  ownedbyus('OwnedByUs'),
  @JsonValue('OwnedByOther')
  ownedbyother('OwnedByOther');

  final String? value;

  const FwStandardModulesPluginsAmazonWebServicesS3BucketOwnershipStatus(
    this.value,
  );
}

enum FwStandardSqlServerAttributesFwExcelOptions {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Required')
  required('Required'),
  @JsonValue('Recommended')
  recommended('Recommended'),
  @JsonValue('Optional')
  optional('Optional'),
  @JsonValue('Omit')
  omit('Omit'),
  @JsonValue('None')
  none('None');

  final String? value;

  const FwStandardSqlServerAttributesFwExcelOptions(this.value);
}

enum FwStandardSqlServerFwDataTypes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Text')
  text('Text'),
  @JsonValue('NonTrimmableText')
  nontrimmabletext('NonTrimmableText'),
  @JsonValue('Date')
  date('Date'),
  @JsonValue('Time')
  time('Time'),
  @JsonValue('DateTime')
  datetime('DateTime'),
  @JsonValue('DateTimeOffset')
  datetimeoffset('DateTimeOffset'),
  @JsonValue('CreditCardExpirationDate')
  creditcardexpirationdate('CreditCardExpirationDate'),
  @JsonValue('Decimal')
  decimal('Decimal'),
  @JsonValue('DecimalStringNoTrailingZeros')
  decimalstringnotrailingzeros('DecimalStringNoTrailingZeros'),
  @JsonValue('DecimalString1Digit')
  decimalstring1digit('DecimalString1Digit'),
  @JsonValue('DecimalString2Digits')
  decimalstring2digits('DecimalString2Digits'),
  @JsonValue('DecimalString3Digits')
  decimalstring3digits('DecimalString3Digits'),
  @JsonValue('DecimalString4Digits')
  decimalstring4digits('DecimalString4Digits'),
  @JsonValue('DecimalString8Digits')
  decimalstring8digits('DecimalString8Digits'),
  @JsonValue('Boolean')
  boolean('Boolean'),
  @JsonValue('CurrencyString')
  currencystring('CurrencyString'),
  @JsonValue('CurrencyStringNoDollarSign')
  currencystringnodollarsign('CurrencyStringNoDollarSign'),
  @JsonValue('CurrencyStringNoDollarSignNoDecimalPlaces')
  currencystringnodollarsignnodecimalplaces(
    'CurrencyStringNoDollarSignNoDecimalPlaces',
  ),
  @JsonValue('PhoneUS')
  phoneus('PhoneUS'),
  @JsonValue('ZipcodeUS')
  zipcodeus('ZipcodeUS'),
  @JsonValue('PercentageWholeNumber')
  percentagewholenumber('PercentageWholeNumber'),
  @JsonValue('Percentage2Digits')
  percentage2digits('Percentage2Digits'),
  @JsonValue('Percentage4Digits')
  percentage4digits('Percentage4Digits'),
  @JsonValue('OleToHtmlColor')
  oletohtmlcolor('OleToHtmlColor'),
  @JsonValue('Integer')
  integer('Integer'),
  @JsonValue('JpgDataUrl')
  jpgdataurl('JpgDataUrl'),
  @JsonValue('UTCDateTime')
  utcdatetime('UTCDateTime'),
  @JsonValue('Email')
  email('Email');

  final String? value;

  const FwStandardSqlServerFwDataTypes(this.value);
}

enum SystemNetHttpStatusCode {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Continue')
  $continue('Continue'),
  @JsonValue('SwitchingProtocols')
  switchingprotocols('SwitchingProtocols'),
  @JsonValue('Processing')
  processing('Processing'),
  @JsonValue('EarlyHints')
  earlyhints('EarlyHints'),
  @JsonValue('OK')
  ok('OK'),
  @JsonValue('Created')
  created('Created'),
  @JsonValue('Accepted')
  accepted('Accepted'),
  @JsonValue('NonAuthoritativeInformation')
  nonauthoritativeinformation('NonAuthoritativeInformation'),
  @JsonValue('NoContent')
  nocontent('NoContent'),
  @JsonValue('ResetContent')
  resetcontent('ResetContent'),
  @JsonValue('PartialContent')
  partialcontent('PartialContent'),
  @JsonValue('MultiStatus')
  multistatus('MultiStatus'),
  @JsonValue('AlreadyReported')
  alreadyreported('AlreadyReported'),
  @JsonValue('IMUsed')
  imused('IMUsed'),
  @JsonValue('MultipleChoices')
  multiplechoices('MultipleChoices'),
  @JsonValue('MovedPermanently')
  movedpermanently('MovedPermanently'),
  @JsonValue('Found')
  found('Found'),
  @JsonValue('SeeOther')
  seeother('SeeOther'),
  @JsonValue('NotModified')
  notmodified('NotModified'),
  @JsonValue('UseProxy')
  useproxy('UseProxy'),
  @JsonValue('Unused')
  unused('Unused'),
  @JsonValue('RedirectKeepVerb')
  redirectkeepverb('RedirectKeepVerb'),
  @JsonValue('PermanentRedirect')
  permanentredirect('PermanentRedirect'),
  @JsonValue('BadRequest')
  badrequest('BadRequest'),
  @JsonValue('Unauthorized')
  unauthorized('Unauthorized'),
  @JsonValue('PaymentRequired')
  paymentrequired('PaymentRequired'),
  @JsonValue('Forbidden')
  forbidden('Forbidden'),
  @JsonValue('NotFound')
  notfound('NotFound'),
  @JsonValue('MethodNotAllowed')
  methodnotallowed('MethodNotAllowed'),
  @JsonValue('NotAcceptable')
  notacceptable('NotAcceptable'),
  @JsonValue('ProxyAuthenticationRequired')
  proxyauthenticationrequired('ProxyAuthenticationRequired'),
  @JsonValue('RequestTimeout')
  requesttimeout('RequestTimeout'),
  @JsonValue('Conflict')
  conflict('Conflict'),
  @JsonValue('Gone')
  gone('Gone'),
  @JsonValue('LengthRequired')
  lengthrequired('LengthRequired'),
  @JsonValue('PreconditionFailed')
  preconditionfailed('PreconditionFailed'),
  @JsonValue('RequestEntityTooLarge')
  requestentitytoolarge('RequestEntityTooLarge'),
  @JsonValue('RequestUriTooLong')
  requesturitoolong('RequestUriTooLong'),
  @JsonValue('UnsupportedMediaType')
  unsupportedmediatype('UnsupportedMediaType'),
  @JsonValue('RequestedRangeNotSatisfiable')
  requestedrangenotsatisfiable('RequestedRangeNotSatisfiable'),
  @JsonValue('ExpectationFailed')
  expectationfailed('ExpectationFailed'),
  @JsonValue('MisdirectedRequest')
  misdirectedrequest('MisdirectedRequest'),
  @JsonValue('UnprocessableEntity')
  unprocessableentity('UnprocessableEntity'),
  @JsonValue('Locked')
  locked('Locked'),
  @JsonValue('FailedDependency')
  faileddependency('FailedDependency'),
  @JsonValue('UpgradeRequired')
  upgraderequired('UpgradeRequired'),
  @JsonValue('PreconditionRequired')
  preconditionrequired('PreconditionRequired'),
  @JsonValue('TooManyRequests')
  toomanyrequests('TooManyRequests'),
  @JsonValue('RequestHeaderFieldsTooLarge')
  requestheaderfieldstoolarge('RequestHeaderFieldsTooLarge'),
  @JsonValue('UnavailableForLegalReasons')
  unavailableforlegalreasons('UnavailableForLegalReasons'),
  @JsonValue('InternalServerError')
  internalservererror('InternalServerError'),
  @JsonValue('NotImplemented')
  notimplemented('NotImplemented'),
  @JsonValue('BadGateway')
  badgateway('BadGateway'),
  @JsonValue('ServiceUnavailable')
  serviceunavailable('ServiceUnavailable'),
  @JsonValue('GatewayTimeout')
  gatewaytimeout('GatewayTimeout'),
  @JsonValue('HttpVersionNotSupported')
  httpversionnotsupported('HttpVersionNotSupported'),
  @JsonValue('VariantAlsoNegotiates')
  variantalsonegotiates('VariantAlsoNegotiates'),
  @JsonValue('InsufficientStorage')
  insufficientstorage('InsufficientStorage'),
  @JsonValue('LoopDetected')
  loopdetected('LoopDetected'),
  @JsonValue('NotExtended')
  notextended('NotExtended'),
  @JsonValue('NetworkAuthenticationRequired')
  networkauthenticationrequired('NetworkAuthenticationRequired');

  final String? value;

  const SystemNetHttpStatusCode(this.value);
}

enum WebApiModulesPluginsCreditCardCreditCardOrderDepositRequestPayWithTypes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('NOTSET')
  notset('NOTSET'),
  @JsonValue('TOKENIZEDCARDNUMBER')
  tokenizedcardnumber('TOKENIZEDCARDNUMBER'),
  @JsonValue('SAVEDCARD')
  savedcard('SAVEDCARD'),
  @JsonValue('NEWCARD')
  newcard('NEWCARD'),
  @JsonValue('TRACKDATA')
  trackdata('TRACKDATA'),
  @JsonValue('EMAIL')
  email('EMAIL'),
  @JsonValue('WEBPAY')
  webpay('WEBPAY'),
  @JsonValue('PINPAD')
  pinpad('PINPAD');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardOrderDepositRequestPayWithTypes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginAuthorizeResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Pending')
  pending('Pending'),
  @JsonValue('Approved')
  approved('Approved'),
  @JsonValue('Retry')
  retry('Retry'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('Error')
  error('Error'),
  @JsonValue('Sent')
  sent('Sent');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginAuthorizeResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginBinResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Ok')
  ok('Ok'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginBinResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginCaptureResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Authorized')
  authorized('Authorized'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('QueuedForCapture')
  queuedforcapture('QueuedForCapture'),
  @JsonValue('Voided')
  voided('Voided'),
  @JsonValue('ZeroAmount')
  zeroamount('ZeroAmount'),
  @JsonValue('Unauthorized')
  unauthorized('Unauthorized'),
  @JsonValue('BadRequest')
  badrequest('BadRequest'),
  @JsonValue('Error')
  error('Error'),
  @JsonValue('InternalServerError')
  internalservererror('InternalServerError');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginCaptureResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginCreateOrUpdateProfileResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Approved')
  approved('Approved'),
  @JsonValue('Retry')
  retry('Retry'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginCreateOrUpdateProfileResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginDeleteProfileResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Ok')
  ok('Ok'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginDeleteProfileResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginGetDefaultSurchargeAmountResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Ok')
  ok('Ok'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginGetDefaultSurchargeAmountResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginRefundResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Approved')
  approved('Approved'),
  @JsonValue('Retry')
  retry('Retry'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginRefundResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPluginVoidResponseStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Approved')
  approved('Approved'),
  @JsonValue('Retry')
  retry('Retry'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('Error')
  error('Error');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPluginVoidResponseStatusCodes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardCreditCardPreAuthorizationRequestPaymentTypes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('PINPAD')
  pinpad('PINPAD'),
  @JsonValue('TOKENIZEDCARDNUMBER')
  tokenizedcardnumber('TOKENIZEDCARDNUMBER'),
  @JsonValue('SAVEDCARD')
  savedcard('SAVEDCARD'),
  @JsonValue('NEWCARD')
  newcard('NEWCARD'),
  @JsonValue('TRACKDATA')
  trackdata('TRACKDATA'),
  @JsonValue('EMAIL')
  email('EMAIL'),
  @JsonValue('WEBPAY')
  webpay('WEBPAY');

  final String? value;

  const WebApiModulesPluginsCreditCardCreditCardPreAuthorizationRequestPaymentTypes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardProcessCreditCardCardUsageTypes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('CREDIT')
  credit('CREDIT'),
  @JsonValue('DEBIT')
  debit('DEBIT');

  final String? value;

  const WebApiModulesPluginsCreditCardProcessCreditCardCardUsageTypes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardProcessCreditCardPaymentCardTypes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('OTHER')
  other('OTHER'),
  @JsonValue('AMEX')
  amex('AMEX'),
  @JsonValue('VISA')
  visa('VISA'),
  @JsonValue('MC')
  mc('MC'),
  @JsonValue('DISC')
  disc('DISC');

  final String? value;

  const WebApiModulesPluginsCreditCardProcessCreditCardPaymentCardTypes(
    this.value,
  );
}

enum WebApiModulesPluginsCreditCardUpdatePreAuthorizationStatusCodes {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('Approved')
  approved('Approved'),
  @JsonValue('Declined')
  declined('Declined'),
  @JsonValue('FraudDetected')
  frauddetected('FraudDetected'),
  @JsonValue('Void')
  $void('Void'),
  @JsonValue('VoidFailed')
  voidfailed('VoidFailed');

  final String? value;

  const WebApiModulesPluginsCreditCardUpdatePreAuthorizationStatusCodes(
    this.value,
  );
}
