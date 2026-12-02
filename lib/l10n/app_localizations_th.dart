// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get languageTooltip => 'ภาษา';

  @override
  String get languageSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get demoWorkspaceName => 'พื้นที่ทำงานสาธิต';

  @override
  String get noticeDismiss => 'ปิด';

  @override
  String get brandLogoLabel => 'โลโก้ Autopilot Companion';

  @override
  String get privacyButton => 'ความเป็นส่วนตัว';

  @override
  String get privacyTitle => 'ความเป็นส่วนตัวและข้อมูลแอป';

  @override
  String get privacyBody =>
      'กล้องจะถูกใช้เฉพาะภายในเครื่องสแกนเท่านั้น รูปภาพจะถูกประมวลผลบนอุปกรณ์และจะไม่ถูกอัปโหลดไปยัง Carecon หรือ Microsoft ภาพที่ถ่ายด้วยกล้องบน Windows จะถูกลบออกจากโฟลเดอร์ชั่วคราวของแอปหลังจากถอดรหัสแล้ว\n\nตัวระบุอุปกรณ์ ชื่ออุปกรณ์ และการกำหนดผู้ใช้ จะถูกแลกเปลี่ยนโดยตรงกับ Microsoft Graph ในผู้เช่าที่เลือก เพื่อดำเนินงานการจัดการที่ร้องขอ ไม่มีโฆษณาและไม่มีการเก็บข้อมูลการวิเคราะห์\n\nID ผู้เช่าและ ID ไคลเอ็นต์สาธารณะจะถูกจัดเก็บไว้ในเครื่อง ส่วนโทเค็นการเข้าถึงและข้อมูลอุปกรณ์จะอยู่ในหน่วยความจำเท่านั้น การเลือก \"สิ้นสุดเซสชันแอป\" จะลบข้อมูลเหล่านี้ แต่จะไม่ออกจากระบบ Windows หรือบัญชี Microsoft ของคุณในเบราว์เซอร์\n\nเฉพาะเมื่อคุณเปิด \"บันทึกข้อมูลรับรอง\" ในการตั้งค่า ชื่อผู้ใช้ รหัสผ่าน หรือรหัสลับไคลเอ็นต์ของคุณจะถูกจัดเก็บแบบเข้ารหัสใน keychain หรือ keystore ของอุปกรณ์นี้ คุณสามารถลบข้อมูลเหล่านี้ในการตั้งค่าได้ตลอดเวลา\n\nหากคุณเปิดการล็อกแอปในการตั้งค่า แอปจะเปิดได้ก็ต่อเมื่อระบบปฏิบัติการยืนยันตัวตนของคุณด้วยลายนิ้วมือ ใบหน้า หรือ PIN ของอุปกรณ์แล้วเท่านั้น แอปจะไม่ได้รับหรือจัดเก็บข้อมูลชีวมาตร\n\nแอปไม่สร้างบัญชีผู้ใช้ บัญชีงานได้รับการจัดการและลบโดยองค์กรของคุณ Microsoft อาจบันทึกเหตุการณ์การลงชื่อเข้าใช้และการจัดการตามนโยบายของผู้เช่าของคุณ';

  @override
  String get privacyLicenses => 'สัญญาอนุญาตโอเพนซอร์ส';

  @override
  String get privacyClose => 'รับทราบ';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING ในแบบใหม่';

  @override
  String get loginHeroTitle => 'สแกน\nกำหนดค่า\nปรับใช้';

  @override
  String get loginHeroSubtitle =>
      'ตั้งแต่ QR code ของ White Glove ไปจนถึงการกำหนดค่าอุปกรณ์ที่ถูกต้อง เวิร์กโฟลว์เดียวที่ชัดเจนสำหรับทีม IT ของคุณ';

  @override
  String get chipQrBarcode => 'QR และบาร์โค้ด';

  @override
  String get loginTitle => 'ผู้เช่าของคุณ\nพื้นที่ทำงานของคุณ';

  @override
  String get loginIntro =>
      'ลงชื่อเข้าใช้ด้วยบัญชีงาน Microsoft ของคุณ อย่างปลอดภัยในเบราว์เซอร์ของระบบ พร้อมรองรับ MFA';

  @override
  String get tenantIdLabel => 'ID ไดเรกทอรี (ผู้เช่า)';

  @override
  String get clientIdLabel => 'ID แอปพลิเคชัน (ไคลเอ็นต์)';

  @override
  String get clientSecretNote =>
      'ไม่ต้องลงทะเบียนแอป: แอปใช้ไคลเอ็นต์สาธารณะ Microsoft Graph Command Line Tools จาก Microsoft รหัสผ่านและ MFA ของคุณจะป้อนในหน้าของ Microsoft เท่านั้น ห้ามป้อนรหัสลับไคลเอ็นต์';

  @override
  String get signingIn => 'กำลังลงชื่อเข้าใช้ …';

  @override
  String get signInButton => 'ลงชื่อเข้าใช้ด้วย Microsoft';

  @override
  String get exploreDemo => 'ลองใช้เดโมแบบออฟไลน์';

  @override
  String get clearConfig => 'ล้างการกำหนดค่า';

  @override
  String get accountFallback => 'บัญชี Microsoft';

  @override
  String get navWorkspace => 'พื้นที่ทำงาน';

  @override
  String get navConnection => 'การเชื่อมต่อ';

  @override
  String get endSessionTooltip => 'สิ้นสุดเซสชันแอป (ไม่ออกจากระบบ Windows)';

  @override
  String get demoBanner =>
      'เดโม • ข้อมูลสมมติเท่านั้น ไม่มีการเชื่อมต่อกับ Microsoft การเปลี่ยนแปลงจะอยู่ในหน่วยความจำจนกว่าคุณจะออกจากพื้นที่ทำงานสาธิตนี้';

  @override
  String get metricDevicesLoaded => 'อุปกรณ์ที่โหลดแล้ว';

  @override
  String get metricLoadedMore => 'โหลดแล้ว • ยังมีเพิ่มเติม';

  @override
  String get metricOnDevice => 'ประมวลผลบนอุปกรณ์';

  @override
  String get metricOffline => 'ออฟไลน์';

  @override
  String get metricDelegated => 'การเข้าถึงแบบมอบอำนาจ';

  @override
  String get devicesTitle => 'อุปกรณ์ Autopilot';

  @override
  String get reloadDevices => 'โหลดอุปกรณ์ใหม่';

  @override
  String get searchSerialHint => 'ค้นหาหมายเลขซีเรียล';

  @override
  String get emptyDevicesTitle => 'ไม่พบอุปกรณ์';

  @override
  String get emptyDevicesError => 'ไม่สามารถโหลดอุปกรณ์ได้';

  @override
  String get emptyDevicesBody =>
      'ค้นหาด้วยหมายเลขซีเรียล หรือสแกน QR code ของ pre-provisioning (White Glove)';

  @override
  String get noGroupTag => 'ไม่มีแท็กกลุ่ม';

  @override
  String get loadMoreDevices => 'โหลดอุปกรณ์เพิ่มเติม';

  @override
  String get heroKicker => 'พร้อมสำหรับลูกค้ารายถัดไป';

  @override
  String get heroHeadline => 'สแกนครั้งเดียว\nทุกอย่างอยู่ในที่ที่ถูกต้อง';

  @override
  String get heroBody =>
      'ระบุอุปกรณ์ ตรวจสอบการกำหนด ปรับการกำหนดค่า\nเวิร์กโฟลว์ pre-provisioning ของคุณที่ไม่อ้อมค้อม';

  @override
  String get scanDeviceCode => 'สแกนรหัสอุปกรณ์';

  @override
  String get connectionTitle => 'การเชื่อมต่อและความโปร่งใส';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'ผู้เช่า: $tenant\nบัญชี: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot เป็นแหล่งข้อมูลของชื่ออุปกรณ์ที่วางแผนไว้ แท็กกลุ่ม และผู้ใช้ Autopilot ส่วน Entra ID และ Intune จะถูกอ่านแยกกัน การเปลี่ยนแปลงที่ทำที่นี่จะไม่เปลี่ยนชื่ออุปกรณ์ Windows ที่ได้รับการจัดการอยู่แล้ว และไม่เปลี่ยนผู้ใช้หลักใน Intune\n\nในช่วง pre-provisioning ระเบียน Entra และ Intune อาจยังไม่มี แอปจะไม่เริ่มการปรับใช้ การ reseal หรือการรีสตาร์ตเด็ดขาด';

  @override
  String get showPrivacyNotice => 'แสดงประกาศความเป็นส่วนตัว';

  @override
  String get findDeviceTitle => 'ค้นหาอุปกรณ์จากรหัส';

  @override
  String get findDeviceIntro =>
      'รหัสนี้ไม่ทำการเปลี่ยนแปลงใดๆ ค้นหาในผู้เช่าที่ลงชื่อเข้าใช้อยู่ในขณะนี้:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'หมายเลขซีเรียล: $serial';
  }

  @override
  String get notIncluded => 'ไม่รวมอยู่';

  @override
  String findTenant(Object tenant) {
    return 'ผู้เช่า: $tenant';
  }

  @override
  String get findDeviceAction => 'ค้นหาอุปกรณ์';

  @override
  String get configureDevice => 'กำหนดค่าอุปกรณ์';

  @override
  String get reloadState => 'โหลดสถานะใหม่';

  @override
  String get demoDeviceBanner => 'เดโม • ไม่มีการเปลี่ยนแปลงอุปกรณ์จริง';

  @override
  String get newClient => 'ลูกค้าใหม่';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'ละทิ้งฉบับร่าง?';

  @override
  String get reloadDiscardBody =>
      'การโหลดใหม่จะละทิ้งข้อมูลที่คุณป้อนซึ่งยังไม่ได้บันทึก';

  @override
  String get leaveDiscardBody =>
      'ข้อมูลที่ยังไม่ได้บันทึกจะถูกละทิ้งเมื่อออกจากหน้านี้';

  @override
  String get confirmDemo => 'ใช้ในเดโม';

  @override
  String get confirmChange => 'ยืนยันการเปลี่ยนแปลง';

  @override
  String get reloadedDemo =>
      'อ่านข้อมูลจากเดโมอีกครั้งแล้ว การเปลี่ยนแปลงบนคลาวด์อาจแสดงล่าช้า โปรดตรวจสอบค่าเป้าหมาย';

  @override
  String get reloadedCloud =>
      'อ่านข้อมูลจาก Microsoft อีกครั้งแล้ว การเปลี่ยนแปลงบนคลาวด์อาจแสดงล่าช้า โปรดตรวจสอบค่าเป้าหมาย';

  @override
  String get saveConfirmTitle => 'เปลี่ยนการกำหนดค่า Autopilot หรือไม่?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'อุปกรณ์: $serial\nID Autopilot: $id\n\nชื่อที่วางแผนไว้: $oldName → $newName\nแท็กกลุ่ม: $oldTag → $newTag\n\nการดำเนินการนี้จะเปลี่ยนการกำหนดค่า Autopilot ไม่ใช่ชื่อปัจจุบันของอุปกรณ์ Windows ที่ได้รับการจัดการอยู่แล้ว โปรไฟล์และการกำหนดกลุ่มอาจเปลี่ยนแปลงเนื่องจากแท็กกลุ่มใหม่';
  }

  @override
  String get saveDoneDemo =>
      'ใช้การเปลี่ยนแปลงในเดโมแล้ว โหลดใหม่เพื่อดูสถานะปัจจุบัน';

  @override
  String get saveDoneCloud =>
      'Microsoft ยอมรับคำขอเปลี่ยนแปลงแล้ว (HTTP 204) ซึ่งยังไม่ยืนยันว่าการปรับใช้และโปรไฟล์ได้รับการเปลี่ยนแปลงแล้ว โปรดรอสักครู่แล้วโหลดใหม่';

  @override
  String get assignRemoveTitle => 'ลบการกำหนด Autopilot หรือไม่?';

  @override
  String get assignTitle => 'กำหนดผู้ใช้ Autopilot หรือไม่?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'อุปกรณ์: $serial\n\nปัจจุบัน: $current\nใหม่: $next\n\nการดำเนินการนี้เปลี่ยนเฉพาะผู้ใช้ Autopilot ไม่เปลี่ยนผู้ใช้หลักใน Intune และไม่เปลี่ยนเจ้าของอุปกรณ์ Entra';
  }

  @override
  String get notAssignedShort => 'ไม่ได้กำหนด';

  @override
  String get noAssignmentShort => 'ไม่มีการกำหนด';

  @override
  String get assignDoneDemo =>
      'บันทึกคำขอกำหนดในเดโมแล้ว โปรดโหลดใหม่และตรวจสอบสถานะ';

  @override
  String get assignDoneCloud =>
      'Microsoft ยอมรับคำขอกำหนดแล้ว โปรดโหลดใหม่และตรวจสอบสถานะ';

  @override
  String get scanNameTitle => 'สแกนชื่ออุปกรณ์';

  @override
  String get useScannedNameTitle => 'ใช้ชื่อที่สแกนหรือไม่?';

  @override
  String useScannedNameBody(Object name) {
    return 'ฉบับร่างใหม่: $name\n\nยังไม่มีการเปลี่ยนแปลงบนคลาวด์';
  }

  @override
  String get autopilotConfigTitle => 'การกำหนดค่า Autopilot';

  @override
  String get autopilotConfigIntro =>
      'ค่าเป้าหมายสำหรับการปรับใช้ หมายเลขซีเรียลและ hardware ID จะไม่เปลี่ยนแปลง';

  @override
  String get plannedNameLabel => 'ชื่ออุปกรณ์ Windows ที่วางแผนไว้';

  @override
  String get plannedNameHelper => 'ว่าง = ตั้งชื่อตามโปรไฟล์การปรับใช้';

  @override
  String get scanNameTooltip => 'อ่านชื่ออุปกรณ์จาก QR code / บาร์โค้ด';

  @override
  String get groupTagLabel => 'แท็กกลุ่ม';

  @override
  String get reviewSave => 'ตรวจสอบและบันทึกการเปลี่ยนแปลง';

  @override
  String get reloadCloudState => 'โหลดสถานะคลาวด์ใหม่';

  @override
  String get autopilotUserTitle => 'ผู้ใช้ Autopilot';

  @override
  String get noDisplayName => 'ไม่ได้กำหนดชื่อที่แสดง';

  @override
  String get noUserAssigned => 'ไม่ได้กำหนดผู้ใช้';

  @override
  String get selectUser => 'เลือกผู้ใช้';

  @override
  String get removeAssignment => 'ลบการกำหนด';

  @override
  String get identityTitle => 'ข้อมูลประจำตัวและสถานะการจัดการปัจจุบัน';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'หมายเลขซีเรียล (อ่านอย่างเดียว)';

  @override
  String get labelEnrollmentState => 'สถานะการลงทะเบียน';

  @override
  String contextNotLoaded(Object error) {
    return 'ข้อมูล Intune/Entra โหลดไม่สมบูรณ์: $error';
  }

  @override
  String get noIntuneRecord =>
      'ยังไม่มีระเบียน Intune หรือระเบียนที่เชื่อมโยงถูกลบแล้ว กรณีนี้อาจเป็นเรื่องปกติในช่วง pre-provisioning';

  @override
  String get labelCurrentName => 'ชื่อปัจจุบัน';

  @override
  String get labelOs => 'ระบบปฏิบัติการ';

  @override
  String get labelCompliance => 'การปฏิบัติตามข้อกำหนด';

  @override
  String get labelLastSync => 'ซิงค์ล่าสุด';

  @override
  String get labelIntuneUser => 'ผู้ใช้ Intune';

  @override
  String get noEntraIdentity => 'ยังไม่พบข้อมูลประจำตัวอุปกรณ์ Entra';

  @override
  String get labelDisplayName => 'ชื่อที่แสดง';

  @override
  String get labelDeviceId => 'ID อุปกรณ์';

  @override
  String get labelJoinType => 'ประเภทการเข้าร่วม';

  @override
  String get labelEnabled => 'เปิดใช้งาน';

  @override
  String get pickerTitle => 'ค้นหาผู้ใช้ในผู้เช่า';

  @override
  String get pickerLabel => 'ชื่อหรือ UPN (ขึ้นต้นด้วย)';

  @override
  String get pickerLimit =>
      'แสดงสูงสุด 25 รายการ โปรดปรับการค้นหาให้แคบลงหากจำเป็น';

  @override
  String get pickerSearch => 'ค้นหา';

  @override
  String get scanCodeTitle => 'สแกนรหัส';

  @override
  String get scanNotice =>
      'กล้องจะเริ่มทำงานหลังจากที่คุณอนุญาตเท่านั้น QR code และบาร์โค้ดจะถูกถอดรหัสบนอุปกรณ์นี้ ไม่มีการอัปโหลดรูปภาพและไม่มีการเปลี่ยนแปลงใดๆ โดยอัตโนมัติ';

  @override
  String get startCamera => 'เปิดกล้อง';

  @override
  String get captureDecode => 'ถ่ายภาพและถอดรหัส';

  @override
  String get stopCamera => 'ปิดกล้อง';

  @override
  String get importImage => 'นำเข้ารูปภาพ';

  @override
  String get manualTitle => 'เครื่องสแกนฮาร์ดแวร์หรือการป้อนด้วยตนเอง';

  @override
  String get manualHint =>
      'เครื่องสแกน USB และ Bluetooth จะพิมพ์ลงในช่องนี้ และมักจะจบด้วย Enter';

  @override
  String get codeContentLabel => 'เนื้อหาของรหัส';

  @override
  String get codeContentHint => 'หมายเลขซีเรียล ชื่ออุปกรณ์ หรือข้อความ QR';

  @override
  String get useText => 'ใช้ข้อความ';

  @override
  String get cameraPreview => 'ตัวอย่างกล้อง';

  @override
  String get cameraOff => 'กล้องปิดอยู่';

  @override
  String get imageTypeLabel => 'รูปภาพรหัส';

  @override
  String get statusUnauthorized => 'เซสชันหมดอายุ โปรดลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get statusForbidden =>
      'ไม่มีสิทธิ์ โปรดตรวจสอบความยินยอมของผู้ดูแลระบบ บทบาท Intune และใบอนุญาต';

  @override
  String get statusNotFound =>
      'ไม่พบอุปกรณ์ โปรดตรวจสอบรหัสและผู้เช่าที่ใช้งานอยู่';

  @override
  String get statusConflict =>
      'ขัดแย้งกับการเปลี่ยนแปลงอื่น โปรดโหลดอุปกรณ์ใหม่';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft กำลังจำกัดจำนวนคำขอ โปรดลองอีกครั้งใน $seconds วินาที';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft กำลังจำกัดจำนวนคำขอ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get statusRejected =>
      'Microsoft Graph ปฏิเสธคำขอ โปรดโหลดใหม่ก่อนลองเปลี่ยนแปลงอีกครั้ง';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID คำขอ: $requestId';
  }

  @override
  String get msgGuidInvalid => 'โปรดป้อน GUID ที่ถูกต้อง';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 อักขระ: ตัวอักษร ตัวเลข ยัติภังค์ และต้องไม่เป็นตัวเลขล้วน';

  @override
  String get msgGroupTagTooLong => 'แท็กกลุ่ม: สูงสุด 128 อักขระ';

  @override
  String get msgNoControlCharacters => 'ไม่อนุญาตให้ใช้อักขระควบคุม';

  @override
  String get msgControlCharactersNotAllowed => 'ไม่อนุญาตให้ใช้อักขระควบคุม';

  @override
  String get msgScanEmpty => 'โปรดป้อนหรือสแกนรหัส';

  @override
  String get msgScanTooLarge => 'รหัสมีขนาดใหญ่เกินไป (สูงสุด 16 KB)';

  @override
  String get msgPickerQueryTooShort => 'โปรดป้อนอย่างน้อยสองอักขระ';

  @override
  String get msgSearchTooShort => 'ป้อนอย่างน้อยสองอักขระเพื่อค้นหา';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'รหัสว่างเปล่าหรือมีขนาดใหญ่เกินไป (สูงสุด 16 KB)';

  @override
  String get msgMultiBlockUnsupported =>
      'ไม่รองรับ QR code แบบหลายบล็อก โปรดสแกนหมายเลขซีเรียลแทน';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'ฟิลด์ในรหัสอุปกรณ์ไม่ถูกต้อง: $field';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId ใน QR code ไม่ใช่ GUID ที่ถูกต้อง';

  @override
  String get msgTenantIdInvalid => 'TenantId ใน QR code ไม่ใช่ GUID ที่ถูกต้อง';

  @override
  String get msgCodeWithoutIdentifier =>
      'ไม่พบ ZtdId, SerialNumber หรือ DeviceName ใน QR code';

  @override
  String get msgTextCodeInvalid => 'รหัสข้อความยาวเกินไปหรือมีอักขระควบคุม';

  @override
  String get msgUrlRejected =>
      'ที่อยู่เว็บไม่ใช่รหัสอุปกรณ์และจะไม่ถูกเปิดเด็ดขาด';

  @override
  String get msgJsonInvalid => 'QR code ไม่มี JSON ที่ถูกต้อง';

  @override
  String get msgJsonObjectRequired => 'รหัสอุปกรณ์ต้องมีออบเจ็กต์ JSON';

  @override
  String get msgTenantMismatch =>
      'QR code นี้เป็นของผู้เช่ารายอื่น ไม่ได้ส่งคำขอใดๆ';

  @override
  String get msgNameOnlyCode =>
      'รหัสนี้มีเฉพาะชื่ออุปกรณ์ โปรดสแกนหมายเลขซีเรียลหรือรหัส pre-provisioning';

  @override
  String get msgNoNameInCode => 'ไม่มีชื่ออุปกรณ์ในรหัสนี้ โปรดสแกนป้ายชื่อ';

  @override
  String get msgGuidsRequired =>
      'ID ผู้เช่าและ ID ไคลเอ็นต์ต้องเป็น GUID ที่ถูกต้อง';

  @override
  String get msgInvalidCallback =>
      'ที่อยู่ callback ของการลงชื่อเข้าใช้ไม่ถูกต้อง';

  @override
  String get msgBrowserNotOpened => 'ไม่สามารถเปิดเบราว์เซอร์ของระบบได้';

  @override
  String get msgSignInExpired => 'การลงชื่อเข้าใช้หมดอายุแล้ว';

  @override
  String get msgSignInUnmatched =>
      'ไม่สามารถจับคู่การตอบกลับของการลงชื่อเข้าใช้ได้';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft ปฏิเสธการลงชื่อเข้าใช้: $error โปรดตรวจสอบผู้เช่า สิทธิ์ และการเข้าถึงแบบมีเงื่อนไข';
  }

  @override
  String get msgNoAuthCode => 'Microsoft ไม่ส่งรหัสการอนุญาตกลับมา';

  @override
  String get msgSignInDiscarded => 'การลงชื่อเข้าใช้นี้ถูกละทิ้งแล้ว';

  @override
  String msgSignInCancelled(Object code) {
    return 'ยกเลิกการลงชื่อเข้าใช้หรือเกิดข้อผิดพลาดของเบราว์เซอร์ ($code)';
  }

  @override
  String get msgSignInNoNetwork =>
      'ไม่มีการเชื่อมต่อเครือข่ายสำหรับการลงชื่อเข้าใช้';

  @override
  String get msgSignInUnreachable =>
      'ไม่สามารถเข้าถึงการลงชื่อเข้าใช้ของ Microsoft ได้';

  @override
  String get msgSignInTimeout => 'การลงชื่อเข้าใช้ของ Microsoft หมดเวลา';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'คำขอโทเค็นล้มเหลว (HTTP $status) โปรดลงชื่อเข้าใช้อีกครั้งและตรวจสอบความยินยอมของผู้ดูแลระบบ';
  }

  @override
  String get msgTokenInvalid => 'การตอบกลับโทเค็นจาก Microsoft ไม่ถูกต้อง';

  @override
  String get msgTokenIncomplete => 'การตอบกลับโทเค็นจาก Microsoft ไม่สมบูรณ์';

  @override
  String get msgSessionExpired => 'เซสชันหมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get msgSessionEnded => 'เซสชันแอปสิ้นสุดลงแล้ว';

  @override
  String get msgRenewNoNetwork =>
      'ไม่มีการเชื่อมต่อเพื่อต่ออายุการลงชื่อเข้าใช้';

  @override
  String get msgRenewUnreachable =>
      'ไม่สามารถเข้าถึงบริการลงชื่อเข้าใช้ได้ โปรดลองอีกครั้ง';

  @override
  String get msgRenewTimeout => 'การต่ออายุเซสชันหมดเวลา';

  @override
  String get msgSignInResponseInvalid =>
      'การตอบกลับของการลงชื่อเข้าใช้ไม่ถูกต้อง โปรดลองอีกครั้ง';

  @override
  String get msgConfigLoadFailed =>
      'ไม่สามารถโหลดการกำหนดค่าที่บันทึกไว้ได้ โปรดป้อน ID อีกครั้ง';

  @override
  String get msgConfigSaveFailed => 'ไม่สามารถบันทึกการกำหนดค่าได้';

  @override
  String get msgConfigDeleteFailed => 'ไม่สามารถลบการกำหนดค่าที่บันทึกไว้ได้';

  @override
  String get msgUntrustedEndpoint =>
      'บล็อกที่อยู่ต่อเนื่องของ Graph ที่ไม่น่าเชื่อถือแล้ว';

  @override
  String get msgInvalidDeviceId => 'ID อุปกรณ์ไม่ถูกต้อง ไม่ได้ส่งคำขอใดๆ';

  @override
  String get msgGraphNoNetwork =>
      'ไม่มีการเชื่อมต่อเครือข่าย การเปลี่ยนแปลงยังไม่ได้รับการยืนยัน โปรดโหลดใหม่ก่อนลองอีกครั้ง';

  @override
  String get msgGraphUnreachable =>
      'ไม่สามารถเข้าถึง Graph ได้ โปรดโหลดใหม่ก่อนบันทึกอีกครั้ง';

  @override
  String get msgGraphTimeout =>
      'หมดเวลา เซิร์ฟเวอร์อาจดำเนินการเปลี่ยนแปลงไปแล้ว โปรดโหลดใหม่';

  @override
  String get msgGraphUnreadable => 'ไม่สามารถอ่านการตอบกลับของ Graph ได้';

  @override
  String get msgGraphUnexpectedFormat =>
      'รูปแบบข้อมูลจาก Microsoft Graph ไม่ตรงตามที่คาดไว้';

  @override
  String get msgDemoDeviceNotFound => 'ไม่พบอุปกรณ์สาธิต';

  @override
  String get msgConfigChanged =>
      'การกำหนดค่าถูกเปลี่ยนแปลงในระหว่างนี้ โปรดโหลดใหม่และตรวจสอบฉบับร่างของคุณอีกครั้ง';

  @override
  String get msgAssignmentChanged =>
      'การกำหนดผู้ใช้ถูกเปลี่ยนแปลงในระหว่างนี้ โปรดโหลดใหม่';

  @override
  String get msgNoUsersFound => 'ไม่พบผู้ใช้';

  @override
  String get msgImageFormat => 'โปรดใช้รูปภาพ PNG หรือ JPEG';

  @override
  String get msgImageTooLarge =>
      'รูปภาพไม่ถูกต้องหรือมีขนาดใหญ่เกินไป (สูงสุด 25 เมกะพิกเซล)';

  @override
  String get msgImageCorrupt => 'ไฟล์รูปภาพเสียหายหรือไม่รองรับ';

  @override
  String get msgImageUnreadable => 'ไม่สามารถอ่านรูปภาพได้';

  @override
  String get msgNoCodeFound =>
      'ไม่พบ QR code หรือบาร์โค้ดที่อ่านได้ โปรดเลื่อนเข้าใกล้ หลีกเลี่ยงแสงสะท้อน แล้วลองอีกครั้ง';

  @override
  String get msgCameraNotFound => 'ไม่พบกล้อง โปรดใช้การนำเข้ารูปภาพแทน';

  @override
  String msgCameraUnavailable(Object code) {
    return 'ไม่สามารถใช้กล้องได้ ($code)';
  }

  @override
  String get msgImageFileTooLarge => 'รูปภาพมีขนาดใหญ่เกินไป สูงสุด 20 MB';

  @override
  String get msgImageFileUnopenable => 'ไม่สามารถเปิดไฟล์รูปภาพได้';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'ไม่สามารถเลือกรูปภาพได้ ($code)';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'การถ่ายภาพล้มเหลว ($code)';
  }

  @override
  String get msgCaptureProcessFailed =>
      'ไม่สามารถประมวลผลภาพที่ถ่ายชั่วคราวได้';

  @override
  String get msgCaptureDeleteFailed =>
      'ไม่สามารถลบภาพที่ถ่ายชั่วคราวได้ โปรดตรวจสอบแคชของแอป';

  @override
  String get msgFieldRequired => 'จำเป็นต้องกรอกช่องนี้';

  @override
  String get msgInvalidCredentials => 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get msgMfaRequired =>
      'บัญชีนี้ต้องใช้การพิสูจน์ตัวตนหลายปัจจัย โปรดใช้ \"การลงชื่อเข้าใช้ของผู้ใช้ (เบราว์เซอร์)\" แทน';

  @override
  String get msgConditionalAccessBlocked =>
      'นโยบายการเข้าถึงแบบมีเงื่อนไขบล็อกการลงชื่อเข้าใช้ โปรดใช้ \"การลงชื่อเข้าใช้ของผู้ใช้ (เบราว์เซอร์)\" หรือติดต่อผู้ดูแลระบบของคุณ';

  @override
  String get msgConsentRequired =>
      'ไม่มีความยินยอมสำหรับสิทธิ์ของแอป โปรดขอให้ผู้ดูแลระบบให้ความยินยอมของผู้ดูแลระบบ';

  @override
  String get msgClientSecretInvalid =>
      'รหัสลับไคลเอ็นต์ไม่ถูกต้อง โปรดป้อนค่าของรหัสลับ ไม่ใช่ ID ของรหัสลับ';

  @override
  String get msgClientSecretExpired =>
      'รหัสลับไคลเอ็นต์หมดอายุแล้ว โปรดสร้างรหัสลับใหม่ในการลงทะเบียนแอป';

  @override
  String get msgAppNotFound =>
      'แอปสำหรับลงชื่อเข้าใช้ไม่พร้อมใช้งานในผู้เช่านี้ โปรดขอให้ผู้ดูแลระบบอนุญาต หรือใช้การลงชื่อเข้าใช้ผ่านเบราว์เซอร์ด้วยการลงทะเบียนแอปของคุณเอง';

  @override
  String get msgTenantNotFound =>
      'ไม่พบผู้เช่า โปรดตรวจสอบ ID ผู้เช่าหรือโดเมนของชื่อผู้ใช้';

  @override
  String get msgUsernameInvalid =>
      'โปรดป้อนชื่อผู้ใช้ในรูปแบบ name@company.com เพื่อให้ค้นหาผู้เช่าได้';

  @override
  String get msgPublicClientFlowDisabled =>
      'โปรดเปิดใช้ \"Allow public client flows\" ในการลงทะเบียนแอปเพื่อใช้ชื่อผู้ใช้และรหัสผ่าน';

  @override
  String get msgCredentialStoreFailed =>
      'ไม่สามารถบันทึกหรืออ่านข้อมูลรับรองอย่างปลอดภัยบนอุปกรณ์นี้ได้';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsTooltip => 'การตั้งค่า';

  @override
  String get authSectionTitle => 'วิธีการพิสูจน์ตัวตน';

  @override
  String get authInteractiveTitle => 'การลงชื่อเข้าใช้ของผู้ใช้ (เบราว์เซอร์)';

  @override
  String get authInteractiveBody =>
      'ลงชื่อเข้าใช้ด้วยบัญชีงาน Microsoft ของคุณในเบราว์เซอร์ของระบบ รองรับ MFA และการเข้าถึงแบบมีเงื่อนไข แนะนำให้ใช้วิธีนี้';

  @override
  String get authPasswordTitle => 'ชื่อผู้ใช้และรหัสผ่าน';

  @override
  String get authPasswordBody =>
      'ลงชื่อเข้าใช้ด้วยชื่อผู้ใช้และรหัสผ่านโดยตรงในแอป ไม่จำเป็นต้องมี ID ผู้เช่าหรือ ID แอป: ระบบจะค้นหาผู้เช่าจากชื่อผู้ใช้ของคุณ';

  @override
  String get authPasswordWarning =>
      'Microsoft ไม่แนะนำให้ใช้วิธีนี้ หากบัญชีต้องใช้ MFA แอปจะดำเนินการต่อด้วยการลงชื่อเข้าใช้ด้วยรหัสโดยอัตโนมัติ นโยบายการเข้าถึงแบบมีเงื่อนไขหรือองค์กรของคุณอาจยังบล็อกวิธีนี้ได้ และต้องอนุญาตแอป Microsoft Graph Command Line Tools โปรดใช้การลงชื่อเข้าใช้ผ่านเบราว์เซอร์เมื่อเป็นไปได้';

  @override
  String get authDeviceCodeTitle => 'การลงชื่อเข้าใช้ของผู้ใช้ด้วยรหัส (MFA)';

  @override
  String get authDeviceCodeBody =>
      'ลงชื่อเข้าใช้ด้วยบัญชีงาน Microsoft ของคุณบนอุปกรณ์ใดก็ได้ รวมถึงการพิสูจน์ตัวตนหลายปัจจัย (MFA) ไม่จำเป็นต้องมี ID ผู้เช่าหรือ ID แอป: ระบบจะค้นหาผู้เช่าจากชื่อผู้ใช้ของคุณ';

  @override
  String get authDeviceCodeShort => 'ลงชื่อเข้าใช้ด้วยรหัส (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'ป้อนชื่อผู้ใช้ของคุณ คุณจะได้รับรหัสสั้นๆ และลงชื่อเข้าใช้ในหน้าของ Microsoft รวมถึงการพิสูจน์ตัวตนหลายปัจจัย รหัสผ่านของคุณจะไม่ถูกป้อนในแอปนี้';

  @override
  String get clientSecretNoteDeviceCode =>
      'ใช้ไคลเอ็นต์สาธารณะ Microsoft Graph Command Line Tools รองรับ MFA บางองค์กรบล็อกวิธีลงชื่อเข้าใช้นี้ด้วยการเข้าถึงแบบมีเงื่อนไข';

  @override
  String get signInDeviceCode => 'ลงชื่อเข้าใช้ด้วยรหัส';

  @override
  String get deviceCodeDialogTitle => 'ลงชื่อเข้าใช้ด้วยรหัส';

  @override
  String deviceCodeInstruction(Object url) {
    return 'เปิด $url บนอุปกรณ์ใดก็ได้แล้วป้อนรหัสนี้ จากนั้นลงชื่อเข้าใช้และยืนยันการพิสูจน์ตัวตนหลายปัจจัยหากมีการร้องขอ';
  }

  @override
  String get deviceCodeMfaNote =>
      'บัญชีนี้ต้องใช้การพิสูจน์ตัวตนหลายปัจจัย จึงดำเนินการลงชื่อเข้าใช้ต่อด้วยรหัส';

  @override
  String get deviceCodeOpen => 'เปิดหน้าลงชื่อเข้าใช้';

  @override
  String get deviceCodeCopy => 'คัดลอกรหัส';

  @override
  String get deviceCodeCopied => 'คัดลอกรหัสแล้ว';

  @override
  String get deviceCodeWaiting => 'กำลังรอให้คุณลงชื่อเข้าใช้เสร็จสิ้น …';

  @override
  String get deviceCodeCodeLabel => 'รหัสลงชื่อเข้าใช้';

  @override
  String get msgDeviceCodeExpired =>
      'รหัสหมดอายุก่อนที่การลงชื่อเข้าใช้จะเสร็จสมบูรณ์ โปรดลองอีกครั้ง';

  @override
  String get msgDeviceCodeDeclined => 'การลงชื่อเข้าใช้ถูกปฏิเสธ';

  @override
  String get authEnterpriseTitle => 'แอปองค์กร (รหัสลับไคลเอ็นต์)';

  @override
  String get authEnterpriseBody =>
      'เชื่อมต่อในฐานะตัวแอปเองด้วยการลงทะเบียนแอปและรหัสลับไคลเอ็นต์ ใช้สิทธิ์แอปพลิเคชันโดยไม่มีผู้ใช้ที่ลงชื่อเข้าใช้';

  @override
  String get authEnterpriseWarning =>
      'รหัสลับไคลเอ็นต์ให้สิทธิ์เข้าถึงระดับแอป โปรดใช้การลงทะเบียนแอปเฉพาะที่มีสิทธิ์น้อยที่สุด เปลี่ยนรหัสลับเป็นประจำ และให้ความยินยอมของผู้ดูแลระบบสำหรับสิทธิ์แอปพลิเคชัน';

  @override
  String get credentialsSectionTitle => 'ข้อมูลรับรอง';

  @override
  String get saveCredentialsTitle => 'บันทึกข้อมูลรับรองบนอุปกรณ์นี้';

  @override
  String get saveCredentialsBody =>
      'จัดเก็บชื่อผู้ใช้ รหัสผ่าน หรือรหัสลับไคลเอ็นต์แบบเข้ารหัสใน keychain หรือ keystore ของระบบ เพื่อไม่ต้องพิมพ์ใหม่ ปิดไว้เป็นค่าเริ่มต้น';

  @override
  String get savedCredentialsPresent => 'ข้อมูลรับรองถูกบันทึกบนอุปกรณ์นี้แล้ว';

  @override
  String get savedCredentialsNone => 'ไม่มีข้อมูลรับรองที่บันทึกไว้';

  @override
  String get deleteCredentials => 'ลบข้อมูลรับรองที่บันทึกไว้';

  @override
  String get credentialsDeleted => 'ลบข้อมูลรับรองที่บันทึกไว้แล้ว';

  @override
  String get languageSectionTitle => 'ภาษา';

  @override
  String authMethodLabel(Object method) {
    return 'การพิสูจน์ตัวตน: $method';
  }

  @override
  String get changeAuth => 'เปลี่ยน';

  @override
  String get authInteractiveShort => 'ลงชื่อเข้าใช้ของผู้ใช้';

  @override
  String get authPasswordShort => 'ชื่อผู้ใช้และรหัสผ่าน';

  @override
  String get authEnterpriseShort => 'แอปองค์กร';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้ (UPN)';

  @override
  String get passwordLabel => 'รหัสผ่าน';

  @override
  String get clientSecretLabel => 'ค่ารหัสลับไคลเอ็นต์';

  @override
  String get showSecret => 'แสดง';

  @override
  String get hideSecret => 'ซ่อน';

  @override
  String get loginIntroPassword =>
      'ลงชื่อเข้าใช้ด้วยบัญชีงาน Microsoft ของคุณ ระบบจะค้นหาผู้เช่าจากชื่อผู้ใช้ของคุณ รหัสผ่านจะถูกส่งตรงไปยัง Microsoft และจะถูกจัดเก็บก็ต่อเมื่อคุณเปิดการบันทึกในการตั้งค่า';

  @override
  String get loginIntroEnterprise =>
      'เชื่อมต่อด้วยการลงทะเบียนแอปองค์กรของคุณ รหัสลับไคลเอ็นต์จะถูกส่งตรงไปยัง Microsoft และจะถูกจัดเก็บก็ต่อเมื่อคุณเปิดการบันทึกในการตั้งค่า';

  @override
  String get clientSecretNotePassword =>
      'ใช้ไคลเอ็นต์สาธารณะ Microsoft Graph Command Line Tools จาก Microsoft ไม่ต้องลงทะเบียนแอป ไม่รองรับ MFA แอปจะได้รับเฉพาะสิทธิ์แบบมอบอำนาจเท่านั้น';

  @override
  String get clientSecretNoteEnterprise =>
      'ต้องใช้การลงทะเบียนแอปที่มีสิทธิ์แอปพลิเคชันและความยินยอมของผู้ดูแลระบบ แอปจะทำงานโดยไม่มีผู้ใช้ที่ลงชื่อเข้าใช้';

  @override
  String get signInEnterprise => 'เชื่อมต่อด้วยแอปองค์กร';

  @override
  String enterpriseUser(Object clientId) {
    return 'แอปองค์กร $clientId';
  }

  @override
  String get rememberNote =>
      'ข้อมูลรับรองจะถูกบันทึกอย่างปลอดภัยหลังจากลงชื่อเข้าใช้สำเร็จ (ดูการตั้งค่า)';

  @override
  String get msgBiometricUnsupported =>
      'อุปกรณ์นี้ไม่มีลายนิ้วมือ ใบหน้า หรือการล็อกหน้าจอที่แอปสามารถใช้ได้';

  @override
  String get msgBiometricNotEnrolled =>
      'ยังไม่ได้ตั้งค่าลายนิ้วมือ ใบหน้า หรือการล็อกหน้าจอบนอุปกรณ์นี้ โปรดตั้งค่าในการตั้งค่าอุปกรณ์ก่อน';

  @override
  String get msgBiometricFailed => 'ไม่สามารถยืนยันตัวตนได้ โปรดลองอีกครั้ง';

  @override
  String get msgBiometricLockedOut =>
      'ล้มเหลวหลายครั้งเกินไป โปรดรอสักครู่หรือปลดล็อกอุปกรณ์ด้วย PIN แล้วลองอีกครั้ง';

  @override
  String get appProtectionSectionTitle => 'การป้องกันแอป';

  @override
  String get appLockTitle => 'ปลดล็อกด้วยชีวมาตร';

  @override
  String get appLockBody =>
      'ต้องใช้ลายนิ้วมือ ใบหน้า หรือ PIN ของอุปกรณ์เพื่อเปิดแอป ข้อมูลรับรองที่บันทึกไว้จะถูกล็อกจนกว่าคุณจะปลดล็อกแอป';

  @override
  String get appLockEnableReason => 'ยืนยันตัวตนของคุณเพื่อเปิดการล็อกแอป';

  @override
  String get appLockDisableReason => 'ยืนยันตัวตนของคุณเพื่อปิดการล็อกแอป';

  @override
  String get appLockEnabledNote => 'การล็อกแอปเปิดอยู่';

  @override
  String get appLockDisabledNote => 'การล็อกแอปปิดอยู่';

  @override
  String get appLockTimeoutTitle => 'ล็อกแอป';

  @override
  String get lockTimeoutImmediately => 'ทันทีเมื่อออกจากแอป';

  @override
  String get lockTimeoutOneMinute => 'หลังจาก 1 นาที';

  @override
  String get lockTimeoutFiveMinutes => 'หลังจาก 5 นาที';

  @override
  String get lockTimeoutFifteenMinutes => 'หลังจาก 15 นาที';

  @override
  String get saveCredentialsLockHint =>
      'เคล็ดลับ: เปิดการล็อกแอปภายใต้ \"การป้องกันแอป\" เพื่อให้ใช้ข้อมูลรับรองที่บันทึกไว้ได้หลังจากปลดล็อกแอปเท่านั้น';

  @override
  String get lockTitle => 'แอปถูกล็อกอยู่';

  @override
  String get lockBody =>
      'ยืนยันตัวตนของคุณเพื่อเปิดแอปและข้อมูลรับรองที่บันทึกไว้';

  @override
  String get lockUnlockButton => 'ปลดล็อก';

  @override
  String get lockUnlockReason => 'ปลดล็อก Autopilot Companion App';

  @override
  String get lockResetLink => 'ปลดล็อกไม่ได้? รีเซ็ตแอป';

  @override
  String get lockResetTitle => 'รีเซ็ตแอปหรือไม่?';

  @override
  String get lockResetBody =>
      'การดำเนินการนี้จะลบข้อมูลรับรองที่บันทึกไว้ รวมถึง ID ผู้เช่าและ ID แอปที่บันทึกไว้ และปิดการล็อกแอป ภาษาและวิธีลงชื่อเข้าใช้จะยังคงอยู่';

  @override
  String get lockResetConfirm => 'ลบข้อมูลและรีเซ็ต';

  @override
  String get loginAppTitle => 'แอป Companion สำหรับ Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'ค้นหาอุปกรณ์ Windows Autopilot ด้วย QR code หรือบาร์โค้ด และเตรียมอุปกรณ์สำหรับ pre-provisioning (white glove): ชื่ออุปกรณ์ แท็กกลุ่ม และผู้ใช้ที่ได้รับการกำหนด';

  @override
  String get loginRefsTitle => 'อ้างอิงจาก';

  @override
  String get loginRefsIntro =>
      'ผู้สืบทอดแอปตัวอย่าง Xamarin จาก Microsoft โดยเพิ่มแนวคิดจากเวอร์ชัน Power Apps';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (แอปตัวอย่างของ Microsoft เก็บถาวรแล้ว)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'แอปอิสระโดย Carecon ไม่มีส่วนเกี่ยวข้อง การรับรอง หรือการสนับสนุนจาก Microsoft Microsoft, Intune, Windows และ Entra เป็นเครื่องหมายการค้าของกลุ่มบริษัท Microsoft';

  @override
  String get openInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get navApps => 'แอป';

  @override
  String get appsTitle => 'ค้นหาแอป Intune';

  @override
  String get appsIntro =>
      'ป้อน ID แอปจากบันทึกของ Intune Management Extension หรือบางส่วนของชื่อแอป เพื่อดูว่าแอปใดอยู่เบื้องหลัง ID นั้น เช่น เมื่อ Enrollment Status Page (ESP) ล้มเหลว';

  @override
  String get appsSearchHint => 'ID แอปหรือชื่อแอป';

  @override
  String get appsSearchAction => 'ค้นหาแอป';

  @override
  String get appsPaste => 'วางจากคลิปบอร์ด';

  @override
  String appsResultCount(Object count) {
    return 'ผลลัพธ์: $count';
  }

  @override
  String get appsEmptyTitle => 'ไม่พบแอป';

  @override
  String get appsEmptyBody =>
      'โปรดตรวจสอบ ID หรือชื่อ บัญชีต้องมีสิทธิ์อ่านแอป Intune';

  @override
  String get appsIdLabel => 'ID แอป';

  @override
  String get appsCopyId => 'คัดลอก ID แอป';

  @override
  String get appsIdCopied => 'คัดลอก ID แอปแล้ว';

  @override
  String get appsAssigned => 'กำหนดแล้ว';

  @override
  String get appsNotAssigned => 'ไม่ได้กำหนด';

  @override
  String appsPublisher(Object publisher) {
    return 'ผู้เผยแพร่: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'สร้างเมื่อ: $date';
  }

  @override
  String appsModified(Object date) {
    return 'แก้ไขเมื่อ: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'ป้อน ID แอป (GUID) หรืออย่างน้อยสองอักขระของชื่อแอป';

  @override
  String get msgIntuneAppNotFound => 'ไม่พบแอป Intune ที่มี ID นี้';

  @override
  String get msgInvalidAppId => 'ID แอปไม่ถูกต้อง ไม่ได้ส่งคำขอใดๆ';

  @override
  String get groupTagsLoading => 'กำลังโหลดแท็กกลุ่มจาก Intune …';

  @override
  String get groupTagsReload => 'โหลดแท็กกลุ่มใหม่';

  @override
  String get groupTagHelper =>
      'เลือกได้เฉพาะแท็กกลุ่มที่ใช้อยู่แล้วใน Intune แท็กใหม่ต้องได้รับการยืนยันจากคุณ';

  @override
  String get groupTagAddNew => 'เพิ่มแท็กกลุ่มใหม่ …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (ใหม่)';
  }

  @override
  String get groupTagNewTitle => 'แท็กกลุ่มใหม่';

  @override
  String get groupTagNewLabel => 'ชื่อของแท็กกลุ่มใหม่';

  @override
  String get groupTagNewContinue => 'ดำเนินการต่อ';

  @override
  String get groupTagConfirmTitle => 'สร้างแท็กกลุ่มใหม่หรือไม่?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” ยังไม่ถูกใช้โดยอุปกรณ์ Autopilot ใดๆ ในผู้เช่านี้ ระบบจะสร้างแท็กเมื่อคุณบันทึกการเปลี่ยนแปลง โปรดตรวจสอบการสะกด เนื่องจากกลุ่มแบบไดนามิกและการกำหนด Autopilot ขึ้นอยู่กับแท็ก';
  }

  @override
  String get groupTagConfirmAction => 'สร้างแท็ก';

  @override
  String get navEnroll => 'ลงทะเบียน';

  @override
  String get enrollTitle => 'ลงทะเบียนอุปกรณ์ใหม่';

  @override
  String get enrollIntro =>
      'ลงทะเบียนอุปกรณ์ใหม่เอี่ยมใน Windows Autopilot ด้วยแฮชฮาร์ดแวร์ เหมือน Get-WindowsAutopilotInfo -Online แล้วรอจนทุกอย่างพร้อม';

  @override
  String get enrollGuideTitle => 'ทีละขั้นตอน';

  @override
  String get enrollStep1Title => 'เปิดหน้าต่างคำสั่งบนอุปกรณ์ใหม่';

  @override
  String get enrollStep1Body =>
      'ระหว่างการตั้งค่า Windows (OOBE) ให้กด Shift+F10 จากนั้นพิมพ์ powershell แล้วกด Enter บนอุปกรณ์ที่ทำงานอยู่แล้ว ให้เปิด Windows PowerShell ในฐานะผู้ดูแลระบบ';

  @override
  String get enrollStep2Title => 'ติดตั้งสคริปต์';

  @override
  String get enrollStep2Body =>
      'เรียกใช้คำสั่งนี้ ระบบจะติดตั้ง Get-WindowsAutopilotInfo เวอร์ชันชุมชน ซึ่งแสดงแฮชฮาร์ดแวร์เป็น QR code ได้';

  @override
  String get enrollStep3Title => 'สร้างแฮชฮาร์ดแวร์';

  @override
  String get enrollStep3Body =>
      'เรียกใช้สคริปต์ด้วย -QRCode สคริปต์จะอ่านแฮชฮาร์ดแวร์และแสดงเป็น QR code ต่อเนื่องบนหน้าจอของอุปกรณ์ใหม่ แท็กกลุ่ม ผู้ใช้หลัก ชื่ออุปกรณ์ และกลุ่มเป็นพารามิเตอร์ที่ไม่บังคับ และคุณเลือกในแอปได้เช่นกัน';

  @override
  String get enrollStep4Title => 'สแกนแฮชฮาร์ดแวร์';

  @override
  String get enrollStep4Body =>
      'แตะ “สแกนแฮชฮาร์ดแวร์” แล้วหันกล้องไปที่ QR code ลำดับไม่สำคัญ คุณยังนำเข้าไฟล์ CSV ของ Get-WindowsAutopilotInfo หรือวางข้อความของไฟล์ได้ด้วย';

  @override
  String get enrollStep5Title => 'กำหนดแท็กกลุ่ม ผู้ใช้หลัก และกลุ่ม';

  @override
  String get enrollStep5Body =>
      'ตรวจสอบสิ่งที่ได้จาก QR code แล้วเลือกแท็กกลุ่ม ผู้ใช้หลัก และกลุ่มของอุปกรณ์ใหม่ จากนั้นเพิ่มอุปกรณ์ลงในคิว ทำขั้นตอนที่ 3 ถึง 5 ซ้ำสำหรับอุปกรณ์เพิ่มเติมแต่ละเครื่อง';

  @override
  String get enrollStep6Title => 'เริ่มคิวและรอจนเสร็จสิ้น';

  @override
  String get enrollStep6Body =>
      'เริ่มคิว แอปจะนำเข้าอุปกรณ์ทั้งหมดพร้อมกัน รอจนอุปกรณ์ได้รับการลงทะเบียน และใช้ตัวเลือกของคุณ คิวจะแสดงสถานะของอุปกรณ์แต่ละเครื่อง คุณสามารถข้ามการรอหรือออกจากหน้านี้ได้ การลงทะเบียนจะดำเนินต่อไปตราบใดที่แอปยังเปิดอยู่ โดยปกติใช้เวลาไม่กี่นาที';

  @override
  String get enrollStep7Title => 'รีสตาร์ตและดำเนินการต่อด้วย Autopilot';

  @override
  String get enrollStep7Body =>
      'เมื่อคิวแจ้งว่าอุปกรณ์พร้อมแล้ว ให้รีสตาร์ตอุปกรณ์เครื่องนั้นและดำเนินการปรับใช้ Autopilot ต่อ';

  @override
  String get enrollCopy => 'คัดลอก';

  @override
  String get enrollCopied => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get enrollScanButton => 'สแกนแฮชฮาร์ดแวร์';

  @override
  String get enrollDemoSample => 'ใช้แฮชฮาร์ดแวร์ตัวอย่าง (เดโม)';

  @override
  String get hashScanTitle => 'สแกนแฮชฮาร์ดแวร์';

  @override
  String get hashScanNotice =>
      'หันกล้องไปที่ QR code บนอุปกรณ์ใหม่ แต่ละรหัสคือส่วนหนึ่งของแฮชฮาร์ดแวร์ ลำดับไม่สำคัญ และรหัสที่ซ้ำจะถูกละเว้น';

  @override
  String hashProgress(Object received, Object total) {
    return 'ส่วนที่ $received จาก $total';
  }

  @override
  String get hashWaitingFirst => 'กำลังรอรหัสแรก …';

  @override
  String get hashImportCsv => 'นำเข้าไฟล์ CSV';

  @override
  String get hashCsvTypeLabel => 'ไฟล์ CSV หรือข้อความ';

  @override
  String get hashManualHint =>
      'หรือวางข้อความ CSV ของ Get-WindowsAutopilotInfo หรือข้อความของรหัส';

  @override
  String get hashManualLabel => 'ข้อมูลแฮชฮาร์ดแวร์';

  @override
  String get enrollNewDeviceTitle => 'อุปกรณ์ใหม่';

  @override
  String get enrollSerialLabel => 'หมายเลขซีเรียล';

  @override
  String enrollHashLength(Object length) {
    return 'แฮชฮาร์ดแวร์: $length อักขระ';
  }

  @override
  String get enrollSettingsIntro =>
      'เลือกสิ่งที่อุปกรณ์จะได้รับ ทั้งหมดนี้ไม่บังคับ ค่าจาก QR code ถูกกรอกไว้แล้ว';

  @override
  String enrollPlannedName(Object name) {
    return 'ชื่ออุปกรณ์ที่วางแผนไว้: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'แท็กกลุ่ม “$tag” จาก QR code ยังไม่ได้ใช้ในผู้เช่านี้';
  }

  @override
  String get enrollTagFromCodeAction => 'ตรวจสอบแท็กกลุ่มใหม่';

  @override
  String enrollPrefillMissing(Object items) {
    return 'ไม่พบในผู้เช่านี้ โปรดเลือกใหม่: $items';
  }

  @override
  String get enrollUserTitle => 'ผู้ใช้หลัก';

  @override
  String get enrollUserNone => 'ไม่มีผู้ใช้หลัก';

  @override
  String get enrollGroupsTitle => 'กลุ่ม';

  @override
  String get enrollGroupsHelp =>
      'อุปกรณ์จะถูกเพิ่มในกลุ่มความปลอดภัยเหล่านี้เมื่อลงทะเบียนแล้ว กลุ่มที่มีสมาชิกแบบไดนามิกจะไม่แสดงให้เลือก';

  @override
  String get enrollNoGroups => 'ไม่ได้เลือกกลุ่ม';

  @override
  String get enrollAddGroup => 'เพิ่มกลุ่ม';

  @override
  String get enrollRemoveGroup => 'ลบกลุ่ม';

  @override
  String get groupPickerTitle => 'ค้นหากลุ่มในผู้เช่า';

  @override
  String get groupPickerLabel => 'ชื่อกลุ่ม (ตัวอักษรต้น)';

  @override
  String get groupPickerLimit =>
      'แสดงสูงสุด 25 รายการ หากจำเป็นให้ค้นหาให้แคบลง';

  @override
  String get enrollStart => 'เพิ่มลงในคิว';

  @override
  String get enrollConfirmTitle => 'เริ่มการลงทะเบียนหรือไม่?';

  @override
  String get enrollConfirmAction => 'เริ่ม';

  @override
  String get enrollStepCheck => 'ตรวจสอบว่าอุปกรณ์ยังไม่ได้ลงทะเบียน';

  @override
  String get enrollStepImport => 'นำเข้าแฮชฮาร์ดแวร์';

  @override
  String get enrollStepRegister => 'รอการลงทะเบียน Autopilot';

  @override
  String get enrollStepGroupTag => 'ตั้งค่าแท็กกลุ่มและชื่ออุปกรณ์ที่วางแผนไว้';

  @override
  String get enrollStepUser => 'กำหนดผู้ใช้หลัก';

  @override
  String get enrollStepGroups => 'เพิ่มอุปกรณ์ในกลุ่ม';

  @override
  String get enrollStepProfile => 'รอโปรไฟล์การปรับใช้';

  @override
  String get enrollStatusWaiting => 'รอ';

  @override
  String get enrollStatusRunning => 'กำลังทำงาน';

  @override
  String get enrollStatusDone => 'เสร็จแล้ว';

  @override
  String get enrollStatusFailed => 'ล้มเหลว';

  @override
  String get enrollStatusSkipped => 'ข้าม';

  @override
  String get enrollSkipWait => 'ไม่ต้องรออีก';

  @override
  String get enrollIncompleteTitle => 'การลงทะเบียนเสร็จสิ้นแต่มีปัญหา';

  @override
  String get enrollIncompleteBody =>
      'เปิดอุปกรณ์ที่ต้องตรวจสอบ แล้วตรวจสอบขั้นตอนที่ทำเครื่องหมายว่าล้มเหลว อุปกรณ์อาจลงทะเบียนแล้วก็ได้ คุณสามารถทำส่วนที่เหลือให้เสร็จในหน้าอุปกรณ์';

  @override
  String get enrollOpenDevice => 'เปิดหน้าอุปกรณ์';

  @override
  String get enrollWaitAgain => 'รอโปรไฟล์อีกครั้ง';

  @override
  String get msgHashFormatInvalid =>
      'นี่ไม่ใช่ข้อมูลแฮชฮาร์ดแวร์จาก Get-WindowsAutopilotInfo';

  @override
  String get msgHashSerialInvalid =>
      'หมายเลขซีเรียลในข้อมูลแฮชฮาร์ดแวร์ขาดหายหรือไม่ถูกต้อง';

  @override
  String get msgHashDataInvalid =>
      'แฮชฮาร์ดแวร์ไม่สมบูรณ์หรือไม่ใช่ข้อมูล Base64 ที่ถูกต้อง';

  @override
  String get msgHashPartInvalid =>
      'QR code นี้ไม่ใช่ส่วนที่ถูกต้องของแฮชฮาร์ดแวร์';

  @override
  String get msgHashPartsMismatch =>
      'ส่วนที่สแกนไม่เข้ากัน โปรดสแกนชุดรหัสใหม่ตั้งแต่ต้น';

  @override
  String get msgNoGroupsFound => 'ไม่พบกลุ่ม';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'อุปกรณ์ที่มีหมายเลขซีเรียล $serial ลงทะเบียนใน Autopilot แล้ว';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft ปฏิเสธแฮชฮาร์ดแวร์: $error (รหัส $code)';
  }

  @override
  String get msgEnrollTimeout =>
      'ใช้เวลานานเกินไป การนำเข้าอาจยังเสร็จสิ้นในเบื้องหลัง โปรดตรวจสอบรายการอุปกรณ์ภายหลัง';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'ไม่สามารถเพิ่มอุปกรณ์ในกลุ่ม “$group” ได้ กลุ่มแบบไดนามิกเพิ่มสมาชิกโดยตรงไม่ได้';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'ยังไม่มีออบเจ็กต์อุปกรณ์ Entra จึงไม่สามารถกำหนดกลุ่มได้   โปรดเพิ่มกลุ่มภายหลัง';

  @override
  String get groupAccessTitle => 'เพิ่มอุปกรณ์ใหม่ลงในกลุ่ม';

  @override
  String get groupAccessBody =>
      'การลงชื่อเข้าใช้ด้วยเบราว์เซอร์จะขอสิทธิ์ Group.Read.All และ GroupMember.ReadWrite.All ด้วย สิทธิ์เหล่านี้ต้องได้รับความยินยอมจากผู้ดูแลระบบ หากไม่มี การลงชื่อเข้าใช้จะถูกบล็อก วิธีลงชื่อเข้าใช้อื่นใช้สิทธิ์ของการลงทะเบียนแอป';

  @override
  String get navRecent => 'ล่าสุด';

  @override
  String get enrollQueueTitle => 'คิวการลงทะเบียน';

  @override
  String get enrollQueueIntro =>
      'สแกนอุปกรณ์หลายเครื่องแล้วเพิ่มลงในคิว จากนั้นเริ่มทั้งหมดพร้อมกัน อุปกรณ์จะลงทะเบียนแบบขนาน และคุณจะเห็นสถานะของอุปกรณ์แต่ละเครื่องที่นี่';

  @override
  String get enrollQueueEmpty => 'คิวว่างเปล่า สแกนอุปกรณ์แล้วเพิ่มลงในคิว';

  @override
  String enrollQueueAdded(Object serial) {
    return 'เพิ่ม $serial ลงในคิวแล้ว';
  }

  @override
  String get enrollQueueOpen => 'เปิดคิว';

  @override
  String get enrollQueueStartAll => 'เริ่มทั้งหมด';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'อุปกรณ์ที่จะเริ่ม: $count\n\nแฮชฮาร์ดแวร์จะถูกนำเข้าสู่ Windows Autopilot ของผู้เช่ารายนี้ และอุปกรณ์จะลงทะเบียนแบบขนาน (สูงสุด $parallel เครื่องพร้อมกัน) แอปต้องเปิดค้างไว้จนกว่าการลงทะเบียนจะเสร็จสิ้น';
  }

  @override
  String get enrollWaitProfileTitle => 'รอโปรไฟล์การปรับใช้';

  @override
  String get enrollWaitProfileHelp =>
      'เมื่อปิดไว้ อุปกรณ์จะเสร็จสิ้นทันทีที่ลงทะเบียนและใช้ตัวเลือกของคุณแล้ว โดยไม่รอโปรไฟล์การปรับใช้ มีผลกับการลงทะเบียนที่เริ่มหลังจากนี้';

  @override
  String get enrollSkipWaitAll => 'ไม่ต้องรออีกต่อไป (ทุกอุปกรณ์)';

  @override
  String get enrollQueueRemove => 'นำออกจากคิว';

  @override
  String get enrollQueueRemoveTitle => 'นำอุปกรณ์นี้ออกจากคิวหรือไม่?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial จะถูกนำออกจากคิว การลงทะเบียนที่กำลังทำงานอยู่จะหยุดลง อุปกรณ์ที่นำเข้าไปแล้วจะยังคงลงทะเบียนอยู่ใน Autopilot';
  }

  @override
  String get enrollQueueRemoveAction => 'นำออก';

  @override
  String get enrollQueueClear => 'นำออกทั้งหมด';

  @override
  String get enrollQueueClearTitle => 'นำอุปกรณ์ทั้งหมดออกจากคิวหรือไม่?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'อุปกรณ์ในคิว: $count การลงทะเบียนที่กำลังทำงานอยู่จะหยุดลง อุปกรณ์ที่นำเข้าไปแล้วจะยังคงลงทะเบียนอยู่ใน Autopilot';
  }

  @override
  String get enrollQueueReadyTitle => 'อุปกรณ์ทั้งหมดพร้อมแล้ว';

  @override
  String get enrollQueueReadyBody =>
      'รีสตาร์ตอุปกรณ์ใหม่ตอนนี้ (ใน PowerShell: Restart-Computer, ในหน้าต่างคำสั่ง: shutdown /r /t 0) แล้วดำเนินการปรับใช้ Autopilot ต่อ';

  @override
  String get enrollBackgroundNote =>
      'คุณสามารถออกจากหน้านี้ได้ การลงทะเบียนจะดำเนินต่อไปตราบใดที่แอปยังเปิดอยู่';

  @override
  String get enrollStateQueued => 'อยู่ในคิว';

  @override
  String get enrollStateRunning => 'กำลังดำเนินการ';

  @override
  String get enrollStateReady => 'พร้อม';

  @override
  String get enrollStateRegistered => 'ลงทะเบียนแล้ว';

  @override
  String get enrollStateAttention => 'ต้องตรวจสอบ';

  @override
  String get enrollStateFailed => 'ล้มเหลว';

  @override
  String get enrollStateStopped => 'หยุดแล้ว';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'ขั้นตอนที่ $step จาก $total: $name';
  }

  @override
  String get enrollHintReady =>
      'รีสตาร์ตอุปกรณ์ (PowerShell: Restart-Computer) แล้วดำเนินการต่อด้วย Autopilot';

  @override
  String get enrollHintRegistered =>
      'ลงทะเบียนและกำหนดค่าแล้ว ไม่ได้รอโปรไฟล์การปรับใช้';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'อุปกรณ์ $serial อยู่ในคิวแล้ว';
  }

  @override
  String get msgRecentHoursInvalid =>
      'ป้อนจำนวนชั่วโมงเป็นจำนวนเต็มตั้งแต่ 1 ถึง 720';

  @override
  String get recentTitle => 'อุปกรณ์ที่ลงทะเบียนล่าสุด';

  @override
  String get recentIntro =>
      'อุปกรณ์ที่ลงทะเบียนใน Intune ในช่วงเวลาที่เลือก เรียงจากใหม่สุด';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes นาที';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours ชม.';
  }

  @override
  String get recentCustom => 'กำหนดเอง';

  @override
  String get recentCustomLabel => 'ชั่วโมง (1–720)';

  @override
  String get recentCustomApply => 'แสดง';

  @override
  String get recentRefresh => 'รีเฟรช';

  @override
  String recentSummary(Object period, Object count) {
    return 'ลงทะเบียนใน $period ที่ผ่านมา: $count';
  }

  @override
  String get recentEmpty => 'ไม่มีอุปกรณ์ที่ลงทะเบียนในช่วงเวลานี้';

  @override
  String recentTruncated(Object count) {
    return 'อ่านอุปกรณ์เพียง $count เครื่อง เลือกช่วงเวลาที่สั้นลงเพื่อดูอุปกรณ์ทั้งหมด';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes นาทีที่แล้ว';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours ชม.ที่แล้ว';
  }

  @override
  String get recentComplianceOk => 'สอดคล้องตามข้อกำหนด';

  @override
  String get recentComplianceNot => 'ไม่สอดคล้องตามข้อกำหนด';

  @override
  String get recentComplianceUnknown => 'ไม่ทราบสถานะการปฏิบัติตามข้อกำหนด';

  @override
  String get recentDetailsTitle => 'รายละเอียดอุปกรณ์';

  @override
  String get recentHardwareLabel => 'ฮาร์ดแวร์';

  @override
  String get recentSystemLabel => 'ระบบปฏิบัติการ';

  @override
  String get recentEnrolledLabel => 'ลงทะเบียนแล้ว';

  @override
  String get recentNoAutopilot =>
      'อุปกรณ์นี้ยังไม่ได้ลงทะเบียนใน Windows Autopilot จึงไม่มีแท็กกลุ่มและผู้ใช้ที่ได้รับการกำหนดจาก Autopilot';

  @override
  String get recentGroupsFailed =>
      'ไม่สามารถอ่านกลุ่มได้ อาจขาดสิทธิ์ Group.Read.All (ดูที่ การตั้งค่า → เพิ่มอุปกรณ์ใหม่ลงในกลุ่ม)';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'รหัสจะเปลี่ยนเอง โดยค่าเริ่มต้นทุกวินาที หนึ่งรอบของรหัส $total รหัสใช้เวลาประมาณ $seconds วินาทีที่ความเร็วนั้น โปรดเล็งกล้องไปที่หน้าจอจนกว่าจะรวบรวมครบทุกส่วน';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'ยังขาดอยู่: $parts';
  }

  @override
  String get hashStartOver => 'เริ่มใหม่';

  @override
  String get hashAutoScan =>
      'กำลังสแกนอัตโนมัติ: ถือกล้องให้นิ่งหน้าหน้าจอ ระบบจะตรวจสอบภาพประมาณทุกวินาที';

  @override
  String get ownAppRegistration => 'การลงทะเบียนแอปของคุณเอง (ไม่บังคับ)';

  @override
  String get ownAppRegistrationHint =>
      'จำเป็นเฉพาะเมื่อองค์กรของคุณบล็อกไคลเอ็นต์ของ Microsoft เว้นว่างไว้เพื่อใช้ไคลเอ็นต์ในตัว';
}
