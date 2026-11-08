import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ku.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('ku'),
    Locale('tr'),
  ];

  /// The name of the application.
  ///
  /// In en, this message translates to:
  /// **'Torcav'**
  String get appName;

  /// Device or OS label for deviceTypeRouterGateway
  ///
  /// In en, this message translates to:
  /// **'Router/gateway'**
  String get deviceTypeRouterGateway;

  /// Device or OS label for deviceTypeAccessPoint
  ///
  /// In en, this message translates to:
  /// **'Access point'**
  String get deviceTypeAccessPoint;

  /// Device or OS label for deviceTypeDesktop
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get deviceTypeDesktop;

  /// Device or OS label for deviceTypeLaptop
  ///
  /// In en, this message translates to:
  /// **'Laptop'**
  String get deviceTypeLaptop;

  /// Device or OS label for deviceTypeMobileDevice
  ///
  /// In en, this message translates to:
  /// **'Mobile device'**
  String get deviceTypeMobileDevice;

  /// Device or OS label for deviceTypeTablet
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get deviceTypeTablet;

  /// Device or OS label for deviceTypeSmartTV
  ///
  /// In en, this message translates to:
  /// **'Smart TV'**
  String get deviceTypeSmartTV;

  /// Device or OS label for deviceTypeNASStorage
  ///
  /// In en, this message translates to:
  /// **'NAS/storage'**
  String get deviceTypeNASStorage;

  /// Device or OS label for deviceTypeGameConsole
  ///
  /// In en, this message translates to:
  /// **'Game console'**
  String get deviceTypeGameConsole;

  /// Device or OS label for deviceTypeIPCamera
  ///
  /// In en, this message translates to:
  /// **'IP Camera'**
  String get deviceTypeIPCamera;

  /// Device or OS label for deviceTypeSmartSpeaker
  ///
  /// In en, this message translates to:
  /// **'Smart speaker'**
  String get deviceTypeSmartSpeaker;

  /// Device or OS label for deviceTypeServer
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get deviceTypeServer;

  /// Device or OS label for deviceTypeUnknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get deviceTypeUnknown;

  /// Default action name for Linux notifications.
  ///
  /// In en, this message translates to:
  /// **'Open notification'**
  String get notificationOpenAction;

  /// Passive scan label.
  ///
  /// In en, this message translates to:
  /// **'Quick scan'**
  String get quickScan;

  /// Active scan label.
  ///
  /// In en, this message translates to:
  /// **'Deep scan'**
  String get deepScan;

  /// Title for scan mode info.
  ///
  /// In en, this message translates to:
  /// **'Scan modes'**
  String get scanModesTitle;

  /// Description of scan modes.
  ///
  /// In en, this message translates to:
  /// **'Quick scan listens for broadcasts. Deep scan actively probes for networks.'**
  String get scanModesInfo;

  /// Status when idle.
  ///
  /// In en, this message translates to:
  /// **'Ready to Scan'**
  String get readyToScan;

  /// Empty state for wifi scan.
  ///
  /// In en, this message translates to:
  /// **'No signals detected'**
  String get noSignalsDetected;

  /// Comparison button label.
  ///
  /// In en, this message translates to:
  /// **'Compare with previous scan'**
  String get compareWithPreviousScan;

  /// Label for networksCount
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no networks} =1{1 network} other{{count} networks}}'**
  String networksCount(int count);

  /// Count of filtered results.
  ///
  /// In en, this message translates to:
  /// **'{count} OF {total} NETWORKS'**
  String filteredNetworksCount(int count, int total);

  /// Dashboard tooltip.
  ///
  /// In en, this message translates to:
  /// **'View security alerts'**
  String get securityAlertsTooltip;

  /// Dashboard live indicator.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get livePulse;

  /// Live indicator label
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveLabel;

  /// Dashboard logs label.
  ///
  /// In en, this message translates to:
  /// **'Network logs'**
  String get networkLogs;

  /// Status connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectedStatusCaps;

  /// Status disconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get disconnectedStatusCaps;

  /// IP label.
  ///
  /// In en, this message translates to:
  /// **'IP'**
  String get ipLabel;

  /// Gateway label.
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get gatewayLabel;

  /// Snapshot section title.
  ///
  /// In en, this message translates to:
  /// **'Latest network snapshot'**
  String get latestSnapshotTitle;

  /// Label for noSnapshotAvailable
  ///
  /// In en, this message translates to:
  /// **'No scan snapshot is available yet. Run a Wi-Fi scan first.'**
  String get noSnapshotAvailable;

  /// Comparison page title.
  ///
  /// In en, this message translates to:
  /// **'Scan comparison'**
  String get scanComparisonTitle;

  /// Requirement for comparison.
  ///
  /// In en, this message translates to:
  /// **'Comparison requires at least 2 scans.\n\nRun another scan to see changes.'**
  String get comparisonNeedsTwoScans;

  /// Empty comparison result.
  ///
  /// In en, this message translates to:
  /// **'No changes detected between the last two scans.'**
  String get noChangesDetected;

  /// New networks header.
  ///
  /// In en, this message translates to:
  /// **'NEW ({count})'**
  String newNetworksCountLabel(int count);

  /// Removed networks header.
  ///
  /// In en, this message translates to:
  /// **'GONE ({count})'**
  String goneNetworksCountLabel(int count);

  /// Modified networks header.
  ///
  /// In en, this message translates to:
  /// **'CHANGED ({count})'**
  String changedNetworksCountLabel(int count);

  /// Hidden Label
  ///
  /// In en, this message translates to:
  /// **'[Hidden]'**
  String get hiddenLabel;

  /// Wifi channel.
  ///
  /// In en, this message translates to:
  /// **'CH {channel}'**
  String channelLabel(int channel);

  /// Security Label
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityLabel;

  /// Initiating Spectrum Scan
  ///
  /// In en, this message translates to:
  /// **'Initiating spectrum scan...'**
  String get initiatingSpectrumScan;

  /// Text shown during wifi scan instead of broadcasting probes.
  ///
  /// In en, this message translates to:
  /// **'Analyzing local signal environment...'**
  String get broadcastingProbeRequests;

  /// No Radios In Range
  ///
  /// In en, this message translates to:
  /// **'No radios in range'**
  String get noRadiosInRange;

  /// No Networks Match Filter
  ///
  /// In en, this message translates to:
  /// **'No networks match your filter'**
  String get noNetworksMatchFilter;

  /// Search Ssid Bssid Vendor
  ///
  /// In en, this message translates to:
  /// **'Search SSID, BSSID or Vendor...'**
  String get searchSsidBssidVendor;

  /// Sort Prefix
  ///
  /// In en, this message translates to:
  /// **'Sort: {option}'**
  String sortPrefix(String option);

  /// Band All
  ///
  /// In en, this message translates to:
  /// **'All bands'**
  String get bandAll;

  /// Sort Signal
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get sortSignal;

  /// Sort Name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// Sort Channel
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get sortChannel;

  /// Sort Security
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get sortSecurity;

  /// Sort By Title
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortByTitle;

  /// Recommendation Tip
  ///
  /// In en, this message translates to:
  /// **'Optimum channels on {band}: {channels}'**
  String recommendationTip(String channels, String band);

  /// Channel Interference Title
  ///
  /// In en, this message translates to:
  /// **'Channel interference'**
  String get channelInterferenceTitle;

  /// Networks Label
  ///
  /// In en, this message translates to:
  /// **'Networks'**
  String get networksLabel;

  /// Open Count
  ///
  /// In en, this message translates to:
  /// **'{count} OPEN'**
  String openCount(int count);

  /// Avg Signal Label
  ///
  /// In en, this message translates to:
  /// **'Avg signal'**
  String get avgSignalLabel;

  /// Not Available
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// Dbm Caps
  ///
  /// In en, this message translates to:
  /// **'dBm'**
  String get dbmCaps;

  /// Interface Label
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interfaceLabel;

  /// Metadata for bandwidthLabel
  ///
  /// In en, this message translates to:
  /// **'{width} MHz'**
  String bandwidthLabel(int width);

  /// Label for wifiStandardLegacy
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi (legacy)'**
  String get wifiStandardLegacy;

  /// Label for wifiStandard4
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 4 (802.11n)'**
  String get wifiStandard4;

  /// Label for wifiStandard5
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 5 (802.11ac)'**
  String get wifiStandard5;

  /// Label for wifiStandard6
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 6 (802.11ax)'**
  String get wifiStandard6;

  /// Label for wifiStandard7
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 7 (802.11be)'**
  String get wifiStandard7;

  /// Metadata for throughputLabel
  ///
  /// In en, this message translates to:
  /// **'{mbps} Mbps'**
  String throughputLabel(int mbps);

  /// Label for dbmLabel
  ///
  /// In en, this message translates to:
  /// **'dBm'**
  String get dbmLabel;

  /// Signal transition.
  ///
  /// In en, this message translates to:
  /// **'{before} dBm → {after} dBm'**
  String signalTransition(int before, int after);

  /// Device or OS label for deviceTypeWorkstation
  ///
  /// In en, this message translates to:
  /// **'Workstation'**
  String get deviceTypeWorkstation;

  /// Device or OS label for deviceTypePrinterIoT
  ///
  /// In en, this message translates to:
  /// **'Printer/IoT'**
  String get deviceTypePrinterIoT;

  /// Label for vendorAndroidRestricted
  ///
  /// In en, this message translates to:
  /// **'Android device (restricted)'**
  String get vendorAndroidRestricted;

  /// Label for vendorAndroidLimited
  ///
  /// In en, this message translates to:
  /// **'Unknown (Android limited)'**
  String get vendorAndroidLimited;

  /// Frequency Label
  ///
  /// In en, this message translates to:
  /// **'{freq} MHz'**
  String frequencyLabel(int freq);

  /// Reports Title
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// Save Report Dialog
  ///
  /// In en, this message translates to:
  /// **'Save report'**
  String get saveReportDialog;

  /// Saved Toast
  ///
  /// In en, this message translates to:
  /// **'Report saved to {path}'**
  String savedToast(String path);

  /// Error Label
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorLabel;

  /// Save Pdf Report Dialog
  ///
  /// In en, this message translates to:
  /// **'Save PDF report'**
  String get savePdfReportDialog;

  /// Scanning
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get scanning;

  /// Shield Active
  ///
  /// In en, this message translates to:
  /// **'Shield active'**
  String get shieldActive;

  /// Status text when threats are detected
  ///
  /// In en, this message translates to:
  /// **'Threats detected'**
  String get threatsDetected;

  /// Intelligence Report Title
  ///
  /// In en, this message translates to:
  /// **'Intelligence report'**
  String get intelligenceReportTitle;

  /// Discovered Endpoints Title
  ///
  /// In en, this message translates to:
  /// **'Discovered endpoints'**
  String get discoveredEndpointsTitle;

  /// New Device Found
  ///
  /// In en, this message translates to:
  /// **'1 new device: {ip}'**
  String newDeviceFound(String ip);

  /// New Devices Found
  ///
  /// In en, this message translates to:
  /// **'{count} new devices on your network'**
  String newDevicesFound(int count);

  /// Target Subnet
  ///
  /// In en, this message translates to:
  /// **'Target IP / subnet'**
  String get targetSubnet;

  /// Scan All Caps
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanAllCaps;

  /// Refresh Scan Tooltip
  ///
  /// In en, this message translates to:
  /// **'Refresh scan'**
  String get refreshScanTooltip;

  /// Band24 Ghz
  ///
  /// In en, this message translates to:
  /// **'2.4 GHz'**
  String get band24Ghz;

  /// Band5 Ghz
  ///
  /// In en, this message translates to:
  /// **'5 GHz'**
  String get band5Ghz;

  /// Band6 Ghz
  ///
  /// In en, this message translates to:
  /// **'6 GHz'**
  String get band6Ghz;

  /// No24 Ghz Channels
  ///
  /// In en, this message translates to:
  /// **'No 2.4 GHz channels found.'**
  String get no24GhzChannels;

  /// No5 Ghz Channels
  ///
  /// In en, this message translates to:
  /// **'No 5 GHz channels found.'**
  String get no5GhzChannels;

  /// No6 Ghz Channels
  ///
  /// In en, this message translates to:
  /// **'No 6 GHz channels found.'**
  String get no6GhzChannels;

  /// Analyzing
  ///
  /// In en, this message translates to:
  /// **'Analyzing...'**
  String get analyzing;

  /// Traffic Label
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get trafficLabel;

  /// Normal Speed
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normalSpeed;

  /// Fast Speed
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get fastSpeed;

  /// Overdrive Speed
  ///
  /// In en, this message translates to:
  /// **'Overdrive'**
  String get overdriveSpeed;

  /// No Topology Data
  ///
  /// In en, this message translates to:
  /// **'No topology data'**
  String get noTopologyData;

  /// Run Scan First
  ///
  /// In en, this message translates to:
  /// **'Run a scan first to build the network map'**
  String get runScanFirst;

  /// Retry
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// This Device
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// Gateway Device
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get gatewayDevice;

  /// Mobile Device
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobileDevice;

  /// Device Label
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get deviceLabel;

  /// Iot Device
  ///
  /// In en, this message translates to:
  /// **'IoT'**
  String get iotDevice;

  /// Analyzing Node
  ///
  /// In en, this message translates to:
  /// **'Analyzing node'**
  String get analyzingNode;

  /// Title for the topology information sheet
  ///
  /// In en, this message translates to:
  /// **'Topology guide'**
  String get topologyGuideTitle;

  /// Description for the topology information sheet
  ///
  /// In en, this message translates to:
  /// **'Understand your network structure and device connectivity.'**
  String get topologyGuideDesc;

  /// Gateway title
  ///
  /// In en, this message translates to:
  /// **'The gateway'**
  String get gatewayTitle;

  /// Gateway description
  ///
  /// In en, this message translates to:
  /// **'The central brain of your network. All external traffic flows through this node.'**
  String get gatewayDesc;

  /// Device layers title
  ///
  /// In en, this message translates to:
  /// **'Device layers'**
  String get deviceLayersTitle;

  /// Device layers description
  ///
  /// In en, this message translates to:
  /// **'Devices are categorized by their role: Core (Routers/APs), Mobile, and IoT/Peripheral.'**
  String get deviceLayersDesc;

  /// Pathways title
  ///
  /// In en, this message translates to:
  /// **'Pathways'**
  String get pathwaysTitle;

  /// Pathways description
  ///
  /// In en, this message translates to:
  /// **'Modern networks mix wired (Ethernet) and wireless (Wi-Fi) connections. Solid lines indicate high-speed wired links, while dashed lines show wireless segments.'**
  String get pathwaysDesc;

  /// Action to ping a device
  ///
  /// In en, this message translates to:
  /// **'Test latency'**
  String get pingAction;

  /// Label for settingsTitle
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Appearance
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// Settings Language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Theme
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// Label for the background selection setting.
  ///
  /// In en, this message translates to:
  /// **'Background style'**
  String get settingsBackgroundStyle;

  /// Label for the new shader-based background.
  ///
  /// In en, this message translates to:
  /// **'Neomorphic (high performance)'**
  String get backgroundNeomorphic;

  /// Label for the original particle grid background.
  ///
  /// In en, this message translates to:
  /// **'Classic grid'**
  String get backgroundClassic;

  /// Label for the aurora mesh shader background.
  ///
  /// In en, this message translates to:
  /// **'Aurora mesh (experimental)'**
  String get backgroundAuroraMesh;

  /// Label for the holographic sphere background.
  ///
  /// In en, this message translates to:
  /// **'Holographic sphere (3D)'**
  String get backgroundHoloSphere;

  /// Label for the neural pulse background.
  ///
  /// In en, this message translates to:
  /// **'Neural pulse (animated)'**
  String get backgroundNeuralPulse;

  /// Label for the Aegis Shield background (default).
  ///
  /// In en, this message translates to:
  /// **'Aegis shield'**
  String get backgroundAegisShield;

  /// Label for the Signal Topography background.
  ///
  /// In en, this message translates to:
  /// **'Signal topography'**
  String get backgroundSignalTopography;

  /// Label for the Quantum Mesh background.
  ///
  /// In en, this message translates to:
  /// **'Quantum mesh'**
  String get backgroundQuantumMesh;

  /// Settings Scan Behavior
  ///
  /// In en, this message translates to:
  /// **'Scan behavior'**
  String get settingsScanBehavior;

  /// Settings Default Scan Passes
  ///
  /// In en, this message translates to:
  /// **'Default scan passes'**
  String get settingsDefaultScanPasses;

  /// Settings Monitoring Interval
  ///
  /// In en, this message translates to:
  /// **'Monitoring interval'**
  String get settingsMonitoringInterval;

  /// Settings Backend Preference
  ///
  /// In en, this message translates to:
  /// **'Backend preference'**
  String get settingsBackendPreference;

  /// Settings Include Hidden
  ///
  /// In en, this message translates to:
  /// **'Include hidden SSIDs'**
  String get settingsIncludeHidden;

  /// Settings Strict Safety
  ///
  /// In en, this message translates to:
  /// **'Strict safety mode'**
  String get settingsStrictSafety;

  /// Settings Strict Safety Desc
  ///
  /// In en, this message translates to:
  /// **'Restrict dangerous operations'**
  String get settingsStrictSafetyDesc;

  /// Label for the AI device classification toggle.
  ///
  /// In en, this message translates to:
  /// **'AI device classification'**
  String get settingsAiClassification;

  /// Description for the AI device classification toggle.
  ///
  /// In en, this message translates to:
  /// **'Enables local AI-powered device detection and identification.'**
  String get settingsAiClassificationDesc;

  /// Label for the AI badge in device list.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get aiBadgeLabel;

  /// Dark Theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// Light Theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// System Theme
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemTheme;

  /// Section Status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sectionStatus;

  /// Reports Subtitle
  ///
  /// In en, this message translates to:
  /// **'Network scan & security intelligence'**
  String get reportsSubtitle;

  /// Export Options Title
  ///
  /// In en, this message translates to:
  /// **'Export options'**
  String get exportOptionsTitle;

  /// Export Json
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get exportJson;

  /// Export Html
  ///
  /// In en, this message translates to:
  /// **'Export HTML'**
  String get exportHtml;

  /// Export Pdf
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// Print Pdf
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get printPdf;

  /// Nav Wifi
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get navWifi;

  /// Backend Label
  ///
  /// In en, this message translates to:
  /// **'Backend'**
  String get backendLabel;

  /// Defense Title
  ///
  /// In en, this message translates to:
  /// **'Security center'**
  String get defenseTitle;

  /// Known Networks
  ///
  /// In en, this message translates to:
  /// **'Known networks'**
  String get knownNetworks;

  /// No Identified Networks
  ///
  /// In en, this message translates to:
  /// **'No identified networks in laboratory archives'**
  String get noIdentifiedNetworks;

  /// Security Timeline
  ///
  /// In en, this message translates to:
  /// **'Security timeline'**
  String get securityTimeline;

  /// No Security Events
  ///
  /// In en, this message translates to:
  /// **'No security events recorded'**
  String get noSecurityEvents;

  /// Title for DNS Security card
  ///
  /// In en, this message translates to:
  /// **'DNS integrity'**
  String get dnsSecurityTitle;

  /// Section title for DNS benchmark
  ///
  /// In en, this message translates to:
  /// **'Performance benchmark'**
  String get dnsPerformanceBenchmark;

  /// Badge for recommended provider
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get dnsRecommended;

  /// Formatted latency value
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String dnsResultLatency(int ms);

  /// Device or OS label for osNetworkDevice
  ///
  /// In en, this message translates to:
  /// **'Network device (TTL≈255)'**
  String get osNetworkDevice;

  /// Device or OS label for osWindows
  ///
  /// In en, this message translates to:
  /// **'Windows (TTL≈128)'**
  String get osWindows;

  /// Device or OS label for osLinuxMacOS
  ///
  /// In en, this message translates to:
  /// **'Linux / macOS (TTL≈64)'**
  String get osLinuxMacOS;

  /// Device or OS label for osUnknown
  ///
  /// In en, this message translates to:
  /// **'Unknown OS'**
  String get osUnknown;

  /// OS Detection Label
  ///
  /// In en, this message translates to:
  /// **'OS detected'**
  String get osDetectedLabel;

  /// Action to lookup hostname of a device
  ///
  /// In en, this message translates to:
  /// **'Lookup hostname'**
  String get hostnameLookupAction;

  /// Label for osDetectAction
  ///
  /// In en, this message translates to:
  /// **'OS detect'**
  String get osDetectAction;

  /// Action to scan ports on a device
  ///
  /// In en, this message translates to:
  /// **'Port scan'**
  String get portScanAction;

  /// Label for latencyLabel
  ///
  /// In en, this message translates to:
  /// **'Latency'**
  String get latencyLabel;

  /// Label for hostname result
  ///
  /// In en, this message translates to:
  /// **'Hostname'**
  String get hostnameLabel;

  /// Label for filterAll
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// Label for filterCore
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get filterCore;

  /// Label for filterMobile
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get filterMobile;

  /// Label for filterIot
  ///
  /// In en, this message translates to:
  /// **'IoT'**
  String get filterIot;

  /// Label for filterOther
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get filterOther;

  /// Auth Local System
  ///
  /// In en, this message translates to:
  /// **'Auth local system'**
  String get authLocalSystem;

  /// Remote Node Id Label
  ///
  /// In en, this message translates to:
  /// **'REMOTE_NODE_ID: {id}'**
  String remoteNodeIdLabel(String id);

  /// Label for the log ID in security timeline.
  ///
  /// In en, this message translates to:
  /// **'LOG_ID: {id}'**
  String logIdLabel(String id);

  /// Label for the target SSID in security timeline.
  ///
  /// In en, this message translates to:
  /// **'TARGET: {target}'**
  String targetLabel(String target);

  /// Label for pending DNS status.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dnsStatusPending;

  /// Label for not assessed DNS status.
  ///
  /// In en, this message translates to:
  /// **'Not assessed'**
  String get dnsStatusNotAssessed;

  /// Label for inconsistent DNS status.
  ///
  /// In en, this message translates to:
  /// **'Inconsistent'**
  String get dnsStatusInconsistent;

  /// Label for enabled status.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get dnsStatusEnabled;

  /// Label for disabled status.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get dnsStatusDisabled;

  /// N/A in capital letters.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailableCaps;

  /// Label for evilTwinSignalOuiMismatch
  ///
  /// In en, this message translates to:
  /// **'The two access points come from different hardware vendors (MAC prefixes don\'t match).'**
  String get evilTwinSignalOuiMismatch;

  /// Label for evilTwinSignalSecurityDowngrade
  ///
  /// In en, this message translates to:
  /// **'The pair advertises different encryption — typical of a downgrade attack (e.g. real network = WPA3, fake = WPA2 or Open).'**
  String get evilTwinSignalSecurityDowngrade;

  /// Label for evilTwinSignalSameBandChannelDrift
  ///
  /// In en, this message translates to:
  /// **'Both broadcast on the same frequency band but on very different channels — real radios rarely jump that far.'**
  String get evilTwinSignalSameBandChannelDrift;

  /// Label for evilTwinSignalChannelWidthMismatch
  ///
  /// In en, this message translates to:
  /// **'They use different channel widths (e.g. 80 MHz vs 20 MHz). Cheap rogue hardware often runs narrower than the device it\'s copying.'**
  String get evilTwinSignalChannelWidthMismatch;

  /// Label for evilTwinSignalWpsToggleMismatch
  ///
  /// In en, this message translates to:
  /// **'WPS is enabled on one access point but not the other.'**
  String get evilTwinSignalWpsToggleMismatch;

  /// Label for evilTwinSignalPmfToggleMismatch
  ///
  /// In en, this message translates to:
  /// **'Protected Management Frames (802.11w) are enabled on one side but not the other.'**
  String get evilTwinSignalPmfToggleMismatch;

  /// Label for evilTwinSignalHiddenVsVisible
  ///
  /// In en, this message translates to:
  /// **'One access point is hidden, the other broadcasts its name openly.'**
  String get evilTwinSignalHiddenVsVisible;

  /// Label for evilTwinSignalSharedMldMac
  ///
  /// In en, this message translates to:
  /// **'Both share the same Wi-Fi 7 multi-link MAC — they are literally the same physical access point.'**
  String get evilTwinSignalSharedMldMac;

  /// Label for evilTwinSignalBssidProximity
  ///
  /// In en, this message translates to:
  /// **'Their MAC addresses differ only in the last digits — manufacturers use that pattern for radios on the same router.'**
  String get evilTwinSignalBssidProximity;

  /// Label for evilTwinSignalCrossBandSibling
  ///
  /// In en, this message translates to:
  /// **'They sit on different Wi-Fi bands (2.4 / 5 / 6 GHz) but share the same vendor and security — classic dual-band router pattern.'**
  String get evilTwinSignalCrossBandSibling;

  /// Label for evilTwinSignalKnownMeshVendor
  ///
  /// In en, this message translates to:
  /// **'Both MAC addresses belong to a known mesh-router family (Eero, Google Nest, Asus AiMesh, Netgear Orbi, TP-Link Deco, or Linksys Velop). Mesh nodes share the same Wi-Fi name on purpose.'**
  String get evilTwinSignalKnownMeshVendor;

  /// Label for evilTwinSafeHeadline
  ///
  /// In en, this message translates to:
  /// **'Looks like the same router on different bands'**
  String get evilTwinSafeHeadline;

  /// Label for evilTwinSafeWhatIs
  ///
  /// In en, this message translates to:
  /// **'Most home routers broadcast the same Wi-Fi name (SSID) over 2.4 GHz, 5 GHz and sometimes 6 GHz. Your phone sees them as separate access points even though they\'re one device. Mesh systems work the same way — every node uses one shared name.'**
  String get evilTwinSafeWhatIs;

  /// Label for evilTwinSafeWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'This pairing is normal and expected — no action needed. We show this here only so you know we checked and ruled it out.'**
  String get evilTwinSafeWhyItMatters;

  /// Label for evilTwinSafeAction
  ///
  /// In en, this message translates to:
  /// **'Nothing to do. This is the same router or part of your mesh.'**
  String get evilTwinSafeAction;

  /// Label for evilTwinSafePhrase
  ///
  /// In en, this message translates to:
  /// **'We checked this pair and it matches the pattern of a normal dual-band router or mesh — not an attack.'**
  String get evilTwinSafePhrase;

  /// Label for evilTwinNoPatternHeadline
  ///
  /// In en, this message translates to:
  /// **'No evil-twin pattern detected'**
  String get evilTwinNoPatternHeadline;

  /// Label for evilTwinNoPatternAction
  ///
  /// In en, this message translates to:
  /// **'Nothing urgent. Re-run a scan if you suspect something has changed in your environment.'**
  String get evilTwinNoPatternAction;

  /// Label for evilTwinNoPatternPhrase
  ///
  /// In en, this message translates to:
  /// **'Some minor differences exist between the access points sharing this name, but not enough to look like an attack.'**
  String get evilTwinNoPatternPhrase;

  /// Label for evilTwinWhatIs
  ///
  /// In en, this message translates to:
  /// **'An \"evil twin\" is a fake Wi-Fi network that copies the name of a real one — usually your home or workplace network, or a popular café hotspot. The goal is to make your phone connect to the attacker\'s router instead of the real one.'**
  String get evilTwinWhatIs;

  /// Label for evilTwinWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'Once your device is on the attacker\'s Wi-Fi, they can read or tamper with traffic that isn\'t encrypted, push fake login pages, redirect you to look-alike websites, or capture passwords typed into apps that don\'t use HTTPS properly. Banking, email and messaging are the usual targets.'**
  String get evilTwinWhyItMatters;

  /// Label for evilTwinHighHeadline
  ///
  /// In en, this message translates to:
  /// **'Strong evil-twin pattern — treat this network as untrusted'**
  String get evilTwinHighHeadline;

  /// Label for evilTwinMediumHeadline
  ///
  /// In en, this message translates to:
  /// **'Suspicious twin pattern — verify before connecting'**
  String get evilTwinMediumHeadline;

  /// Label for evilTwinLowHeadline
  ///
  /// In en, this message translates to:
  /// **'Weak twin signal — keep an eye on this'**
  String get evilTwinLowHeadline;

  /// Label for evilTwinHighPhrase
  ///
  /// In en, this message translates to:
  /// **'Confidence: {pct}%. Multiple strong mismatches between the two access points using this name. This is the pattern an attacker creates when impersonating a Wi-Fi.'**
  String evilTwinHighPhrase(int pct);

  /// Label for evilTwinMediumPhrase
  ///
  /// In en, this message translates to:
  /// **'Confidence: {pct}%. Several details don\'t line up between the access points sharing this name. It might be benign, but verify before trusting it.'**
  String evilTwinMediumPhrase(int pct);

  /// Label for evilTwinLowPhrase
  ///
  /// In en, this message translates to:
  /// **'Confidence: {pct}%. A couple of small mismatches noticed. Most likely benign — flagged so you can double-check.'**
  String evilTwinLowPhrase(int pct);

  /// Label for evilTwinActionPasswords
  ///
  /// In en, this message translates to:
  /// **'Don\'t enter passwords, payment details, or two-factor codes while connected to this Wi-Fi.'**
  String get evilTwinActionPasswords;

  /// Label for evilTwinActionCheckMac
  ///
  /// In en, this message translates to:
  /// **'If you\'re at home, check the actual MAC (BSSID) printed under your router and compare it with the BSSIDs shown for this network.'**
  String get evilTwinActionCheckMac;

  /// Label for evilTwinActionForgetNetwork
  ///
  /// In en, this message translates to:
  /// **'Forget the network in your phone\'s Wi-Fi settings and only reconnect by hand to the BSSID you\'ve verified.'**
  String get evilTwinActionForgetNetwork;

  /// Label for evilTwinActionSecurityDowngrade
  ///
  /// In en, this message translates to:
  /// **'One of the two access points uses weaker encryption than the other. Always pick the stronger one (WPA3 over WPA2 over Open).'**
  String get evilTwinActionSecurityDowngrade;

  /// Label for evilTwinActionDisconnectNow
  ///
  /// In en, this message translates to:
  /// **'Disconnect from this Wi-Fi now and switch to mobile data until you can verify which BSSID is the real one.'**
  String get evilTwinActionDisconnectNow;

  /// Label for evilTwinActionHardwareVendor
  ///
  /// In en, this message translates to:
  /// **'The two routers come from different hardware vendors — your real router shouldn\'t suddenly change manufacturer.'**
  String get evilTwinActionHardwareVendor;

  /// Ip Addr Label
  ///
  /// In en, this message translates to:
  /// **'IP addr'**
  String get ipAddrLabel;

  /// Mac Val Label
  ///
  /// In en, this message translates to:
  /// **'MAC'**
  String get macValLabel;

  /// Mnfr Label
  ///
  /// In en, this message translates to:
  /// **'Mnfr'**
  String get mnfrLabel;

  /// Hidden Network
  ///
  /// In en, this message translates to:
  /// **'Hidden network'**
  String get hiddenNetwork;

  /// Signal Graph
  ///
  /// In en, this message translates to:
  /// **'Signal graph'**
  String get signalGraph;

  /// Risk Factors
  ///
  /// In en, this message translates to:
  /// **'Risk factors'**
  String get riskFactors;

  /// Vulnerabilities
  ///
  /// In en, this message translates to:
  /// **'Vulnerabilities'**
  String get vulnerabilities;

  /// Bss Id
  ///
  /// In en, this message translates to:
  /// **'BSSID'**
  String get bssId;

  /// Channel
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channel;

  /// Security
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// Signal
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get signal;

  /// Recommendation Label
  ///
  /// In en, this message translates to:
  /// **'RECO: {text}'**
  String recommendationLabel(String text);

  /// No Vulnerabilities
  ///
  /// In en, this message translates to:
  /// **'No vulnerabilities detected.'**
  String get noVulnerabilities;

  /// Security Score Title
  ///
  /// In en, this message translates to:
  /// **'Security score'**
  String get securityScoreTitle;

  /// Security Score Desc
  ///
  /// In en, this message translates to:
  /// **'The security score (0–100) rates how well this network is protected. Higher is better. It considers encryption type, WPS status, and other security features.'**
  String get securityScoreDesc;

  /// Label for network security section
  ///
  /// In en, this message translates to:
  /// **'Network security'**
  String get networkSecurity;

  /// Label for common ports scanning mode
  ///
  /// In en, this message translates to:
  /// **'Common ports'**
  String get portScanCommonPorts;

  /// Label for custom port range scanning mode
  ///
  /// In en, this message translates to:
  /// **'Custom range'**
  String get portScanCustomRange;

  /// Label for all ports scanning mode
  ///
  /// In en, this message translates to:
  /// **'All ports'**
  String get portScanAllPorts;

  /// Warning message for full port scan
  ///
  /// In en, this message translates to:
  /// **'Scanning all 65,535 ports will take considerable time.'**
  String get portScanFullScanWarning;

  /// Label for start port input
  ///
  /// In en, this message translates to:
  /// **'Start port'**
  String get portScanStartPort;

  /// Label for end port input
  ///
  /// In en, this message translates to:
  /// **'End port'**
  String get portScanEndPort;

  /// Warning for large port range
  ///
  /// In en, this message translates to:
  /// **'Scanning too many ports might be slow'**
  String get portScanTooManyPorts;

  /// Message shown while scanning ports
  ///
  /// In en, this message translates to:
  /// **'Searching for open ports. This may take a moment...'**
  String get portScanSearching;

  /// Port scanning in progress message.
  ///
  /// In en, this message translates to:
  /// **'Probing port {port}...'**
  String portScanProbing(int port);

  /// Message showing count of open services found
  ///
  /// In en, this message translates to:
  /// **'Found {count} open services so far.'**
  String portScanFoundCount(int count);

  /// Message shown when no ports have been scanned yet
  ///
  /// In en, this message translates to:
  /// **'No ports probed yet. Run a port scan to discover open services.'**
  String get portScanNoPortsProbed;

  /// Capabilities Label
  ///
  /// In en, this message translates to:
  /// **'Capabilities'**
  String get capabilitiesLabel;

  /// Wifi7 Mld Label
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 7 MLD'**
  String get wifi7MldLabel;

  /// Tag Wpa3 Desc
  ///
  /// In en, this message translates to:
  /// **'WPA3 is the latest Wi-Fi security standard — highly secure.'**
  String get tagWpa3Desc;

  /// Tag Wpa2 Desc
  ///
  /// In en, this message translates to:
  /// **'WPA2 is a strong security standard — safe for everyday use.'**
  String get tagWpa2Desc;

  /// Tag Wpa Desc
  ///
  /// In en, this message translates to:
  /// **'WPA is an older security standard with known weaknesses.'**
  String get tagWpaDesc;

  /// Tag Wps Desc
  ///
  /// In en, this message translates to:
  /// **'WPS (Wi-Fi Protected Setup) has known security vulnerabilities. It can allow attackers to brute-force the PIN and gain access.'**
  String get tagWpsDesc;

  /// Tag Pmf Desc
  ///
  /// In en, this message translates to:
  /// **'Protected Management Frames (PMF/MFP) protects against deauthentication attacks.'**
  String get tagPmfDesc;

  /// Tag Ess Desc
  ///
  /// In en, this message translates to:
  /// **'ESS (Extended Service Set) means this is a standard access point network.'**
  String get tagEssDesc;

  /// Tag Ccmp Desc
  ///
  /// In en, this message translates to:
  /// **'CCMP (AES) is a strong encryption cipher used with WPA2/WPA3.'**
  String get tagCcmpDesc;

  /// Tag Tkip Desc
  ///
  /// In en, this message translates to:
  /// **'TKIP is an older, weaker encryption cipher. CCMP/AES is preferred.'**
  String get tagTkipDesc;

  /// Tag Unknown Desc
  ///
  /// In en, this message translates to:
  /// **'Network capability flag from the beacon frame.'**
  String get tagUnknownDesc;

  /// Scan Profile Label
  ///
  /// In en, this message translates to:
  /// **'Scan profile'**
  String get scanProfileLabel;

  /// Info Scan Profile Fast Desc
  ///
  /// In en, this message translates to:
  /// **'Fast: Quick ping sweep — finds devices in seconds.'**
  String get infoScanProfileFastDesc;

  /// Info Scan Profile Balanced Desc
  ///
  /// In en, this message translates to:
  /// **'Balanced: Ping + common ports — finds more detail.'**
  String get infoScanProfileBalancedDesc;

  /// Info Scan Profile Aggressive Desc
  ///
  /// In en, this message translates to:
  /// **'Aggressive: Full port scan — most thorough but slowest.'**
  String get infoScanProfileAggressiveDesc;

  /// Active Node Recon
  ///
  /// In en, this message translates to:
  /// **'Active node reconnaissance'**
  String get activeNodeRecon;

  /// Interrogating Subnet
  ///
  /// In en, this message translates to:
  /// **'Interrogating subnet for responsive hosts...'**
  String get interrogatingSubnet;

  /// Nodes Label
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get nodesLabel;

  /// Live scan elapsed time label
  ///
  /// In en, this message translates to:
  /// **'Elapsed'**
  String get scanElapsedLabel;

  /// Live scan discovery rate label
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get scanRateLabel;

  /// Risk Avg Label
  ///
  /// In en, this message translates to:
  /// **'Risk avg'**
  String get riskAvgLabel;

  /// Services Label
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get servicesLabel;

  /// Open Ports Label
  ///
  /// In en, this message translates to:
  /// **'Open ports'**
  String get openPortsLabel;

  /// Subnet Label
  ///
  /// In en, this message translates to:
  /// **'Subnet'**
  String get subnetLabel;

  /// Cidr Target Label
  ///
  /// In en, this message translates to:
  /// **'CIDR target'**
  String get cidrTargetLabel;

  /// Ports Count Label
  ///
  /// In en, this message translates to:
  /// **'{count} PORTS'**
  String portsCountLabel(int count);

  /// Risk Label
  ///
  /// In en, this message translates to:
  /// **'Risk'**
  String get riskLabel;

  /// Search Lan Placeholder
  ///
  /// In en, this message translates to:
  /// **'Search by IP, hostname, or vendor...'**
  String get searchLanPlaceholder;

  /// Has Vulnerabilities Label
  ///
  /// In en, this message translates to:
  /// **'Has vulnerabilities'**
  String get hasVulnerabilitiesLabel;

  /// Security Status Secure
  ///
  /// In en, this message translates to:
  /// **'Secure'**
  String get securityStatusSecure;

  /// Security Status Moderate
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get securityStatusModerate;

  /// Security Status At Risk
  ///
  /// In en, this message translates to:
  /// **'At Risk'**
  String get securityStatusAtRisk;

  /// Security Status Critical
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get securityStatusCritical;

  /// Security Summary Secure
  ///
  /// In en, this message translates to:
  /// **'Your connection looks good! This network uses strong encryption and is well protected against common attacks.'**
  String get securitySummarySecure;

  /// Security Summary Moderate
  ///
  /// In en, this message translates to:
  /// **'This network has decent security but some potential weaknesses. It is safe for everyday use, but avoid sensitive transactions.'**
  String get securitySummaryModerate;

  /// Security Summary At Risk
  ///
  /// In en, this message translates to:
  /// **'This network has security issues that put your data at risk. Avoid entering passwords or personal information while connected.'**
  String get securitySummaryAtRisk;

  /// Security Summary Critical
  ///
  /// In en, this message translates to:
  /// **'Warning: This network is not secure. Anyone nearby may be able to see your internet traffic. Use a VPN or switch networks.'**
  String get securitySummaryCritical;

  /// Risk Factor No Encryption
  ///
  /// In en, this message translates to:
  /// **'No encryption in use'**
  String get riskFactorNoEncryption;

  /// Risk Factor Deprecated Encryption
  ///
  /// In en, this message translates to:
  /// **'Deprecated encryption (WEP)'**
  String get riskFactorDeprecatedEncryption;

  /// Risk Factor Legacy Wpa
  ///
  /// In en, this message translates to:
  /// **'Legacy WPA in use'**
  String get riskFactorLegacyWpa;

  /// Risk Factor Hidden Ssid
  ///
  /// In en, this message translates to:
  /// **'Hidden SSID behavior'**
  String get riskFactorHiddenSsid;

  /// Risk Factor Weak Signal
  ///
  /// In en, this message translates to:
  /// **'Weak signal environment'**
  String get riskFactorWeakSignal;

  /// Risk Factor Wps Enabled
  ///
  /// In en, this message translates to:
  /// **'WPS PIN attack surface exposed'**
  String get riskFactorWpsEnabled;

  /// Risk Factor Pmf Not Enforced
  ///
  /// In en, this message translates to:
  /// **'PMF not enforced — deauth spoofing possible'**
  String get riskFactorPmfNotEnforced;

  /// Label for refresh button.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// Label for cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Label for save button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Text shown while waiting for data to load.
  ///
  /// In en, this message translates to:
  /// **'Waiting for data...'**
  String get waitingForData;

  /// Signal Monitoring Title
  ///
  /// In en, this message translates to:
  /// **'SIGNAL MONITORING: {ssid}'**
  String signalMonitoringTitle(String ssid);

  /// Heatmap Tooltip
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get heatmapTooltip;

  /// Signal Caps
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get signalCaps;

  /// Channel Caps
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channelCaps;

  /// Frequency Caps
  ///
  /// In en, this message translates to:
  /// **'Freq'**
  String get frequencyCaps;

  /// Error Prefix
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorPrefix(String message);

  /// Band Channels
  ///
  /// In en, this message translates to:
  /// **'{band} CHANNELS'**
  String bandChannels(String band);

  /// Recommended Channel
  ///
  /// In en, this message translates to:
  /// **'Recommended channel'**
  String get recommendedChannel;

  /// Channel Info
  ///
  /// In en, this message translates to:
  /// **'Channel {ch} · {freq} MHz'**
  String channelInfo(int ch, int freq);

  /// Risk factor for fingerprint drift
  ///
  /// In en, this message translates to:
  /// **'SSID fingerprint drift detected'**
  String get riskFactorFingerprintDrift;

  /// Risk factor for honeypot pattern
  ///
  /// In en, this message translates to:
  /// **'SSID matches known honeypot pattern'**
  String get riskFactorHoneypotPattern;

  /// Risk factor for missing 5 GHz band
  ///
  /// In en, this message translates to:
  /// **'No 5 GHz band detected'**
  String get riskFactorNo5Ghz;

  /// Risk factor for known hardware vulnerability
  ///
  /// In en, this message translates to:
  /// **'Known hardware vulnerability'**
  String get riskFactorKnownVulnerability;

  /// Risk factor for evil twin candidate
  ///
  /// In en, this message translates to:
  /// **'Evil twin candidate sharing this SSID'**
  String get riskFactorEvilTwinCandidate;

  /// Risk factor for channel congestion
  ///
  /// In en, this message translates to:
  /// **'Channel is heavily congested'**
  String get riskFactorChannelCongested;

  /// History Caps
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyCaps;

  /// Consistently Best Channel
  ///
  /// In en, this message translates to:
  /// **'Consistently best channel'**
  String get consistentlyBestChannel;

  /// Avg Score
  ///
  /// In en, this message translates to:
  /// **'Avg score'**
  String get avgScore;

  /// Channel Bonding Title
  ///
  /// In en, this message translates to:
  /// **'Channel bonding'**
  String get channelBondingTitle;

  /// Channel Bonding Desc
  ///
  /// In en, this message translates to:
  /// **'Channel bonding combines 2 or more adjacent channels to increase bandwidth (40 MHz = 2×, 80 MHz = 4×, 160 MHz = 8×). Wider channels deliver faster speeds but may interfere with more neighboring networks.'**
  String get channelBondingDesc;

  /// Spectrum Optimization Caps
  ///
  /// In en, this message translates to:
  /// **'Spectrum optimization'**
  String get spectrumOptimizationCaps;

  /// Quality Excellent
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get qualityExcellent;

  /// Quality Very Good
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get qualityVeryGood;

  /// Quality Good
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get qualityGood;

  /// Quality Fair
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get qualityFair;

  /// Quality Congested
  ///
  /// In en, this message translates to:
  /// **'Congested'**
  String get qualityCongested;

  /// Channel Bonding Header
  ///
  /// In en, this message translates to:
  /// **'CHANNEL BONDING ({count} APs)'**
  String channelBondingHeader(int count);

  /// Hidden Ssid Label
  ///
  /// In en, this message translates to:
  /// **'[Hidden]'**
  String get hiddenSsidLabel;

  /// No History Placeholder
  ///
  /// In en, this message translates to:
  /// **'No history yet.\nChannel ratings are recorded each time you open this screen.'**
  String get noHistoryPlaceholder;

  /// History Summary Info
  ///
  /// In en, this message translates to:
  /// **'{sessions} sessions · {samples} samples · higher = less congested'**
  String historySummaryInfo(int sessions, int samples);

  /// Scan Report Title
  ///
  /// In en, this message translates to:
  /// **'Torcav Wi-Fi scan report'**
  String get scanReportTitle;

  /// Report Time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reportTime;

  /// Ssid Header
  ///
  /// In en, this message translates to:
  /// **'SSID'**
  String get ssidHeader;

  /// Bssid Header
  ///
  /// In en, this message translates to:
  /// **'BSSID'**
  String get bssidHeader;

  /// Dbm Header
  ///
  /// In en, this message translates to:
  /// **'dBm'**
  String get dbmHeader;

  /// Channel Header
  ///
  /// In en, this message translates to:
  /// **'CH'**
  String get channelHeader;

  /// Nav Dashboard
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get navDashboard;

  /// Nav Discovery
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get navDiscovery;

  /// Nav Operations
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get navOperations;

  /// Nav Lan
  ///
  /// In en, this message translates to:
  /// **'LAN'**
  String get navLan;

  /// System Status
  ///
  /// In en, this message translates to:
  /// **'System status'**
  String get systemStatus;

  /// Interface Theme
  ///
  /// In en, this message translates to:
  /// **'Interface theme'**
  String get interfaceTheme;

  /// Phase Ping
  ///
  /// In en, this message translates to:
  /// **'Phase: ping'**
  String get phasePing;

  /// Phase Download
  ///
  /// In en, this message translates to:
  /// **'Phase: download'**
  String get phaseDownload;

  /// Phase Upload
  ///
  /// In en, this message translates to:
  /// **'Phase: upload'**
  String get phaseUpload;

  /// Phase Done
  ///
  /// In en, this message translates to:
  /// **'Phase: done'**
  String get phaseDone;

  /// Loading
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Profile Title
  ///
  /// In en, this message translates to:
  /// **'Profile hub'**
  String get profileTitle;

  /// Active Session Label
  ///
  /// In en, this message translates to:
  /// **'Active session'**
  String get activeSessionLabel;

  /// Network Status Label
  ///
  /// In en, this message translates to:
  /// **'Network status'**
  String get networkStatusLabel;

  /// Ssid
  ///
  /// In en, this message translates to:
  /// **'SSID'**
  String get ssid;

  /// Last Scan Title
  ///
  /// In en, this message translates to:
  /// **'Last scan'**
  String get lastScanTitle;

  /// Last Snapshot
  ///
  /// In en, this message translates to:
  /// **'Last snapshot'**
  String get lastSnapshot;

  /// Explanation of channel interference
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi channels are like radio stations. When many networks share the same channel they slow each other down — like everyone talking at the same time. Switching to a less crowded channel can improve your speed and reliability.'**
  String get channelInterferenceDescription;

  /// Name of security event type
  ///
  /// In en, this message translates to:
  /// **'{type, select, rogueApSuspected{Rogue AP Suspected} deauthBurstDetected{Deauth Burst Detected} captivePortalDetected{Captive Portal Detected} evilTwinDetected{Evil Twin Detected} deauthAttackSuspected{Deauth Attack Suspected} encryptionDowngraded{Encryption Downgraded} arpSpoofingDetected{ARP Spoofing Detected} dnsHijackingDetected{DNS Hijacking Detected} unsupportedOperation{Unsupported Operation} other{{type}}}'**
  String securityEventType(String type);

  /// Label for showing all Wi-Fi bands in history filter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get historyAllBands;

  /// Label for the best channel stat tile in history view.
  ///
  /// In en, this message translates to:
  /// **'Best channel'**
  String get historyBestChannel;

  /// Label for the average rating stat tile in history view.
  ///
  /// In en, this message translates to:
  /// **'Avg rating'**
  String get historyAvgRating;

  /// Label for the sessions count stat tile in history view.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get historySessions;

  /// Tooltip for switching to line chart mode.
  ///
  /// In en, this message translates to:
  /// **'Line chart'**
  String get historyLineChart;

  /// Tooltip for switching to heatmap mode.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get historyHeatmap;

  /// Shown when history filters result in no data.
  ///
  /// In en, this message translates to:
  /// **'No data for selected filter.'**
  String get historyNoDataForFilter;

  /// Section header for channel ratings chart in history.
  ///
  /// In en, this message translates to:
  /// **'Channel ratings'**
  String get historyChannelRatings;

  /// Title for the DNS security test card
  ///
  /// In en, this message translates to:
  /// **'DNS security test'**
  String get dnsSecurityTest;

  /// Status label for secure DNS
  ///
  /// In en, this message translates to:
  /// **'Secure'**
  String get dnsSecure;

  /// Status label for DNS with warning
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get dnsWarning;

  /// Status label for DNS leak detected
  ///
  /// In en, this message translates to:
  /// **'Leak detected'**
  String get dnsLeakDetected;

  /// Status label for hijacked DNS
  ///
  /// In en, this message translates to:
  /// **'Hijacked'**
  String get dnsHijacked;

  /// Last check time for DNS test
  ///
  /// In en, this message translates to:
  /// **'Last check: {hour}:{minute}'**
  String dnsLastCheck(String hour, String minute);

  /// Button label for running DNS test
  ///
  /// In en, this message translates to:
  /// **'Test now'**
  String get dnsTestNow;

  /// Button label when DNS test is running
  ///
  /// In en, this message translates to:
  /// **'Testing...'**
  String get dnsTesting;

  /// Label for current DNS server
  ///
  /// In en, this message translates to:
  /// **'Current DNS'**
  String get dnsCurrentDns;

  /// Label for ISP provider in DNS test
  ///
  /// In en, this message translates to:
  /// **'ISP provider'**
  String get dnsIspProvider;

  /// Idle phase label
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get phaseIdle;

  /// Performance page title
  ///
  /// In en, this message translates to:
  /// **'Speed test'**
  String get performanceTitle;

  /// Jitter stat label
  ///
  /// In en, this message translates to:
  /// **'Jitter'**
  String get jitterLabel;

  /// Interpretation section header
  ///
  /// In en, this message translates to:
  /// **'What this means'**
  String get whatThisMeans;

  /// Channel recommendation card header
  ///
  /// In en, this message translates to:
  /// **'Channel Recommendation'**
  String get channelRecommendation;

  /// Channel switch recommendation
  ///
  /// In en, this message translates to:
  /// **'Switch to Channel {channel}'**
  String switchToChannel(int channel);

  /// Channel congestion hint
  ///
  /// In en, this message translates to:
  /// **'Your current channel is congested. Switching may improve speed.'**
  String get channelCongestionHint;

  /// Evil twin alert title
  ///
  /// In en, this message translates to:
  /// **'Critical: Evil Twin detected'**
  String get evilTwinAlertTitle;

  /// Evil twin alert body
  ///
  /// In en, this message translates to:
  /// **'A suspicious access point with a matching SSID but different security parameters has been identified.'**
  String get evilTwinAlertBody;

  /// WPS warning title
  ///
  /// In en, this message translates to:
  /// **'WPS vulnerability detected'**
  String get wpsWarningTitle;

  /// WPS warning body
  ///
  /// In en, this message translates to:
  /// **'One or more nearby networks have WPS active. This can be exploited to gain unauthorized access.'**
  String get wpsWarningBody;

  /// Label for heatmapTutorialTitle
  ///
  /// In en, this message translates to:
  /// **'How to read the heatmap'**
  String get heatmapTutorialTitle;

  /// Label for heatmapTutorialStep1
  ///
  /// In en, this message translates to:
  /// **'Start a new survey. The app collects signal samples automatically as you walk.'**
  String get heatmapTutorialStep1;

  /// Label for heatmapTutorialStep2
  ///
  /// In en, this message translates to:
  /// **'Walk each room and pass through corridor and corner transitions. That builds the survey trail.'**
  String get heatmapTutorialStep2;

  /// Label for heatmapTutorialStep3
  ///
  /// In en, this message translates to:
  /// **'If the outline is weak, switch to AR and face the walls. That pass is used to build the home plan.'**
  String get heatmapTutorialStep3;

  /// Label for heatmapTutorialStep4
  ///
  /// In en, this message translates to:
  /// **'Finish and open the result. The screen will then show the plan, signal, and weak zones together.'**
  String get heatmapTutorialStep4;

  /// Dismiss tutorial button
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// Speed test history section header
  ///
  /// In en, this message translates to:
  /// **'Test history'**
  String get speedTestHistory;

  /// Empty speed test history
  ///
  /// In en, this message translates to:
  /// **'No tests recorded yet. Run your first test above.'**
  String get noSpeedTestHistory;

  /// Vulnerability Lab screen title
  ///
  /// In en, this message translates to:
  /// **'Vulnerability lab'**
  String get vulnLabTitle;

  /// Vulnerability Lab subtitle
  ///
  /// In en, this message translates to:
  /// **'Run security tests against your connected network'**
  String get vulnLabSubtitle;

  /// Button to run all vulnerability tests
  ///
  /// In en, this message translates to:
  /// **'Run all tests'**
  String get vulnLabRunAll;

  /// Shown while vulnerability tests are running
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get vulnLabRunning;

  /// Shown when no network is connected
  ///
  /// In en, this message translates to:
  /// **'Not connected to a Wi-Fi network. Connect first to run tests.'**
  String get vulnLabNoNetwork;

  /// Shown when no vulnerabilities are found
  ///
  /// In en, this message translates to:
  /// **'All tests passed. No vulnerabilities found on this network.'**
  String get vulnLabAllClear;

  /// Count of vulnerabilities found
  ///
  /// In en, this message translates to:
  /// **'{count} issue(s) found'**
  String vulnLabFoundCount(int count);

  /// Button to trust a network baseline
  ///
  /// In en, this message translates to:
  /// **'Trust network'**
  String get trustNetwork;

  /// Button to remove a network from trusted profiles
  ///
  /// In en, this message translates to:
  /// **'Untrust network'**
  String get untrustNetwork;

  /// Badge for a network with an established trusted profile
  ///
  /// In en, this message translates to:
  /// **'Trusted baselines'**
  String get trustedBaselineBadge;

  /// Title for the DNS diagnostic evidence section
  ///
  /// In en, this message translates to:
  /// **'DNS evidence'**
  String get dnsEvidenceTitle;

  /// Dns protocol
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get dnsProtocol;

  /// Dns ssec
  ///
  /// In en, this message translates to:
  /// **'DNSSEC'**
  String get dnsSsec;

  /// Label for DNS-over-HTTPS transport
  ///
  /// In en, this message translates to:
  /// **'DoH'**
  String get dnsDohLabel;

  /// Label for DNS-over-TLS transport
  ///
  /// In en, this message translates to:
  /// **'DoT'**
  String get dnsDotLabel;

  /// Encrypted DNS transport reachable on this network
  ///
  /// In en, this message translates to:
  /// **'Reachable'**
  String get dnsReachable;

  /// Encrypted DNS transport blocked on this network
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get dnsBlocked;

  /// Warning shown when both DoH and DoT are unreachable
  ///
  /// In en, this message translates to:
  /// **'This network blocks encrypted DNS — your lookups travel in plain text.'**
  String get dnsEncryptedBlocked;

  /// Dns info hijacking title
  ///
  /// In en, this message translates to:
  /// **'DNS hijacking'**
  String get dnsInfoHijackingTitle;

  /// Dns info hijacking desc
  ///
  /// In en, this message translates to:
  /// **'When your network provider or a malicious actor redirects your DNS queries to rogue servers. This allows them to monitor your activity or block certain websites.'**
  String get dnsInfoHijackingDesc;

  /// Dns info leak title
  ///
  /// In en, this message translates to:
  /// **'DNS leak'**
  String get dnsInfoLeakTitle;

  /// Dns info leak desc
  ///
  /// In en, this message translates to:
  /// **'Even when using a VPN, your queries might bypass the secure tunnel and go to your ISP\'s servers. This \'leaks\' your browsing history to the network provider.'**
  String get dnsInfoLeakDesc;

  /// Dns info encrypted title
  ///
  /// In en, this message translates to:
  /// **'Encrypted DNS (DoH/DoT)'**
  String get dnsInfoEncryptedTitle;

  /// Dns info encrypted desc
  ///
  /// In en, this message translates to:
  /// **'DNS over HTTPS (DoH) and DNS over TLS (DoT) wrap your queries in an encrypted layer. This makes your requests unreadable to local snoopers and network admins.'**
  String get dnsInfoEncryptedDesc;

  /// Dns info dnssec title
  ///
  /// In en, this message translates to:
  /// **'DNSSEC'**
  String get dnsInfoDnssecTitle;

  /// Dns info dnssec desc
  ///
  /// In en, this message translates to:
  /// **'DNS Security Extensions add cryptographic signatures to your queries. This prevents \'spoofing\' where a server sends you fake IP addresses for legitimate sites.'**
  String get dnsInfoDnssecDesc;

  /// Dns info latency title
  ///
  /// In en, this message translates to:
  /// **'DNS latency (RTT)'**
  String get dnsInfoLatencyTitle;

  /// Dns info latency desc
  ///
  /// In en, this message translates to:
  /// **'Round Trip Time (RTT) measures how long it takes for a query to travel to the server and back. Lower latency means faster web browsing and better performance.'**
  String get dnsInfoLatencyDesc;

  /// Dns info resolver drift title
  ///
  /// In en, this message translates to:
  /// **'DNS resolver drift'**
  String get dnsInfoResolverDriftTitle;

  /// Dns info resolver drift desc
  ///
  /// In en, this message translates to:
  /// **'Detected when your DNS requests are being handled by different providers than configured, possibly due to transparent proxying or routing changes.'**
  String get dnsInfoResolverDriftDesc;

  /// Net info ssid title
  ///
  /// In en, this message translates to:
  /// **'SSID (service set identifier)'**
  String get netInfoSsidTitle;

  /// Net info ssid desc
  ///
  /// In en, this message translates to:
  /// **'The public name of your Wi-Fi network. While common, it can be spoofed by attackers to lure you into connecting to a rogue access point.'**
  String get netInfoSsidDesc;

  /// Net info bssid title
  ///
  /// In en, this message translates to:
  /// **'BSSID (basic service set ID)'**
  String get netInfoBssidTitle;

  /// Net info bssid desc
  ///
  /// In en, this message translates to:
  /// **'The unique hardware address (MAC) of the wireless router. Useful for verifying that you are connected to the legitimate hardware and not a software clone.'**
  String get netInfoBssidDesc;

  /// Net info gateway title
  ///
  /// In en, this message translates to:
  /// **'Default gateway'**
  String get netInfoGatewayTitle;

  /// Net info gateway desc
  ///
  /// In en, this message translates to:
  /// **'The local IP address of your router. All your traffic passes through this point. If this changes unexpectedly, it could indicate a Man-in-the-Middle attack.'**
  String get netInfoGatewayDesc;

  /// Dns ready status
  ///
  /// In en, this message translates to:
  /// **'Ready for assessment'**
  String get dnsReadyStatus;

  /// Dns idle description
  ///
  /// In en, this message translates to:
  /// **'Run a scan to verify DNS integrity and performance.'**
  String get dnsIdleDescription;

  /// Title for network security info
  ///
  /// In en, this message translates to:
  /// **'Network security module'**
  String get netSecInfoTitle;

  /// Description for network security info
  ///
  /// In en, this message translates to:
  /// **'Monitors the integrity of connected networks, detects rogue access points, and manages your trusted Wi-Fi profiles to protect against Evil Twin attacks.'**
  String get netSecInfoDesc;

  /// Operations Hub subtitle for the Spectrum Optimization card
  ///
  /// In en, this message translates to:
  /// **'Channel rating · interference'**
  String get spectrumOptimizationOpsSubtitle;

  /// Title of the about-spectrum expandable info panel
  ///
  /// In en, this message translates to:
  /// **'What is Spectrum Optimization?'**
  String get aboutSpectrumTitle;

  /// Header for the 'What is it' subsection
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get aboutSpectrumWhatHeader;

  /// Body for 'What is it' subsection
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi devices communicate over slices of the radio spectrum called channels. The 2.4 GHz band has only 3 truly non-overlapping channels (1, 6, 11) and is the most crowded. The 5 GHz band has many more channels and less interference. The newest 6 GHz band (Wi-Fi 6E/7) is almost empty in most homes.'**
  String get aboutSpectrumWhatBody;

  /// Header for the 'What it does' subsection
  ///
  /// In en, this message translates to:
  /// **'What is it for?'**
  String get aboutSpectrumWhyHeader;

  /// Body for 'What it does' subsection
  ///
  /// In en, this message translates to:
  /// **'When many networks share the same channel, they take turns talking, which slows everything down (Co-channel Interference). On 2.4 GHz, even nearby channels overlap and create static (Adjacent Channel Interference). Picking a quiet channel directly improves speed, latency and connection stability.'**
  String get aboutSpectrumWhyBody;

  /// Header for the 'How' subsection
  ///
  /// In en, this message translates to:
  /// **'How does it work?'**
  String get aboutSpectrumHowHeader;

  /// Body for 'How' subsection
  ///
  /// In en, this message translates to:
  /// **'This screen scans every Wi-Fi network within range, then scores each channel from 0 to 10 based on the number of competing networks, their signal strength and any overlap with neighbors. Pick a channel marked green (≥8): it is the least crowded right now. The History tab shows whether that channel stays clear over time.'**
  String get aboutSpectrumHowBody;

  /// Header above the per-band spectrum bar chart
  ///
  /// In en, this message translates to:
  /// **'Channel spectrum'**
  String get bandSpectrumTitle;

  /// Title of the Channel Spectrum info sheet
  ///
  /// In en, this message translates to:
  /// **'Channel spectrum'**
  String get bandSpectrumInfoTitle;

  /// Body of the Channel Spectrum info sheet
  ///
  /// In en, this message translates to:
  /// **'Each bar is one channel. Taller and greener bars are quieter; shorter red bars are crowded. Tap a bar to see the score (0-10). The score drops by 2 for every Wi-Fi network sharing the channel (Co-channel Interference) and by smaller amounts for networks on neighboring 2.4 GHz channels (Adjacent Channel Interference). Strong nearby networks penalise more than weak distant ones.'**
  String get bandSpectrumInfoBody;

  /// Title of the recommendation info sheet
  ///
  /// In en, this message translates to:
  /// **'How is the Recommendation Made?'**
  String get recommendationInfoTitle;

  /// Body of the recommendation info sheet
  ///
  /// In en, this message translates to:
  /// **'We start every channel at 10 points, then subtract for each interfering network. Co-channel networks take 2 points each (×signal strength). Adjacent 2.4 GHz networks take 0.2-1.5 points based on distance. DFS channels lose 0.5 points (radar-shared). The channel with the highest remaining score wins. If two channels tie, the lower-numbered one is preferred.'**
  String get recommendationInfoBody;

  /// Title of the consistent best channel info sheet
  ///
  /// In en, this message translates to:
  /// **'Consistent best channel'**
  String get consistentChannelInfoTitle;

  /// Body of the consistent best channel info sheet
  ///
  /// In en, this message translates to:
  /// **'A snapshot can be misleading: a quiet channel right now may get crowded later. We average all your past scans on each channel and surface the one that consistently scores highest. If this differs from the current snapshot, the historically stable channel is often the safer long-term choice.'**
  String get consistentChannelInfoBody;

  /// Short DFS badge label shown next to channel tiles
  ///
  /// In en, this message translates to:
  /// **'DFS'**
  String get dfsBadgeLabel;

  /// Tooltip explaining DFS badge
  ///
  /// In en, this message translates to:
  /// **'DFS — shared with weather/military radar; your router may briefly switch off this channel'**
  String get dfsBadgeTooltip;

  /// Title of the DFS info sheet
  ///
  /// In en, this message translates to:
  /// **'What is DFS?'**
  String get dfsInfoTitle;

  /// Body of the DFS info sheet
  ///
  /// In en, this message translates to:
  /// **'DFS (Dynamic Frequency Selection) channels in the 5 GHz band (52-64 and 100-144) are legally shared with weather and military radar. Wi-Fi must give priority to those radars: if the router detects a radar pulse, it has to leave the channel for at least 60 seconds — your devices will briefly disconnect and switch to another channel. DFS channels are usually less crowded (so the score is high), but they can be unreliable near airports, harbors or weather stations. We deduct 0.5 points from the score to reflect that risk. Use them if you have no nearby radar source; avoid them otherwise.'**
  String get dfsInfoBody;

  /// Title of the router admin guide section
  ///
  /// In en, this message translates to:
  /// **'How do I change my Wi-Fi channel?'**
  String get howToChangeChannelTitle;

  /// Subtitle of the router admin guide section
  ///
  /// In en, this message translates to:
  /// **'Step-by-step guide for your router'**
  String get howToChangeChannelSubtitle;

  /// Connected SSID label in router guide
  ///
  /// In en, this message translates to:
  /// **'Connected to'**
  String get guideConnectedTo;

  /// Router vendor label
  ///
  /// In en, this message translates to:
  /// **'Router brand'**
  String get guideRouterVendor;

  /// Shown when vendor cannot be identified
  ///
  /// In en, this message translates to:
  /// **'Unknown — generic guide shown'**
  String get guideRouterUnknown;

  /// Router guide step 1 header
  ///
  /// In en, this message translates to:
  /// **'Step 1 · Open the admin panel'**
  String get guideStep1;

  /// Router guide step 1 body
  ///
  /// In en, this message translates to:
  /// **'Tap OPEN below — it launches your default browser at the router\'s admin page. (Or copy the address and paste it manually if you prefer.) You must be on this Wi-Fi for the address to work; mobile data alone won\'t reach it.'**
  String get guideStep1Body;

  /// Open URL in browser button label
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get guideOpenInBrowser;

  /// Shown when url_launcher fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser automatically — copy the address and paste it manually.'**
  String get guideOpenFailedMessage;

  /// Header for credentials sub-section
  ///
  /// In en, this message translates to:
  /// **'Username & password'**
  String get guideCredentialsHeader;

  /// Detailed credentials body
  ///
  /// In en, this message translates to:
  /// **'When the admin page asks you to sign in:\n\n1. Look at the bottom or back of your router — there\'s usually a sticker with the default Wi-Fi password AND the admin login. The admin login is labeled \"Admin password\", \"Web password\", \"Modem password\" or \"Yönetim şifresi\". This is NOT the same as the Wi-Fi password.\n\n2. If your router has no sticker, try these factory defaults:\n   • admin / admin\n   • admin / password\n   • admin / 1234\n   • root / admin\n   • Username empty / password admin\n\n3. If your ISP installed the router (Türk Telekom, TurkNet, Vodafone, Superonline, etc.), the admin password is often the last 6-8 characters of the device serial number, also on the sticker. Many ISPs ship a unique password printed only on the sticker.\n\n4. If nothing works: someone has changed the password before. You can press and hold the RESET pin on the back of the router for 10-15 seconds to restore factory defaults — but this also wipes your Wi-Fi name and password, so you\'ll have to set them up again.\n\n5. Some modern routers replace the web admin with a phone app (e.g. TP-Link Tether, ASUS Router, Mi WiFi, Huawei AI Life). If the web page redirects you to install an app, install it and continue from there.'**
  String get guideCredentialsBody;

  /// Copy button label
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get guideCopyAddress;

  /// Snack message after copying admin address
  ///
  /// In en, this message translates to:
  /// **'Address copied — open it in your browser'**
  String get guideAddressCopied;

  /// Router guide step 2 header
  ///
  /// In en, this message translates to:
  /// **'Step 2 · Find the Wi-Fi / Wireless menu'**
  String get guideStep2;

  /// Router guide step 2 body
  ///
  /// In en, this message translates to:
  /// **'After signing in, look for a menu called Wi-Fi, Wireless or Network Settings. Routers from different brands name it differently — the path below is for your router brand:'**
  String get guideStep2Body;

  /// Router guide step 3 header
  ///
  /// In en, this message translates to:
  /// **'Step 3 · Set the channel and apply'**
  String get guideStep3;

  /// Router guide step 3 body
  ///
  /// In en, this message translates to:
  /// **'Find the Channel option (often labeled Channel, Kanal or Wireless Channel). Change Auto to the recommended channel from the previous screen. If your router shows a separate option for 2.4 GHz and 5 GHz, set each band to its own recommended channel. Click Save / Apply. The router will briefly restart its Wi-Fi.'**
  String get guideStep3Body;

  /// Header for the menu path list
  ///
  /// In en, this message translates to:
  /// **'Menu path'**
  String get guideMenuPathLabel;

  /// Fallback menu path
  ///
  /// In en, this message translates to:
  /// **'Wireless / Wi-Fi → Basic / Advanced Settings → Channel'**
  String get guideGenericMenuPath;

  /// Channel width section header
  ///
  /// In en, this message translates to:
  /// **'Channel width — 20 / 40 / 80 / 160 MHz'**
  String get channelWidthHeader;

  /// Channel width explanation body
  ///
  /// In en, this message translates to:
  /// **'Channel width is like the number of lanes on a highway:\n• 20 MHz = 1 lane. Slow but resilient to traffic. Best for crowded 2.4 GHz.\n• 40 MHz = 2 lanes. Twice the throughput, but overlaps more neighbors.\n• 80 MHz = 4 lanes. Fast — only available on 5 GHz/6 GHz.\n• 160 MHz = 8 lanes. Maximum speed, but uses half the 5 GHz band; only worth it if no neighbors are around.\n\nRule of thumb: 20 MHz on 2.4 GHz; 80 MHz on 5 GHz; 160 MHz on 6 GHz if available.'**
  String get channelWidthBody;

  /// Safety/risk section header
  ///
  /// In en, this message translates to:
  /// **'Is it safe to change the channel?'**
  String get guideRisksHeader;

  /// Safety/risk section body
  ///
  /// In en, this message translates to:
  /// **'Yes — completely safe. Changing the channel has no security or performance side-effects beyond a 5-10 second pause while the router restarts the radio. Your network name (SSID), password, port-forwarding rules, parental controls and every other setting stay exactly the same. Connected devices reconnect automatically. If anything seems worse afterwards, you can return to Auto in the same menu and the router will pick a channel itself.'**
  String get guideRisksBody;

  /// Shown when no Wi-Fi is connected
  ///
  /// In en, this message translates to:
  /// **'Not connected to a Wi-Fi network — connect first to see your router\'s admin address and a tailored guide.'**
  String get guideNoConnection;

  /// Badge label for the currently used channel
  ///
  /// In en, this message translates to:
  /// **'On now'**
  String get currentChannelLabel;

  /// Banner text — current channel
  ///
  /// In en, this message translates to:
  /// **'Currently on {channel}'**
  String currentChannelBannerYouAreOn(String channel);

  /// Banner suggestion when current and recommended differ
  ///
  /// In en, this message translates to:
  /// **'Switch to {channel} for +{delta} points'**
  String currentChannelBannerSwitchTo(String channel, String delta);

  /// Banner when current = recommended
  ///
  /// In en, this message translates to:
  /// **'You\'re already on the recommended channel'**
  String get currentChannelBannerOptimal;

  /// Header for the spectrum analyzer overlap chart
  ///
  /// In en, this message translates to:
  /// **'Network overlap'**
  String get spectrumOverlapTitle;

  /// Info sheet title
  ///
  /// In en, this message translates to:
  /// **'Network overlap'**
  String get spectrumOverlapInfoTitle;

  /// Info body
  ///
  /// In en, this message translates to:
  /// **'Each colored shape is a Wi-Fi network. The position on the X-axis is its centre frequency, the width matches the channel width (20/40/80/160 MHz) and the height shows signal strength (top = strong, bottom = weak). Where shapes overlap, those networks share the same airtime and slow each other down. Look for a vertical slice with no shapes (or only weak ones at the bottom) — that\'s a quiet channel. Tap a shape to identify the network.'**
  String get spectrumOverlapInfoBody;

  /// Shown when no networks to draw
  ///
  /// In en, this message translates to:
  /// **'No networks visible on this band'**
  String get spectrumOverlapEmptyHint;

  /// Header when expanding a channel tile
  ///
  /// In en, this message translates to:
  /// **'Networks on this channel'**
  String get channelDrilldownHeader;

  /// Empty drill-down
  ///
  /// In en, this message translates to:
  /// **'No networks broadcasting here'**
  String get channelDrilldownEmpty;

  /// Placeholder for empty SSID
  ///
  /// In en, this message translates to:
  /// **'<hidden network>'**
  String get hiddenSsidPlaceholder;

  /// Label for scanComparisonImproved
  ///
  /// In en, this message translates to:
  /// **'{delta} pts vs last scan (improved)'**
  String scanComparisonImproved(String delta);

  /// Label for scanComparisonWorsened
  ///
  /// In en, this message translates to:
  /// **'{delta} pts vs last scan (worsened)'**
  String scanComparisonWorsened(String delta);

  /// Label for scanComparisonStable
  ///
  /// In en, this message translates to:
  /// **'Stable since last scan'**
  String get scanComparisonStable;

  /// Country selector header
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get countryAllowlistHeader;

  /// Badge for region-illegal channels
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get channelIllegalBadge;

  /// Tooltip for illegal channel
  ///
  /// In en, this message translates to:
  /// **'This channel is not legal for Wi-Fi use in the selected region.'**
  String get channelIllegalTooltip;

  /// Label for regionUS
  ///
  /// In en, this message translates to:
  /// **'United States'**
  String get regionUS;

  /// Label for regionEU
  ///
  /// In en, this message translates to:
  /// **'Europe / Türkiye'**
  String get regionEU;

  /// Label for regionJP
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get regionJP;

  /// Label for regionWorld
  ///
  /// In en, this message translates to:
  /// **'World (most permissive)'**
  String get regionWorld;

  /// Hour-of-day heatmap title
  ///
  /// In en, this message translates to:
  /// **'Best channel by hour of day'**
  String get hourlyHeatmapTitle;

  /// Insufficient hour-of-day data
  ///
  /// In en, this message translates to:
  /// **'Need more history. Open this screen at different times of day to build the pattern.'**
  String get hourlyHeatmapInsufficient;

  /// AFC info sheet
  ///
  /// In en, this message translates to:
  /// **'6 GHz power classes (AFC)'**
  String get afcInfoTitle;

  /// Label for afcInfoBody
  ///
  /// In en, this message translates to:
  /// **'6 GHz Wi-Fi is divided into three power classes:\n\n• LPI (Low Power Indoor) — Default for home routers. Up to 30 dBm EIRP, only legal indoors. No location coordination needed.\n\n• Standard Power (SP) — Outdoor + high-power indoor. Up to 36 dBm. Requires AFC (Automated Frequency Coordination): the router contacts an FCC/regulator database, supplies its GPS location, and is told which channels are free of incumbent users (satellite uplinks, fixed microwave links).\n\n• VLP (Very Low Power) — Mobile/portable use, up to 14 dBm. No coordination needed but very short range; mainly for AR/VR headsets and laptops.\n\nMost home networks see only LPI; if you spot a 6 GHz AP outdoors with strong signal, it likely runs SP and was AFC-coordinated.'**
  String get afcInfoBody;

  /// Label for advancedTopicsHeader
  ///
  /// In en, this message translates to:
  /// **'Advanced topics'**
  String get advancedTopicsHeader;

  /// Label for advancedMeshTitle
  ///
  /// In en, this message translates to:
  /// **'Mesh & roaming'**
  String get advancedMeshTitle;

  /// Label for advancedMeshBody
  ///
  /// In en, this message translates to:
  /// **'In a mesh network (e.g. Google Nest, Eero, TP-Link Deco) you don\'t pick the channel manually — the controller picks one per node and re-balances when neighbours change. Some controllers expose a per-node channel override, but auto-mode is usually best because the system can detect interference between mesh nodes themselves. If you must override, set the front-haul (client-facing) radio of the main node to the recommended channel and let the back-haul (node-to-node) radio stay on auto.'**
  String get advancedMeshBody;

  /// Label for advancedBandSteeringTitle
  ///
  /// In en, this message translates to:
  /// **'Band steering & one SSID vs two'**
  String get advancedBandSteeringTitle;

  /// Label for advancedBandSteeringBody
  ///
  /// In en, this message translates to:
  /// **'Modern routers offer band-steering: one SSID for both 2.4 GHz and 5 GHz, with the router pushing capable devices to 5 GHz. Pros: simple, devices roam automatically. Cons: some IoT devices (smart plugs, cameras) can only see 2.4 GHz and may fail to connect when the router hides it during steering. Workaround: split the SSIDs (e.g. \"MyHome\" on 5 GHz, \"MyHome-IoT\" on 2.4 GHz) for IoT setup and merge later if you wish.'**
  String get advancedBandSteeringBody;

  /// Label for advancedWmmTitle
  ///
  /// In en, this message translates to:
  /// **'WMM / QoS'**
  String get advancedWmmTitle;

  /// Label for advancedWmmBody
  ///
  /// In en, this message translates to:
  /// **'WMM (Wi-Fi Multimedia) prioritises traffic into 4 categories: voice, video, best-effort, background. It\'s required for Wi-Fi 4+ certification and should always stay enabled. Disabling it caps your throughput at 802.11g speeds (~54 Mbps). The Channel choice doesn\'t affect WMM, but a clean channel improves all 4 categories simultaneously.'**
  String get advancedWmmBody;

  /// Shown next to recommended-channel banner when channel is DFS
  ///
  /// In en, this message translates to:
  /// **'⚠ DFS channel: when your router moves here it must listen silently for 60 seconds before broadcasting (Channel Availability Check). Wi-Fi will be temporarily unavailable during that window.'**
  String get dfsCacWarning;

  /// Label for densityTrendStable
  ///
  /// In en, this message translates to:
  /// **'Stable density'**
  String get densityTrendStable;

  /// Label for densityTrendVolatile
  ///
  /// In en, this message translates to:
  /// **'Volatile area · density swings {delta} APs in last hour'**
  String densityTrendVolatile(String delta);

  /// Header above the cross-band router cards
  ///
  /// In en, this message translates to:
  /// **'Nearby routers (dual-band)'**
  String get routerGroupsHeader;

  /// Info body for the router groups section
  ///
  /// In en, this message translates to:
  /// **'When the same router broadcasts the same SSID on more than one band (e.g. 2.4 GHz CH 6 and 5 GHz CH 36), we group them here so you can compare both radios side by side. Tap a band chip to jump to it.'**
  String get routerGroupsInfoBody;

  /// Label for crossBandSiblingHint
  ///
  /// In en, this message translates to:
  /// **'Same router on {band} CH {channel} · {rating}/10'**
  String crossBandSiblingHint(String band, String channel, String rating);

  /// Tag for the vertical guide line in the spectrum analyzer pointing at the user's own router
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get connectedChannelGuideLabel;

  /// Tooltip for unstable channel badge
  ///
  /// In en, this message translates to:
  /// **'This channel\'s quality has fluctuated by more than 1.5 points across the last sessions'**
  String get unstableChannelTooltip;

  /// Title of the heatmap info sheet
  ///
  /// In en, this message translates to:
  /// **'What is the Heatmap?'**
  String get historyHeatmapInfoTitle;

  /// Body of the heatmap info sheet
  ///
  /// In en, this message translates to:
  /// **'Each row is a channel and each column is a moment in time when you ran a scan. The cell colour is the channel score at that moment: red (poor) → yellow (ok) → green (excellent). Empty cells mean the channel was not visible in that scan. Look for solid green rows — those are channels that stay clean over time.'**
  String get historyHeatmapInfoBody;

  /// Title of the confirmation dialog when clearing channel rating history
  ///
  /// In en, this message translates to:
  /// **'Clear channel history'**
  String get clearChannelHistoryTitle;

  /// Body of the confirmation dialog when clearing channel rating history
  ///
  /// In en, this message translates to:
  /// **'Delete all channel rating records? This cannot be undone.'**
  String get clearChannelHistoryConfirmBody;

  /// Label for the destructive confirm button when clearing channel rating history
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get deleteAllLabel;

  /// Badge shown on a channel tile when the user's connected router exposes another radio on this band (the user is not actually using this radio right now)
  ///
  /// In en, this message translates to:
  /// **'Dual band'**
  String get dualBandSiblingLabel;

  /// Banner copy on a band tab when the user is connected to a different band of the same router. {band} is e.g. '2.4 GHz', {channel} is e.g. 'CH 6 · 8.2/10'.
  ///
  /// In en, this message translates to:
  /// **'Your router\'s {band} radio: {channel}'**
  String dualBandSiblingBanner(String band, String channel);

  /// Confirmation button label that closes an info bottom sheet (Topology legend)
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get acknowledgedLabel;

  /// Label for speedDoctorTitle
  ///
  /// In en, this message translates to:
  /// **'Speed Doctor'**
  String get speedDoctorTitle;

  /// Speed Doctor subtitle
  ///
  /// In en, this message translates to:
  /// **'Why is the internet slow?'**
  String get speedDoctorTagline;

  /// Evil-twin detail page title
  ///
  /// In en, this message translates to:
  /// **'Evil Twin detail'**
  String get evilTwinDetailTitle;

  /// Ping Stabilizer feature title
  ///
  /// In en, this message translates to:
  /// **'Ping stabilizer'**
  String get pingStabilizerTitle;

  /// Operations Hub subtitle for Ping Stabilizer
  ///
  /// In en, this message translates to:
  /// **'On-device latency tunnel'**
  String get pingStabilizerSubtitle;

  /// Hint shown on the inactive Ping Stabilizer toggle card
  ///
  /// In en, this message translates to:
  /// **'Tap to stabilize'**
  String get pingStabilizerToggleHint;

  /// Drawer entry label for Ping Stabilizer
  ///
  /// In en, this message translates to:
  /// **'Ping stabilizer'**
  String get pingStabilizerDrawerLabel;

  /// Button label to finish onboarding.
  ///
  /// In en, this message translates to:
  /// **'Start scanning'**
  String get onboardingStartScanning;

  /// Button label for next slide.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Welcome title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Torcav'**
  String get onboardingWelcomeTitle;

  /// Welcome body text.
  ///
  /// In en, this message translates to:
  /// **'A cyberpunk Wi-Fi analyzer that helps you understand your wireless environment, find the best channel, and detect security threats.'**
  String get onboardingWelcomeBody;

  /// Location permission title.
  ///
  /// In en, this message translates to:
  /// **'Location permission'**
  String get onboardingLocationTitle;

  /// Location permission explanation.
  ///
  /// In en, this message translates to:
  /// **'Android requires Location permission to scan for Wi-Fi networks. To show signal heatmaps, we also use activity sensors. All data stays on your device and is never uploaded. Your location is only used to read nearby Wi-Fi signals.'**
  String get onboardingLocationBody;

  /// Button to request location permission in onboarding.
  ///
  /// In en, this message translates to:
  /// **'Enable location'**
  String get onboardingLocationEnable;

  /// Badge showing location permission has been granted.
  ///
  /// In en, this message translates to:
  /// **'Location permission granted'**
  String get onboardingLocationGranted;

  /// Hint shown when start scan button is disabled on final onboarding slide.
  ///
  /// In en, this message translates to:
  /// **'Please accept all terms above to continue'**
  String get onboardingAcceptAllHint;

  /// Onboarding notifications page key: onboardingNotificationsTitle
  ///
  /// In en, this message translates to:
  /// **'Security alerts'**
  String get onboardingNotificationsTitle;

  /// Onboarding notifications page key: onboardingNotificationsBody
  ///
  /// In en, this message translates to:
  /// **'Get notified the moment Torcav detects a security event on your network — evil-twin access points, open ports, DNS hijacking. All notifications are generated on-device; nothing is sent to a server.'**
  String get onboardingNotificationsBody;

  /// Onboarding notifications page key: onboardingNotificationsEnable
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get onboardingNotificationsEnable;

  /// Onboarding notifications page key: onboardingNotificationsSkip
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardingNotificationsSkip;

  /// Tour section title.
  ///
  /// In en, this message translates to:
  /// **'Three tabs'**
  String get onboardingTourTitle;

  /// Dashboard label in tour.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get onboardingTourDashboardLabel;

  /// Dashboard description in tour.
  ///
  /// In en, this message translates to:
  /// **'Is your connection OK — and what to do if not'**
  String get onboardingTourDashboardDesc;

  /// Discovery label in tour.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get onboardingTourDiscoveryLabel;

  /// Discovery description in tour.
  ///
  /// In en, this message translates to:
  /// **'Who\'s on your network; share Wi-Fi with guests'**
  String get onboardingTourDiscoveryDesc;

  /// Operations label in tour.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get onboardingTourOperationsLabel;

  /// Operations description in tour.
  ///
  /// In en, this message translates to:
  /// **'Speed test, coverage, security and expert tools'**
  String get onboardingTourOperationsDesc;

  /// Network context question.
  ///
  /// In en, this message translates to:
  /// **'Where will you use Torcav?'**
  String get onboardingContextTitle;

  /// Context explanation.
  ///
  /// In en, this message translates to:
  /// **'This shapes how strict the security score is when we can\'t tell on our own. You can change it any time, and it can be overridden per network later.'**
  String get onboardingContextBody;

  /// Home context title.
  ///
  /// In en, this message translates to:
  /// **'Mostly my own home / office'**
  String get onboardingContextHomeTitle;

  /// Home context description.
  ///
  /// In en, this message translates to:
  /// **'Strict scoring. Any unexpected change in encryption or new devices on the LAN gets flagged loudly.'**
  String get onboardingContextHomeBody;

  /// Public context title.
  ///
  /// In en, this message translates to:
  /// **'Mostly cafés / hotels / airports'**
  String get onboardingContextPublicTitle;

  /// Public context description.
  ///
  /// In en, this message translates to:
  /// **'Relaxed scoring on encryption (these networks are often open) but heightened sensitivity to lure SSIDs and evil-twin patterns. Active LAN scanning is suppressed by default.'**
  String get onboardingContextPublicBody;

  /// Guest context title.
  ///
  /// In en, this message translates to:
  /// **'Mostly guest / shared networks'**
  String get onboardingContextGuestTitle;

  /// Guest context description.
  ///
  /// In en, this message translates to:
  /// **'Same Wi-Fi as friends, family, or coworkers. Drift is expected; we don\'t alert on every new device.'**
  String get onboardingContextGuestBody;

  /// Unknown context title.
  ///
  /// In en, this message translates to:
  /// **'Not sure yet'**
  String get onboardingContextUnknownTitle;

  /// Unknown context description.
  ///
  /// In en, this message translates to:
  /// **'No strong default. We\'ll guess from each network\'s fingerprint and let you correct it.'**
  String get onboardingContextUnknownBody;

  /// Completion title.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get onboardingDoneTitle;

  /// Completion body text.
  ///
  /// In en, this message translates to:
  /// **'Torcav is a privacy-first network assistant. It provides safe network diagnostics and hardening tools for networks you own or are authorized to assess. No data is collected or transmitted externally.'**
  String get onboardingDoneBody;

  /// Acceptance prefix.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the '**
  String get onboardingAcceptPrefix;

  /// TOS link text.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get onboardingTosLink;

  /// Acceptance separator.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get onboardingAcceptAnd;

  /// Privacy link text.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get onboardingPrivacyLink;

  /// Acceptance suffix.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get onboardingAcceptSuffix;

  /// Permission confirmation checkbox.
  ///
  /// In en, this message translates to:
  /// **'I confirm I have permission to scan the networks I will analyze.'**
  String get onboardingConfirmPermission;

  /// Age confirmation checkbox.
  ///
  /// In en, this message translates to:
  /// **'I confirm I am 13 years of age or older.'**
  String get onboardingConfirmAge;

  /// The application name.
  ///
  /// In en, this message translates to:
  /// **'Torcav'**
  String get appTitle;

  /// SSID label.
  ///
  /// In en, this message translates to:
  /// **'SSID'**
  String get ssidLabel;

  /// Empty state for security findings.
  ///
  /// In en, this message translates to:
  /// **'No security findings detected.'**
  String get noSecurityFindings;

  /// Button to reset network context.
  ///
  /// In en, this message translates to:
  /// **'Reset to inferred'**
  String get resetToInferred;

  /// Question on the speed doctor tile.
  ///
  /// In en, this message translates to:
  /// **'Is internet slow?'**
  String get internetSlowQuestion;

  /// Title for the security alerts sheet.
  ///
  /// In en, this message translates to:
  /// **'Security alerts'**
  String get securityAlertsTitle;

  /// Button to mark all alerts as read.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// Button to clear all alerts.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// Information about event retention.
  ///
  /// In en, this message translates to:
  /// **'Events are retained for 30 days. Swipe left to dismiss.'**
  String get eventsRetentionInfo;

  /// Text shown when there are no alerts.
  ///
  /// In en, this message translates to:
  /// **'All systems clear'**
  String get allSystemsClear;

  /// Note about heuristic detection accuracy.
  ///
  /// In en, this message translates to:
  /// **'Heuristic detection — not a confirmed attack. False positives may occur in congested environments.'**
  String get heuristicDetectionNote;

  /// Button to mark a single alert as read.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// Security event type: Rogue AP.
  ///
  /// In en, this message translates to:
  /// **'Rogue AP'**
  String get eventTypeRogueAp;

  /// Security event type: Evil Twin.
  ///
  /// In en, this message translates to:
  /// **'Evil Twin'**
  String get eventTypeEvilTwin;

  /// Security event type: Deauth Attack.
  ///
  /// In en, this message translates to:
  /// **'Deauth attack'**
  String get eventTypeDeauthAttack;

  /// Security event type: Encryption Weakened.
  ///
  /// In en, this message translates to:
  /// **'Encryption weakened'**
  String get eventTypeEncryptionWeakened;

  /// Security event type: Deauth Burst.
  ///
  /// In en, this message translates to:
  /// **'Deauth Burst'**
  String get eventTypeDeauthBurst;

  /// Security event type: Captive Portal.
  ///
  /// In en, this message translates to:
  /// **'Captive Portal'**
  String get eventTypeCaptivePortal;

  /// Security event type: Unsupported.
  ///
  /// In en, this message translates to:
  /// **'Unsupported'**
  String get eventTypeUnsupported;

  /// Security event type: Arp Spoofing.
  ///
  /// In en, this message translates to:
  /// **'ARP spoofing'**
  String get eventTypeArpSpoofing;

  /// Security event type: Dns Hijacking.
  ///
  /// In en, this message translates to:
  /// **'DNS hijacking'**
  String get eventTypeDnsHijacking;

  /// Message shown when deep scan is skipped for safety.
  ///
  /// In en, this message translates to:
  /// **'Deep scan suppressed — connected to a {context} network. Disable the safety guard in Settings to override.'**
  String deepScanSuppressed(String context);

  /// Error message when security scan fails.
  ///
  /// In en, this message translates to:
  /// **'Security assessment failed'**
  String get securityAssessmentFailed;

  /// Button to retry security scan.
  ///
  /// In en, this message translates to:
  /// **'Retry analytics'**
  String get retryAnalytics;

  /// Label for public network context.
  ///
  /// In en, this message translates to:
  /// **'public'**
  String get publicContextLabel;

  /// Label for guest network context.
  ///
  /// In en, this message translates to:
  /// **'guest'**
  String get guestContextLabel;

  /// Title for clear scan history dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear scan history'**
  String get clearScanHistoryTitle;

  /// Body for clear scan history dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete all LAN scan records? This cannot be undone.'**
  String get clearScanHistoryBody;

  /// Cancel button label.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelLabel;

  /// Title for network audit consent dialog.
  ///
  /// In en, this message translates to:
  /// **'Network audit consent'**
  String get networkAuditConsentTitle;

  /// Description for network audit consent dialog.
  ///
  /// In en, this message translates to:
  /// **'Active network scanning generates traffic to identify devices and services. This may be flagged by network security systems.'**
  String get networkAuditConsentDesc;

  /// Consent point: scan nodes.
  ///
  /// In en, this message translates to:
  /// **'Scan local network for active nodes'**
  String get consentScanNodes;

  /// Consent point: fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint open services and OS'**
  String get consentFingerprint;

  /// Consent point: identify vulnerabilities.
  ///
  /// In en, this message translates to:
  /// **'Identify potential vulnerabilities'**
  String get consentIdentifyVulns;

  /// Consent point: confirm authorization.
  ///
  /// In en, this message translates to:
  /// **'Confirm you have authorization for this network'**
  String get consentConfirmAuth;

  /// Action label for consent dialog.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get iUnderstand;

  /// Warning for iOS users about LAN scan limitations.
  ///
  /// In en, this message translates to:
  /// **'iOS: LAN discovery is limited. mDNS browsing and ARP table access may be restricted by the OS.'**
  String get iosLanDiscoveryLimited;

  /// Warning for Android users about LAN vendor detection limitations.
  ///
  /// In en, this message translates to:
  /// **'Android limits LAN MAC access. Vendor names may only appear for the router/gateway; other devices are identified by IP, hostname and services when available.'**
  String get androidLanVendorLimited;

  /// Node inspector hint when Android cannot expose a LAN device MAC/vendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor unavailable: Android does not expose this device\'s LAN MAC address to apps.'**
  String get vendorUnavailableAndroid;

  /// Long description for Speed Doctor.
  ///
  /// In en, this message translates to:
  /// **'Runs signal, channel, speed and DNS probes in ~30 seconds and tells you which link in the chain is the bottleneck.'**
  String get speedDoctorLongDesc;

  /// Button to start speed doctor.
  ///
  /// In en, this message translates to:
  /// **'Start diagnosis'**
  String get startDiagnosis;

  /// Data cost of a diagnosis, estimated from the user's own last measurement.
  ///
  /// In en, this message translates to:
  /// **'This diagnosis uses about {megabytes} MB — based on your last measured speed. Prefer Wi-Fi so it does not come out of a mobile allowance.'**
  String speedDoctorDataCostKnown(int megabytes);

  /// Data cost of a diagnosis before the user has any measurement to base it on.
  ///
  /// In en, this message translates to:
  /// **'This diagnosis runs 10 s of download and 10 s of upload; the data it uses scales with your link speed — about {megabytes} MB on a 100 Mbps connection. Prefer Wi-Fi so it does not come out of a mobile allowance.'**
  String speedDoctorDataCostUnknown(int megabytes);

  /// Evidence section header.
  ///
  /// In en, this message translates to:
  /// **'Evidence'**
  String get evidenceLabel;

  /// Button to rerun diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Run again'**
  String get runAgain;

  /// About section title.
  ///
  /// In en, this message translates to:
  /// **'About speed Doctor'**
  String get aboutSpeedDoctorTitle;

  /// Label for sdAboutWhatTitle
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get sdAboutWhatTitle;

  /// Label for sdAboutWhatBody
  ///
  /// In en, this message translates to:
  /// **'A one-tap diagnostic that finds the likely bottleneck between you and the internet — without you having to compare numbers across separate screens.'**
  String get sdAboutWhatBody;

  /// Label for sdAboutHowTitle
  ///
  /// In en, this message translates to:
  /// **'How does it work?'**
  String get sdAboutHowTitle;

  /// Label for sdAboutHowBody
  ///
  /// In en, this message translates to:
  /// **'Five short probes run end-to-end and the results are compared against published thresholds:'**
  String get sdAboutHowBody;

  /// Label for sdAboutHowBullet1
  ///
  /// In en, this message translates to:
  /// **'Signal — reads RSSI from the connected access point.'**
  String get sdAboutHowBullet1;

  /// Label for sdAboutHowBullet2
  ///
  /// In en, this message translates to:
  /// **'Channel — scores your channel against neighbouring APs.'**
  String get sdAboutHowBullet2;

  /// Label for sdAboutHowBullet3
  ///
  /// In en, this message translates to:
  /// **'Speed — runs a real download/upload test against Cloudflare.'**
  String get sdAboutHowBullet3;

  /// Label for sdAboutHowBullet4
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat — measures latency under load (Waveform A–F).'**
  String get sdAboutHowBullet4;

  /// Label for sdAboutHowBullet5
  ///
  /// In en, this message translates to:
  /// **'DNS — benchmarks public resolvers vs. your current one.'**
  String get sdAboutHowBullet5;

  /// Label for sdAboutCategoriesTitle
  ///
  /// In en, this message translates to:
  /// **'What do the categories mean?'**
  String get sdAboutCategoriesTitle;

  /// Label for sdAboutCategoriesBullet1
  ///
  /// In en, this message translates to:
  /// **'Weak Signal — Wi-Fi link forced into slower modes by distance / walls.'**
  String get sdAboutCategoriesBullet1;

  /// Label for sdAboutCategoriesBullet2
  ///
  /// In en, this message translates to:
  /// **'Crowded Channel — neighbouring APs on the same channel eat your air-time.'**
  String get sdAboutCategoriesBullet2;

  /// Label for sdAboutCategoriesBullet3
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat — latency balloons when the link is fully loaded; calls and games suffer.'**
  String get sdAboutCategoriesBullet3;

  /// Label for sdAboutCategoriesBullet4
  ///
  /// In en, this message translates to:
  /// **'ISP Slow — Wi-Fi is fine but your plan / upstream is the ceiling.'**
  String get sdAboutCategoriesBullet4;

  /// Label for sdAboutCategoriesBullet5
  ///
  /// In en, this message translates to:
  /// **'Slow DNS — page loads feel laggy because name lookups take too long.'**
  String get sdAboutCategoriesBullet5;

  /// Label for sdAboutEstimateTitle
  ///
  /// In en, this message translates to:
  /// **'About the speed-up estimate'**
  String get sdAboutEstimateTitle;

  /// Label for sdAboutEstimateBody
  ///
  /// In en, this message translates to:
  /// **'Each finding shows a conservative projected gain — what you can realistically expect after applying the fix. It is a lower bound, not a guarantee, and it depends on the test conditions.'**
  String get sdAboutEstimateBody;

  /// Error message when diagnosis fails.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis failed'**
  String get diagnosisFailed;

  /// Label for settingsIncludeHiddenDesc
  ///
  /// In en, this message translates to:
  /// **'Actively probes for hidden SSIDs. Off by default — only enable on networks you own.'**
  String get settingsIncludeHiddenDesc;

  /// Label for autoScanLabel
  ///
  /// In en, this message translates to:
  /// **'Auto-scan'**
  String get autoScanLabel;

  /// Label for autoScanDesc
  ///
  /// In en, this message translates to:
  /// **'Repeat scan every {seconds}s automatically'**
  String autoScanDesc(int seconds);

  /// Label for deepScanLabel
  ///
  /// In en, this message translates to:
  /// **'Deep scan'**
  String get deepScanLabel;

  /// Label for deepScanDesc
  ///
  /// In en, this message translates to:
  /// **'Banner grab + exposure analysis. Only enable on networks you are authorized to test.'**
  String get deepScanDesc;

  /// Label for restrictDeepScanPublicLabel
  ///
  /// In en, this message translates to:
  /// **'Restrict Deep Scan on Public Wi-Fi'**
  String get restrictDeepScanPublicLabel;

  /// Label for restrictDeepScanPublicDesc
  ///
  /// In en, this message translates to:
  /// **'Suppress active probing when connected to a public or guest network. Recommended — active scans on networks you do not own are the dominant legal risk.'**
  String get restrictDeepScanPublicDesc;

  /// Label for backgroundMonitoringLabel
  ///
  /// In en, this message translates to:
  /// **'Background monitoring'**
  String get backgroundMonitoringLabel;

  /// Label for backgroundMonitoringDesc
  ///
  /// In en, this message translates to:
  /// **'While the app is closed, checks your connection about every 30 minutes: you get a notification if Wi-Fi loses the internet or the modem\'s DNS stops answering. Android may delay checks to save battery.'**
  String get backgroundMonitoringDesc;

  /// Label for portScanTimeoutLabel
  ///
  /// In en, this message translates to:
  /// **'Port scan timeout'**
  String get portScanTimeoutLabel;

  /// Label for privacyAndDataLabel
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get privacyAndDataLabel;

  /// Label for dataRetentionLabel
  ///
  /// In en, this message translates to:
  /// **'Data retention'**
  String get dataRetentionLabel;

  /// Label for scanHistoryRetentionLabel
  ///
  /// In en, this message translates to:
  /// **'Scan history'**
  String get scanHistoryRetentionLabel;

  /// Label for speedTestsRetentionLabel
  ///
  /// In en, this message translates to:
  /// **'Speed tests'**
  String get speedTestsRetentionLabel;

  /// Label for securityEventsRetentionLabel
  ///
  /// In en, this message translates to:
  /// **'Security events'**
  String get securityEventsRetentionLabel;

  /// Label for replayOnboardingLabel
  ///
  /// In en, this message translates to:
  /// **'Replay onboarding'**
  String get replayOnboardingLabel;

  /// Label for replayOnboardingDesc
  ///
  /// In en, this message translates to:
  /// **'View the welcome tour again.'**
  String get replayOnboardingDesc;

  /// Label for wipeAllDataLabel
  ///
  /// In en, this message translates to:
  /// **'Wipe all local data'**
  String get wipeAllDataLabel;

  /// Label for wipeAllDataDesc
  ///
  /// In en, this message translates to:
  /// **'Deletes all scan history, speed tests, security events and channel ratings from this device.'**
  String get wipeAllDataDesc;

  /// Label for aboutLabel
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutLabel;

  /// Label for legalDisclaimerTitle
  ///
  /// In en, this message translates to:
  /// **'Legal disclaimer'**
  String get legalDisclaimerTitle;

  /// Label for legalDisclaimerBody
  ///
  /// In en, this message translates to:
  /// **'This application performs network observation and authorized LAN discovery. Active probing is strictly limited to service identification and security assessment. No brute-force authentication, frame injection, deauthentication packets, ARP poisoning, or credential harvesting are performed.\n\nUse of this application on networks you do not own or are not authorized to test may violate applicable laws (TCK 243/244, EU Directive 2013/40, CFAA). The user is solely responsible for ensuring lawful use.'**
  String get legalDisclaimerBody;

  /// Label for enableDeepScanTitle
  ///
  /// In en, this message translates to:
  /// **'Enable deep scan?'**
  String get enableDeepScanTitle;

  /// Label for enableDeepScanBody
  ///
  /// In en, this message translates to:
  /// **'Deep scan performs banner grabbing and service exposure analysis. This mode must only be used on networks you own or are explicitly authorized to test.\n\nProceeding on unauthorized networks may violate applicable laws.'**
  String get enableDeepScanBody;

  /// Label for wifiScanPermissionTitle
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi scan permission'**
  String get wifiScanPermissionTitle;

  /// Label for wifiScanPermissionDesc
  ///
  /// In en, this message translates to:
  /// **'To discover nearby Wi-Fi networks and analyze signal strength, Torcav requires Location access. This is an Android system requirement for Wi-Fi scanning.'**
  String get wifiScanPermissionDesc;

  /// Label for consentScanSsids
  ///
  /// In en, this message translates to:
  /// **'Scan nearby Wi-Fi SSIDs'**
  String get consentScanSsids;

  /// Label for consentAnalyzeSignal
  ///
  /// In en, this message translates to:
  /// **'Analyze signal quality and interference'**
  String get consentAnalyzeSignal;

  /// Label for consentNoTracking
  ///
  /// In en, this message translates to:
  /// **'Torcav never tracks or shares your location'**
  String get consentNoTracking;

  /// Label for continueLabel
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Label for clearWifiHistoryBody
  ///
  /// In en, this message translates to:
  /// **'Delete all saved Wi-Fi scan sessions? This cannot be undone.'**
  String get clearWifiHistoryBody;

  /// Label for transparentSignalAnalysisTitle
  ///
  /// In en, this message translates to:
  /// **'Transparent signal analysis'**
  String get transparentSignalAnalysisTitle;

  /// Label for transparentSignalAnalysisDesc
  ///
  /// In en, this message translates to:
  /// **'Advanced spectrum analysis for security auditing. Local processing only.'**
  String get transparentSignalAnalysisDesc;

  /// Label for cachedResultsWarning
  ///
  /// In en, this message translates to:
  /// **'Showing cached results — Android limits scan frequency. Wait ~30 s and refresh for live data.'**
  String get cachedResultsWarning;

  /// Label for enableDeepScanBodyWifi
  ///
  /// In en, this message translates to:
  /// **'Deep Scan performs banner grabbing and exposure analysis. Use only on networks you are authorized to scan. Unauthorized use may violate TCK 243/244 and similar laws.'**
  String get enableDeepScanBodyWifi;

  /// Label for iAmAuthorized
  ///
  /// In en, this message translates to:
  /// **'I am authorized'**
  String get iAmAuthorized;

  /// Label for iosWifiScanLimited
  ///
  /// In en, this message translates to:
  /// **'iOS: Wi-Fi scan results are limited by Apple APIs. Active scan trigger and some network details are unavailable.'**
  String get iosWifiScanLimited;

  /// Label for allCategoriesLabel
  ///
  /// In en, this message translates to:
  /// **'All categories (single bundle)'**
  String get allCategoriesLabel;

  /// Label for autoLabel
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoLabel;

  /// Label for lightLabel
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightLabel;

  /// Label for darkLabel
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkLabel;

  /// Label for dismissLabel
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismissLabel;

  /// Label for applyLabel
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyLabel;

  /// Label for openSettingsLabel
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettingsLabel;

  /// Label for privacyPolicyTitle
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicyTitle;

  /// Label for encryptionAndConfigTitle
  ///
  /// In en, this message translates to:
  /// **'Encryption & config'**
  String get encryptionAndConfigTitle;

  /// Label for environmentScanTitle
  ///
  /// In en, this message translates to:
  /// **'Environment scan'**
  String get environmentScanTitle;

  /// Label for dnsTestFailedTitle
  ///
  /// In en, this message translates to:
  /// **'DNS test failed'**
  String get dnsTestFailedTitle;

  /// Label for dnsTestFailedDesc
  ///
  /// In en, this message translates to:
  /// **'Could not reach DNS test servers. Check your connection.'**
  String get dnsTestFailedDesc;

  /// Label for dnsLeakDetectedTitle
  ///
  /// In en, this message translates to:
  /// **'DNS leak detected'**
  String get dnsLeakDetectedTitle;

  /// Label for dnsLeakDetectedDesc
  ///
  /// In en, this message translates to:
  /// **'Your DNS queries are leaking outside the expected resolver, potentially exposing your browsing activity to your ISP or third parties.'**
  String get dnsLeakDetectedDesc;

  /// Label for dnsHijackingDetectedTitle
  ///
  /// In en, this message translates to:
  /// **'DNS hijacking detected'**
  String get dnsHijackingDetectedTitle;

  /// Label for dnsHijackingDetectedDesc
  ///
  /// In en, this message translates to:
  /// **'DNS responses are being redirected to an unexpected server. This could indicate a man-in-the-middle attack or ISP interception.'**
  String get dnsHijackingDetectedDesc;

  /// Label for dnsConfigWarningTitle
  ///
  /// In en, this message translates to:
  /// **'DNS configuration warning'**
  String get dnsConfigWarningTitle;

  /// Label for dnsConfigWarningDesc
  ///
  /// In en, this message translates to:
  /// **'DNS configuration has potential issues that could affect privacy or security.'**
  String get dnsConfigWarningDesc;

  /// Label for noIssuesDetected
  ///
  /// In en, this message translates to:
  /// **'No issues detected'**
  String get noIssuesDetected;

  /// Label for retryInternetConnection
  ///
  /// In en, this message translates to:
  /// **'Retry when connected to the internet.'**
  String get retryInternetConnection;

  /// Label for dnsLeakRecommendation
  ///
  /// In en, this message translates to:
  /// **'Configure a trusted DNS resolver (e.g. 1.1.1.1 or 9.9.9.9) and enable DNS-over-HTTPS (DoH) or DNS-over-TLS (DoT).'**
  String get dnsLeakRecommendation;

  /// Label for dnsHijackingRecommendation
  ///
  /// In en, this message translates to:
  /// **'Switch to a VPN immediately. Your DNS queries are being tampered with.'**
  String get dnsHijackingRecommendation;

  /// Label for dnsConfigRecommendation
  ///
  /// In en, this message translates to:
  /// **'Review your DNS settings and consider switching to a privacy-focused DNS provider.'**
  String get dnsConfigRecommendation;

  /// Label for openNetworksNearbyTitle
  ///
  /// In en, this message translates to:
  /// **'{count} Open Network(s) Nearby'**
  String openNetworksNearbyTitle(int count);

  /// Label for openNetworksNearbyDesc
  ///
  /// In en, this message translates to:
  /// **'Detected {count} unencrypted network(s) in range. Open networks are trivially sniffable.'**
  String openNetworksNearbyDesc(int count);

  /// Label for wpsEnabledNearbyTitle
  ///
  /// In en, this message translates to:
  /// **'{count} Network(s) with WPS Enabled'**
  String wpsEnabledNearbyTitle(int count);

  /// Label for wpsEnabledNearbyDesc
  ///
  /// In en, this message translates to:
  /// **'WPS is enabled on {count} nearby network(s). WPS PIN can be brute-forced, bypassing the Wi-Fi password entirely.'**
  String wpsEnabledNearbyDesc(int count);

  /// Label for wpsRecommendation
  ///
  /// In en, this message translates to:
  /// **'Disable WPS on your router. If these are not your networks, be aware that nearby APs may be less secure.'**
  String get wpsRecommendation;

  /// Label for renderingErrorTitle
  ///
  /// In en, this message translates to:
  /// **'Rendering error'**
  String get renderingErrorTitle;

  /// Body text shown in release builds when a render error occurs. Generic, no technical detail.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while drawing this screen. Please restart the app.'**
  String get renderingErrorBody;

  /// SnackBar shown after auto-heal: SQLCipher key mismatch caused local data reset.
  ///
  /// In en, this message translates to:
  /// **'Some of your data was reset to recover from a storage issue. Please reconfigure your trusted networks if needed.'**
  String get dbHealedNotice;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentTitle
  ///
  /// In en, this message translates to:
  /// **'Activate ping stabilizer'**
  String get pingStabilizerConsentTitle;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentDesc
  ///
  /// In en, this message translates to:
  /// **'A local on-device VPN tunnel will be set up to measure your jitter and route DNS for stable gaming/streaming.'**
  String get pingStabilizerConsentDesc;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentRouting
  ///
  /// In en, this message translates to:
  /// **'Traffic stays on your device. Nothing is sent to a remote server.'**
  String get pingStabilizerConsentRouting;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentDns
  ///
  /// In en, this message translates to:
  /// **'Only DNS queries are redirected; other packets pass through unchanged.'**
  String get pingStabilizerConsentDns;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentControl
  ///
  /// In en, this message translates to:
  /// **'You can stop the tunnel at any time from this screen or the notification.'**
  String get pingStabilizerConsentControl;

  /// Ping stabilizer prominent disclosure: pingStabilizerConsentAction
  ///
  /// In en, this message translates to:
  /// **'Start stabilizer'**
  String get pingStabilizerConsentAction;

  /// Label for appTitleLong
  ///
  /// In en, this message translates to:
  /// **'Torcav Wi-Fi analyzer'**
  String get appTitleLong;

  /// Label for tosTitle
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get tosTitle;

  /// Label for tosAcceptanceTitle
  ///
  /// In en, this message translates to:
  /// **'1. acceptance'**
  String get tosAcceptanceTitle;

  /// Label for tosAcceptanceBody
  ///
  /// In en, this message translates to:
  /// **'By accessing or using Torcav, you agree to be bound by these Terms. If you do not agree, you must immediately cease use of the App.'**
  String get tosAcceptanceBody;

  /// Label for tosAuthorizedTestingTitle
  ///
  /// In en, this message translates to:
  /// **'2. authorized testing only'**
  String get tosAuthorizedTestingTitle;

  /// Label for tosAuthorizedTestingBody
  ///
  /// In en, this message translates to:
  /// **'You represent and warrant that you will only use the App to analyze networks and devices that you own or for which you have received explicit, written authorization to test. Unauthorized access to networks is strictly prohibited and may be illegal in your jurisdiction.'**
  String get tosAuthorizedTestingBody;

  /// Label for tosDisclaimerTitle
  ///
  /// In en, this message translates to:
  /// **'3. disclaimer of warranties'**
  String get tosDisclaimerTitle;

  /// Label for tosDisclaimerBody
  ///
  /// In en, this message translates to:
  /// **'The App is provided \"as is\" and \"as available\". We do not guarantee that the App will identify all security vulnerabilities or that its results are 100% accurate. Use at your own risk.'**
  String get tosDisclaimerBody;

  /// Label for tosLiabilityTitle
  ///
  /// In en, this message translates to:
  /// **'4. limitation of liability'**
  String get tosLiabilityTitle;

  /// Label for tosLiabilityBody
  ///
  /// In en, this message translates to:
  /// **'In no event shall the developers be liable for any damages (including, without limitation, damages for loss of data or profit, or due to business interruption) arising out of the use or inability to use the App.'**
  String get tosLiabilityBody;

  /// Label for tosModificationsTitle
  ///
  /// In en, this message translates to:
  /// **'5. modifications'**
  String get tosModificationsTitle;

  /// Label for tosModificationsBody
  ///
  /// In en, this message translates to:
  /// **'We reserve the right to modify these terms at any time. Continued use of the App following any changes constitutes acceptance of the new terms.'**
  String get tosModificationsBody;

  /// Label for tosLastUpdated
  ///
  /// In en, this message translates to:
  /// **'Last updated: April 2026'**
  String get tosLastUpdated;

  /// Label for legalNoticeTitle
  ///
  /// In en, this message translates to:
  /// **'Legal notice'**
  String get legalNoticeTitle;

  /// Label for legalNoticeBody
  ///
  /// In en, this message translates to:
  /// **'This application is a security auditing tool. Misuse of this software to access or monitor networks without permission is strictly prohibited.'**
  String get legalNoticeBody;

  /// Label for privacyTitle
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyTitle;

  /// Label for privacyIntro
  ///
  /// In en, this message translates to:
  /// **'Torcav is built on the principle of \"Privacy by Default\". Almost every byte stays on your device — no accounts, no cloud sync, no analytics, no advertising. A handful of features connect to public technical endpoints (Cloudflare, Google\'s captive-portal probe, public DNS resolvers) — those see only your IP, never any Torcav-internal identifier. You can wipe every persisted record with one tap.'**
  String get privacyIntro;

  /// Label for privacyViewFullGithub
  ///
  /// In en, this message translates to:
  /// **'View full policy on GitHub'**
  String get privacyViewFullGithub;

  /// Label for privacyFullPolicyDesc
  ///
  /// In en, this message translates to:
  /// **'The card list below is a summary. The canonical, KVKK + GDPR-formatted policy is hosted at github.io.'**
  String get privacyFullPolicyDesc;

  /// Label for privacyResponsibleTitle
  ///
  /// In en, this message translates to:
  /// **'Who is responsible'**
  String get privacyResponsibleTitle;

  /// Label for privacyIndividualDev
  ///
  /// In en, this message translates to:
  /// **'Individual developer'**
  String get privacyIndividualDev;

  /// Label for privacyDevBody
  ///
  /// In en, this message translates to:
  /// **'Torcav is operated by an individual developer (Halil İbrahim Avşar), not a registered company. You can reach the data controller directly at {email}.'**
  String privacyDevBody(String email);

  /// Label for privacyDataCollectionTitle
  ///
  /// In en, this message translates to:
  /// **'Data collection & usage'**
  String get privacyDataCollectionTitle;

  /// Label for privacyWifiAnalysisTitle
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi & network analysis'**
  String get privacyWifiAnalysisTitle;

  /// Label for privacyWifiAnalysisBody
  ///
  /// In en, this message translates to:
  /// **'Nearby SSID/BSSID/RSSI metadata and security flags (WPA2/WPA3/WPS/PMF) are read from the OS scan API. This data stays in a local SQLite database encrypted at rest. It is never uploaded.'**
  String get privacyWifiAnalysisBody;

  /// Label for privacyLanInventoryTitle
  ///
  /// In en, this message translates to:
  /// **'LAN device inventory'**
  String get privacyLanInventoryTitle;

  /// Label for privacyLanInventoryBody
  ///
  /// In en, this message translates to:
  /// **'When you run a LAN scan, the app collects IP/MAC/hostname/vendor/open ports for devices on the same network. This may include third-party devices — anonymisation is on by default for exports.'**
  String get privacyLanInventoryBody;

  /// Label for privacyLocationTitle
  ///
  /// In en, this message translates to:
  /// **'Location Permission (Wi-Fi only)'**
  String get privacyLocationTitle;

  /// Label for privacyLocationBody
  ///
  /// In en, this message translates to:
  /// **'Android requires the location permission to enable Wi-Fi scanning. Torcav uses it strictly for that — we do not read GPS coordinates and we do not track movement. Only if you turn on the optional access-point watch does it ask for “all the time”, so the background check can see which access point you are on.'**
  String get privacyLocationBody;

  /// Label for privacySensorsTitle
  ///
  /// In en, this message translates to:
  /// **'Sensors & heatmap'**
  String get privacySensorsTitle;

  /// Label for privacySensorsBody
  ///
  /// In en, this message translates to:
  /// **'Activity recognition + IMU/barometer are used during heatmap surveys to map signal strength to your relative path (origin = scan start). GPS is not used.'**
  String get privacySensorsBody;

  /// Label for privacyAiTitle
  ///
  /// In en, this message translates to:
  /// **'AI / local classification'**
  String get privacyAiTitle;

  /// Label for privacyAiBody
  ///
  /// In en, this message translates to:
  /// **'Device-type identification uses a local ONNX model. No proprietary or vendor data leaves the device.'**
  String get privacyAiBody;

  /// Label for privacyExternalEndpointsTitle
  ///
  /// In en, this message translates to:
  /// **'External endpoints'**
  String get privacyExternalEndpointsTitle;

  /// Label for privacyCloudflareTitle
  ///
  /// In en, this message translates to:
  /// **'Cloudflare speed test'**
  String get privacyCloudflareTitle;

  /// Label for privacyCloudflareBody
  ///
  /// In en, this message translates to:
  /// **'Speed Doctor and the speed test page run 10 seconds of download and 10 seconds of upload against speed.cloudflare.com; the data used scales with your link speed (about 250 MB on 100 Mbps, several times that on a gigabit line). Cloudflare sees your IP — no Torcav identifier or telemetry is attached.'**
  String get privacyCloudflareBody;

  /// Label for privacyDnsProbesTitle
  ///
  /// In en, this message translates to:
  /// **'Public DNS probes'**
  String get privacyDnsProbesTitle;

  /// Label for privacyDnsProbesBody
  ///
  /// In en, this message translates to:
  /// **'1.1.1.1, 8.8.8.8, 9.9.9.9, OpenDNS and AdGuard are queried for DNS benchmark and leak detection; the background check asks 1.1.1.1 only when your modem\'s DNS does not answer. They see standard DNS queries for well-known names such as google.com and cloudflare.com (no user identifiers).'**
  String get privacyDnsProbesBody;

  /// Label for privacyCaptivePortalTitle
  ///
  /// In en, this message translates to:
  /// **'Captive portal probe'**
  String get privacyCaptivePortalTitle;

  /// Label for privacyCaptivePortalBody
  ///
  /// In en, this message translates to:
  /// **'connectivitycheck.gstatic.com receives a plain request to detect captive portals — the same probe Android itself runs. With background monitoring on, the app repeats it about every 30 minutes to see whether your Wi-Fi reaches the internet.'**
  String get privacyCaptivePortalBody;

  /// Privacy policy card title for the HIBP breach check endpoint
  ///
  /// In en, this message translates to:
  /// **'Password breach check (Have I Been Pwned)'**
  String get privacyBreachCheckTitle;

  /// Privacy policy card body for the HIBP breach check endpoint
  ///
  /// In en, this message translates to:
  /// **'The breach check queries api.pwnedpasswords.com with k-anonymity: the password is SHA-1 hashed on this device and only the first 5 characters of the hash are ever sent. The full password or full hash never leaves the phone, and nothing is logged or stored.'**
  String get privacyBreachCheckBody;

  /// Label for privacyNoTrackersTitle
  ///
  /// In en, this message translates to:
  /// **'No analytics, no trackers, no ads'**
  String get privacyNoTrackersTitle;

  /// Label for privacyNoTrackersBody
  ///
  /// In en, this message translates to:
  /// **'There are zero analytics SDKs, zero advertising IDs, zero crash-reporting services in v1.0. We do not phone home on app start.'**
  String get privacyNoTrackersBody;

  /// Label for privacyRetentionTitle
  ///
  /// In en, this message translates to:
  /// **'Retention & deletion'**
  String get privacyRetentionTitle;

  /// Label for privacyConfigRetentionTitle
  ///
  /// In en, this message translates to:
  /// **'Configurable retention'**
  String get privacyConfigRetentionTitle;

  /// Label for privacyConfigRetentionBody
  ///
  /// In en, this message translates to:
  /// **'Settings → Privacy lets you set retention windows (7-365 days) for scan history, speed tests (including diagnosis records) and security events. The default is 30 days. Older records are pruned automatically.'**
  String get privacyConfigRetentionBody;

  /// Label for privacyWipeLocalDataTitle
  ///
  /// In en, this message translates to:
  /// **'Wipe all local data'**
  String get privacyWipeLocalDataTitle;

  /// Label for privacyWipeLocalDataBody
  ///
  /// In en, this message translates to:
  /// **'A single tap in Settings → Privacy clears every persisted record: scans, devices, security events, heatmap sessions, LAN history, exports. Irreversible.'**
  String get privacyWipeLocalDataBody;

  /// Label for privacyRightsTitle
  ///
  /// In en, this message translates to:
  /// **'Your rights'**
  String get privacyRightsTitle;

  /// Label for privacyKvkkGdprTitle
  ///
  /// In en, this message translates to:
  /// **'KVKK (Turkey) + GDPR (EU/EEA)'**
  String get privacyKvkkGdprTitle;

  /// Label for privacyRightsBody
  ///
  /// In en, this message translates to:
  /// **'You can request access, correction, deletion, or portability of your data. For deletion, the in-app Wipe All button is the fastest path. For other requests, email {email} — we respond within 30 days.'**
  String privacyRightsBody(String email);

  /// Label for privacyChildrenTitle
  ///
  /// In en, this message translates to:
  /// **'Children\'s privacy'**
  String get privacyChildrenTitle;

  /// Label for privacyChildrenBody
  ///
  /// In en, this message translates to:
  /// **'Torcav is not directed at users under 13 and presumes the user is old enough to take responsibility for the network being scanned.'**
  String get privacyChildrenBody;

  /// Label for privacyAuthorisedUseTitle
  ///
  /// In en, this message translates to:
  /// **'Authorised use only'**
  String get privacyAuthorisedUseTitle;

  /// Label for privacyAuthorisedUseBody
  ///
  /// In en, this message translates to:
  /// **'Use Torcav on networks you own or are explicitly authorised to scan. Active LAN discovery and port scanning on networks you do not own may violate Turkish, EU, and US laws.'**
  String get privacyAuthorisedUseBody;

  /// Label for privacyContactLabel
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContactLabel;

  /// Label for privacyEffectiveDate
  ///
  /// In en, this message translates to:
  /// **'Effective 2026-05-08 • version 1.0'**
  String get privacyEffectiveDate;

  /// Label for hardeningTitle
  ///
  /// In en, this message translates to:
  /// **'Router hardening'**
  String get hardeningTitle;

  /// Label for hardeningMarkDone
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get hardeningMarkDone;

  /// Label for hardeningOpenAdmin
  ///
  /// In en, this message translates to:
  /// **'Open admin panel'**
  String get hardeningOpenAdmin;

  /// Label for hardeningStepsTitle
  ///
  /// In en, this message translates to:
  /// **'Action steps'**
  String get hardeningStepsTitle;

  /// Label for hardeningMenuHintsTitle
  ///
  /// In en, this message translates to:
  /// **'Common menu names'**
  String get hardeningMenuHintsTitle;

  /// Label for hardeningCriticalBadge
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get hardeningCriticalBadge;

  /// Label for hardeningChangeAdminPasswordTitle
  ///
  /// In en, this message translates to:
  /// **'Change router admin password'**
  String get hardeningChangeAdminPasswordTitle;

  /// Label for hardeningChangeAdminPasswordBody
  ///
  /// In en, this message translates to:
  /// **'Default admin credentials (admin/admin, admin/password) are publicly documented. Anyone on your Wi-Fi can open the admin panel and rewrite settings — DNS hijack, redirect traffic, lock you out.'**
  String get hardeningChangeAdminPasswordBody;

  /// Label for hardeningChangeAdminPasswordStep1
  ///
  /// In en, this message translates to:
  /// **'Tap the big OPEN ADMIN PANEL button at the top of this page. Your browser will open the router login page.'**
  String get hardeningChangeAdminPasswordStep1;

  /// Label for hardeningChangeAdminPasswordStep2
  ///
  /// In en, this message translates to:
  /// **'Log in. Try \"admin\" as username and \"admin\" or \"password\" as password if you haven\'t changed it.'**
  String get hardeningChangeAdminPasswordStep2;

  /// Label for hardeningChangeAdminPasswordStep3
  ///
  /// In en, this message translates to:
  /// **'Find a menu named \"Administration\", \"System\", \"Maintenance\" or \"Account\".'**
  String get hardeningChangeAdminPasswordStep3;

  /// Label for hardeningChangeAdminPasswordStep4
  ///
  /// In en, this message translates to:
  /// **'Inside that menu look for \"Login password\", \"Admin password\" or \"Change password\".'**
  String get hardeningChangeAdminPasswordStep4;

  /// Label for hardeningChangeAdminPasswordStep5
  ///
  /// In en, this message translates to:
  /// **'Pick a NEW password — at least 12 characters, mix uppercase, lowercase, numbers and a symbol.'**
  String get hardeningChangeAdminPasswordStep5;

  /// Label for hardeningChangeAdminPasswordStep6
  ///
  /// In en, this message translates to:
  /// **'Save / Apply. The router may reboot for ~30 seconds.'**
  String get hardeningChangeAdminPasswordStep6;

  /// Label for hardeningChangeAdminPasswordStep7
  ///
  /// In en, this message translates to:
  /// **'Write the new password down somewhere safe.'**
  String get hardeningChangeAdminPasswordStep7;

  /// Label for hardeningChangeAdminPasswordStep8
  ///
  /// In en, this message translates to:
  /// **'Once saved, come back here and tap MARK DONE.'**
  String get hardeningChangeAdminPasswordStep8;

  /// Label for hardeningUseWpa3OrWpa2AesTitle
  ///
  /// In en, this message translates to:
  /// **'Use WPA3, fall back to WPA2-AES'**
  String get hardeningUseWpa3OrWpa2AesTitle;

  /// Label for hardeningUseWpa3OrWpa2AesBody
  ///
  /// In en, this message translates to:
  /// **'WPA3 is the modern Wi-Fi encryption standard. WPA/TKIP and WEP can be cracked in minutes.'**
  String get hardeningUseWpa3OrWpa2AesBody;

  /// Label for hardeningDisableWpsTitle
  ///
  /// In en, this message translates to:
  /// **'Disable WPS'**
  String get hardeningDisableWpsTitle;

  /// Label for hardeningDisableWpsBody
  ///
  /// In en, this message translates to:
  /// **'WPS lets attackers bypass your Wi-Fi password in hours. Turn it off.'**
  String get hardeningDisableWpsBody;

  /// Label for hardeningEnablePmfTitle
  ///
  /// In en, this message translates to:
  /// **'Enable PMF / 802.11w'**
  String get hardeningEnablePmfTitle;

  /// Label for hardeningEnablePmfBody
  ///
  /// In en, this message translates to:
  /// **'Protected Management Frames stop attackers from knocking your devices offline.'**
  String get hardeningEnablePmfBody;

  /// Label for hardeningEnableGuestNetworkTitle
  ///
  /// In en, this message translates to:
  /// **'Enable a guest network'**
  String get hardeningEnableGuestNetworkTitle;

  /// Label for hardeningEnableGuestNetworkBody
  ///
  /// In en, this message translates to:
  /// **'A second SSID for visitors and IoT devices keeps your private network safe.'**
  String get hardeningEnableGuestNetworkBody;

  /// Label for hardeningDisableRemoteAdminTitle
  ///
  /// In en, this message translates to:
  /// **'Disable remote / WAN-side admin'**
  String get hardeningDisableRemoteAdminTitle;

  /// Label for hardeningDisableRemoteAdminBody
  ///
  /// In en, this message translates to:
  /// **'If the admin panel is reachable from the internet, anyone can try default passwords.'**
  String get hardeningDisableRemoteAdminBody;

  /// Label for hardeningUpdateFirmwareTitle
  ///
  /// In en, this message translates to:
  /// **'Update firmware'**
  String get hardeningUpdateFirmwareTitle;

  /// Label for hardeningUpdateFirmwareBody
  ///
  /// In en, this message translates to:
  /// **'Most home routers have known security holes that vendors patch quietly.'**
  String get hardeningUpdateFirmwareBody;

  /// Label for hardeningStrongPassphraseTitle
  ///
  /// In en, this message translates to:
  /// **'Use a strong Wi-Fi passphrase'**
  String get hardeningStrongPassphraseTitle;

  /// Label for hardeningStrongPassphraseBody
  ///
  /// In en, this message translates to:
  /// **'12+ characters, mixed case, never reused from another service.'**
  String get hardeningStrongPassphraseBody;

  /// Label for gatewayCopyError
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser automatically. Gateway IP {ip} has been copied — paste it into your browser\'s address bar.'**
  String gatewayCopyError(String ip);

  /// Label for gatewayCopied
  ///
  /// In en, this message translates to:
  /// **'Gateway IP {ip} copied to clipboard.'**
  String gatewayCopied(String ip);

  /// Label for hardeningConnectWifiHint
  ///
  /// In en, this message translates to:
  /// **'Connect to your home Wi-Fi to track progress per router. The checklist still works without a connection.'**
  String get hardeningConnectWifiHint;

  /// Label for progressLabel
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressLabel;

  /// Label for tapToCopy
  ///
  /// In en, this message translates to:
  /// **'tap to copy'**
  String get tapToCopy;

  /// Label for hardeningOpenAdminDesc
  ///
  /// In en, this message translates to:
  /// **'Launch your router login page in the browser'**
  String get hardeningOpenAdminDesc;

  /// Label for hardeningConnectWifiRequired
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi first'**
  String get hardeningConnectWifiRequired;

  /// Label for hardeningGatewayHintDisconnected
  ///
  /// In en, this message translates to:
  /// **'Once connected, the gateway IP appears above and the button will launch your browser.'**
  String get hardeningGatewayHintDisconnected;

  /// Label for hardeningGatewayHintConnected
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t open? Tap the gateway IP above to copy it, then paste it into your browser\'s address bar (Chrome, Firefox, etc.).'**
  String get hardeningGatewayHintConnected;

  /// Label for whyThisMattersLabel
  ///
  /// In en, this message translates to:
  /// **'Why this matters'**
  String get whyThisMattersLabel;

  /// Label for markAsTodoLabel
  ///
  /// In en, this message translates to:
  /// **'MARK AS todo'**
  String get markAsTodoLabel;

  /// Label for vpnRecommendation
  ///
  /// In en, this message translates to:
  /// **'Use a trusted VPN when connecting to unknown or untrusted networks.'**
  String get vpnRecommendation;

  /// Label for exportLocalDataTitle
  ///
  /// In en, this message translates to:
  /// **'Export local data'**
  String get exportLocalDataTitle;

  /// Label for exportLocalDataDesc
  ///
  /// In en, this message translates to:
  /// **'Your data on this device, in your hands. Pick a category and share or save it as JSON.'**
  String get exportLocalDataDesc;

  /// Label for exportCategoryLabel
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get exportCategoryLabel;

  /// Label for exportFormatLabel
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get exportFormatLabel;

  /// Label for jsonExportLabel
  ///
  /// In en, this message translates to:
  /// **'JSON — full, machine-readable'**
  String get jsonExportLabel;

  /// Label for csvExportLabel
  ///
  /// In en, this message translates to:
  /// **'CSV — opens in Excel/Sheets'**
  String get csvExportLabel;

  /// Label for csvSingleCategoryOnlyLabel
  ///
  /// In en, this message translates to:
  /// **'CSV — single category only'**
  String get csvSingleCategoryOnlyLabel;

  /// Label for htmlExportLabel
  ///
  /// In en, this message translates to:
  /// **'HTML — viewable in browser'**
  String get htmlExportLabel;

  /// Label for anonymizeIdentifiersLabel
  ///
  /// In en, this message translates to:
  /// **'Anonymize identifiers'**
  String get anonymizeIdentifiersLabel;

  /// Label for anonymizeIdentifiersDesc
  ///
  /// In en, this message translates to:
  /// **'Mask BSSID/MAC last 3 octets, redact SSID and hostname.'**
  String get anonymizeIdentifiersDesc;

  /// Label for noIdentifiersToMaskDesc
  ///
  /// In en, this message translates to:
  /// **'This category has no identifiers to mask.'**
  String get noIdentifiersToMaskDesc;

  /// Label for exportingLabel
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get exportingLabel;

  /// Label for exportAsLabel
  ///
  /// In en, this message translates to:
  /// **'EXPORT AS {format}'**
  String exportAsLabel(String format);

  /// Label for exportPrivacyNote
  ///
  /// In en, this message translates to:
  /// **'Stays on your device until you share it. Nothing is sent to any server.'**
  String get exportPrivacyNote;

  /// Label for categoryWifiScanHistory
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi scan history'**
  String get categoryWifiScanHistory;

  /// Label for categorySpeedTestResults
  ///
  /// In en, this message translates to:
  /// **'Speed test results'**
  String get categorySpeedTestResults;

  /// Label for categorySecurityEvents
  ///
  /// In en, this message translates to:
  /// **'Security events'**
  String get categorySecurityEvents;

  /// Label for categoryKnownAndTrustedNetworks
  ///
  /// In en, this message translates to:
  /// **'Known + trusted networks'**
  String get categoryKnownAndTrustedNetworks;

  /// Label for categoryChannelRatingsHistory
  ///
  /// In en, this message translates to:
  /// **'Channel ratings history'**
  String get categoryChannelRatingsHistory;

  /// Label for categoryHeatmapSessions
  ///
  /// In en, this message translates to:
  /// **'Heatmap sessions'**
  String get categoryHeatmapSessions;

  /// Label for categoryLanScanLatest
  ///
  /// In en, this message translates to:
  /// **'LAN scan (latest)'**
  String get categoryLanScanLatest;

  /// Label for categoryDeviceLabelOverrides
  ///
  /// In en, this message translates to:
  /// **'Device label overrides'**
  String get categoryDeviceLabelOverrides;

  /// Label for categoryPinnedNetworks
  ///
  /// In en, this message translates to:
  /// **'Pinned networks'**
  String get categoryPinnedNetworks;

  /// Label for categoryScoreHistory
  ///
  /// In en, this message translates to:
  /// **'Security score history'**
  String get categoryScoreHistory;

  /// Label for categoryNetworkContextOverrides
  ///
  /// In en, this message translates to:
  /// **'Network context overrides'**
  String get categoryNetworkContextOverrides;

  /// Label for categoryRouterHardeningProgress
  ///
  /// In en, this message translates to:
  /// **'Router hardening progress'**
  String get categoryRouterHardeningProgress;

  /// Label for macRandomizedLabel
  ///
  /// In en, this message translates to:
  /// **'MAC randomized'**
  String get macRandomizedLabel;

  /// Label for notificationsBlockedTitle
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked'**
  String get notificationsBlockedTitle;

  /// Label for notificationsBlockedDesc
  ///
  /// In en, this message translates to:
  /// **'The live ping HUD lives in the notification shade. Without notifications you cannot see ping while gaming. On MIUI/Xiaomi, also enable \"Show on Lock screen\" and \"Floating notifications\".'**
  String get notificationsBlockedDesc;

  /// Label for liveLatencyLabel
  ///
  /// In en, this message translates to:
  /// **'Live latency'**
  String get liveLatencyLabel;

  /// Label for latencyStatLabel
  ///
  /// In en, this message translates to:
  /// **'Latency'**
  String get latencyStatLabel;

  /// Label for jitterStatLabel
  ///
  /// In en, this message translates to:
  /// **'Jitter'**
  String get jitterStatLabel;

  /// Label for lossStatLabel
  ///
  /// In en, this message translates to:
  /// **'Loss'**
  String get lossStatLabel;

  /// Label for baselineLatencyLabel
  ///
  /// In en, this message translates to:
  /// **'Baseline (pre-tunnel): {ms} ms'**
  String baselineLatencyLabel(String ms);

  /// Label for jitterThresholdLabel
  ///
  /// In en, this message translates to:
  /// **'Jitter alarm threshold: {ms} ms'**
  String jitterThresholdLabel(String ms);

  /// Label for heatmapSettingsTitle
  ///
  /// In en, this message translates to:
  /// **'Heatmap settings'**
  String get heatmapSettingsTitle;

  /// Label for dnsLabel
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get dnsLabel;

  /// Label for notNowLabel
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNowLabel;

  /// Label for newNetworkLabel
  ///
  /// In en, this message translates to:
  /// **'+ New'**
  String get newNetworkLabel;

  /// Label for goneNetworkLabel
  ///
  /// In en, this message translates to:
  /// **'Gone'**
  String get goneNetworkLabel;

  /// Label for hiddenNetworkLabel
  ///
  /// In en, this message translates to:
  /// **'[Hidden]'**
  String get hiddenNetworkLabel;

  /// Label for randomizedMacDetectedLabel
  ///
  /// In en, this message translates to:
  /// **'Randomized MAC detected'**
  String get randomizedMacDetectedLabel;

  /// Label for howPingStabilizerWorksTitle
  ///
  /// In en, this message translates to:
  /// **'How Ping Stabilizer works'**
  String get howPingStabilizerWorksTitle;

  /// Label for stabilizerExplainerSubtitle
  ///
  /// In en, this message translates to:
  /// **'On-device, no remote servers, free.'**
  String get stabilizerExplainerSubtitle;

  /// Label for whatItDoesTitle
  ///
  /// In en, this message translates to:
  /// **'What it does'**
  String get whatItDoesTitle;

  /// Label for whatItDoesBullet1
  ///
  /// In en, this message translates to:
  /// **'Establishes a local VPN tunnel on your device — no traffic leaves through any third-party server.'**
  String get whatItDoesBullet1;

  /// Label for whatItDoesBullet2
  ///
  /// In en, this message translates to:
  /// **'Routes DNS queries to the fastest resolver (1.1.1.1, 8.8.8.8, 9.9.9.9, …) measured live.'**
  String get whatItDoesBullet2;

  /// Label for whatItDoesBullet3
  ///
  /// In en, this message translates to:
  /// **'Watches latency / jitter every second and warns you when a spike persists, with what you can do about it.'**
  String get whatItDoesBullet3;

  /// Label for whatItDoesBullet4
  ///
  /// In en, this message translates to:
  /// **'Uses an EWMA filter (recent samples weighted heavier) so it reacts to real degradation, not single-packet noise.'**
  String get whatItDoesBullet4;

  /// Label for whatItDoesNotTitle
  ///
  /// In en, this message translates to:
  /// **'What it does NOT do'**
  String get whatItDoesNotTitle;

  /// Label for whatItDoesNotBullet1
  ///
  /// In en, this message translates to:
  /// **'It cannot make your ISP\'s route to the game server physically shorter — no on-device app can.'**
  String get whatItDoesNotBullet1;

  /// Label for whatItDoesNotBullet2
  ///
  /// In en, this message translates to:
  /// **'It does not replace a paid VPN/relay service like ExitLag or WTFast (those route via their own servers; this is local-only).'**
  String get whatItDoesNotBullet2;

  /// Label for whatItDoesNotBullet3
  ///
  /// In en, this message translates to:
  /// **'It does not prioritise or mark other apps\' traffic (no QoS): game and call packets travel exactly as before.'**
  String get whatItDoesNotBullet3;

  /// Label for risksAndThingsToKnowTitle
  ///
  /// In en, this message translates to:
  /// **'Risks & things to know'**
  String get risksAndThingsToKnowTitle;

  /// Label for risksBullet1
  ///
  /// In en, this message translates to:
  /// **'Android shows a key icon while the tunnel is active — that is normal and required by the system.'**
  String get risksBullet1;

  /// Label for risksBullet2
  ///
  /// In en, this message translates to:
  /// **'Only one VPN can run at a time. If you have another VPN app connected, this will refuse to start.'**
  String get risksBullet2;

  /// Label for risksBullet3
  ///
  /// In en, this message translates to:
  /// **'A persistent live notification (current ping + Stop button) stays in the shade while the tunnel runs — that is your in-game HUD; do not swipe it away.'**
  String get risksBullet3;

  /// Label for risksBullet4
  ///
  /// In en, this message translates to:
  /// **'On Xiaomi/MIUI, OnePlus/OxygenOS and similar skins, you may need to allow Torcav under Settings → Notifications and Settings → Battery → No restrictions, or the OS will silently hide the notification.'**
  String get risksBullet4;

  /// Label for risksBullet5
  ///
  /// In en, this message translates to:
  /// **'DNS auto-switch will change which resolver answers your queries while the tunnel is on. That switch reverts when you stop the stabilizer.'**
  String get risksBullet5;

  /// Label for risksBullet6
  ///
  /// In en, this message translates to:
  /// **'Battery use is small (~3-5%/hr in our tests) but non-zero — turn it off when you\'re done playing.'**
  String get risksBullet6;

  /// Label for shieldIntegrityLabel
  ///
  /// In en, this message translates to:
  /// **'Shield integrity'**
  String get shieldIntegrityLabel;

  /// Label for activeThreatsLabel
  ///
  /// In en, this message translates to:
  /// **'Active threats'**
  String get activeThreatsLabel;

  /// Label for shieldStatusOptimal
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get shieldStatusOptimal;

  /// Label for shieldStatusWarning
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get shieldStatusWarning;

  /// Label for shieldStatusCritical
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get shieldStatusCritical;

  /// Label for securityScoreLabel
  ///
  /// In en, this message translates to:
  /// **'Security score'**
  String get securityScoreLabel;

  /// Label for systemStatusLabel
  ///
  /// In en, this message translates to:
  /// **'System status'**
  String get systemStatusLabel;

  /// Label for scanningAllCaps
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get scanningAllCaps;

  /// Label for bssidLabel
  ///
  /// In en, this message translates to:
  /// **'BSSID: {bssid}'**
  String bssidLabel(String bssid);

  /// Label for gatewayWithIpLabel
  ///
  /// In en, this message translates to:
  /// **'GATEWAY: {gateway}'**
  String gatewayWithIpLabel(String gateway);

  /// Label for trustedBadge
  ///
  /// In en, this message translates to:
  /// **'Trusted'**
  String get trustedBadge;

  /// Label for identifiedBadge
  ///
  /// In en, this message translates to:
  /// **'Identified'**
  String get identifiedBadge;

  /// Label for authEstablishedLabel
  ///
  /// In en, this message translates to:
  /// **'AUTH: ESTABLISHED {date}'**
  String authEstablishedLabel(String date);

  /// Label for revokeTrustTooltip
  ///
  /// In en, this message translates to:
  /// **'Revoke trust'**
  String get revokeTrustTooltip;

  /// Label for apsLabel
  ///
  /// In en, this message translates to:
  /// **'APs'**
  String get apsLabel;

  /// Label for openLabel
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openLabel;

  /// Label for wpsLabel
  ///
  /// In en, this message translates to:
  /// **'WPS'**
  String get wpsLabel;

  /// Label for wepLabel
  ///
  /// In en, this message translates to:
  /// **'WEP'**
  String get wepLabel;

  /// Label for publicWifiLabel
  ///
  /// In en, this message translates to:
  /// **'Public Wi-Fi'**
  String get publicWifiLabel;

  /// Label for guestNetworkLabel
  ///
  /// In en, this message translates to:
  /// **'Guest network'**
  String get guestNetworkLabel;

  /// Label for publicWifiDesc
  ///
  /// In en, this message translates to:
  /// **'Open or untrusted network — assume traffic can be observed.'**
  String get publicWifiDesc;

  /// Label for guestNetworkDesc
  ///
  /// In en, this message translates to:
  /// **'You are on a guest segment. Treat as untrusted by default.'**
  String get guestNetworkDesc;

  /// Label for tipVpnTitle
  ///
  /// In en, this message translates to:
  /// **'Use a VPN'**
  String get tipVpnTitle;

  /// Label for tipVpnBody
  ///
  /// In en, this message translates to:
  /// **'Tunnel traffic through a trusted VPN before sending anything sensitive. Built-in OS VPN is fine for most users.'**
  String get tipVpnBody;

  /// Label for tipHttpsTitle
  ///
  /// In en, this message translates to:
  /// **'Verify HTTPS'**
  String get tipHttpsTitle;

  /// Label for tipHttpsBody
  ///
  /// In en, this message translates to:
  /// **'Only enter credentials on sites with a locked padlock. Reject certificate warnings — they are how attackers strip TLS.'**
  String get tipHttpsBody;

  /// Label for tipSensitiveTitle
  ///
  /// In en, this message translates to:
  /// **'Defer sensitive actions'**
  String get tipSensitiveTitle;

  /// Label for tipSensitiveBody
  ///
  /// In en, this message translates to:
  /// **'Avoid banking, payments, password resets and account logins until you are back on a trusted network.'**
  String get tipSensitiveBody;

  /// Label for tipDnsTitle
  ///
  /// In en, this message translates to:
  /// **'Check DNS health'**
  String get tipDnsTitle;

  /// Label for tipDnsBody
  ///
  /// In en, this message translates to:
  /// **'Public hotspots can hijack DNS. Run a DNS test from this screen to confirm responses are not being rewritten.'**
  String get tipDnsBody;

  /// Label for evilTwinPrefix
  ///
  /// In en, this message translates to:
  /// **'EVIL TWIN · {confidence}'**
  String evilTwinPrefix(String confidence);

  /// Label for whatIsEvilTwinTitle
  ///
  /// In en, this message translates to:
  /// **'What is an evil-twin?'**
  String get whatIsEvilTwinTitle;

  /// Label for whyItMattersTitle
  ///
  /// In en, this message translates to:
  /// **'Why does it matter?'**
  String get whyItMattersTitle;

  /// Label for whatWeObservedTitle
  ///
  /// In en, this message translates to:
  /// **'What we observed'**
  String get whatWeObservedTitle;

  /// Label for whatLookedLegitimateTitle
  ///
  /// In en, this message translates to:
  /// **'What looked legitimate'**
  String get whatLookedLegitimateTitle;

  /// Label for whatYouShouldDoTitle
  ///
  /// In en, this message translates to:
  /// **'What you should do'**
  String get whatYouShouldDoTitle;

  /// Label for hardeningUseWpa3OrWpa2AesStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel using the button at the top.'**
  String get hardeningUseWpa3OrWpa2AesStep1;

  /// Label for hardeningUseWpa3OrWpa2AesStep2
  ///
  /// In en, this message translates to:
  /// **'Find the wireless section: \"Wireless\", \"Wi-Fi\" or \"WLAN\".'**
  String get hardeningUseWpa3OrWpa2AesStep2;

  /// Label for hardeningUseWpa3OrWpa2AesStep3
  ///
  /// In en, this message translates to:
  /// **'Look for a security or encryption setting — usually called \"Security mode\", \"Authentication\" or \"Encryption\".'**
  String get hardeningUseWpa3OrWpa2AesStep3;

  /// Label for hardeningUseWpa3OrWpa2AesStep4
  ///
  /// In en, this message translates to:
  /// **'Choose the strongest option in this order: WPA3-Personal > WPA2/WPA3 mixed > WPA2-Personal (AES). Avoid anything labelled \"WPA-PSK\", \"TKIP\", \"WEP\" or \"Open\" — these are insecure.'**
  String get hardeningUseWpa3OrWpa2AesStep4;

  /// Label for hardeningUseWpa3OrWpa2AesStep5
  ///
  /// In en, this message translates to:
  /// **'If you set WPA3-Personal and an old device (smart bulb, printer, older phone) stops working, switch to \"WPA2/WPA3 mixed\" — that lets old gear connect while new devices still use WPA3.'**
  String get hardeningUseWpa3OrWpa2AesStep5;

  /// Label for hardeningUseWpa3OrWpa2AesStep6
  ///
  /// In en, this message translates to:
  /// **'If you have separate 2.4 GHz and 5 GHz settings, change BOTH bands.'**
  String get hardeningUseWpa3OrWpa2AesStep6;

  /// Label for hardeningUseWpa3OrWpa2AesStep7
  ///
  /// In en, this message translates to:
  /// **'Save / Apply. Your devices may briefly disconnect — they will rejoin in a few seconds.'**
  String get hardeningUseWpa3OrWpa2AesStep7;

  /// Label for hardeningUseWpa3OrWpa2AesStep8
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningUseWpa3OrWpa2AesStep8;

  /// Label for hardeningDisableWpsStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningDisableWpsStep1;

  /// Label for hardeningDisableWpsStep2
  ///
  /// In en, this message translates to:
  /// **'Find the Wireless or Wi-Fi section.'**
  String get hardeningDisableWpsStep2;

  /// Label for hardeningDisableWpsStep3
  ///
  /// In en, this message translates to:
  /// **'Look for a sub-menu called \"WPS\", \"Easy Setup\", \"Quick Connect\" or a tab inside Wireless Settings labelled WPS.'**
  String get hardeningDisableWpsStep3;

  /// Label for hardeningDisableWpsStep4
  ///
  /// In en, this message translates to:
  /// **'Switch the WPS toggle to OFF / Disabled.'**
  String get hardeningDisableWpsStep4;

  /// Label for hardeningDisableWpsStep5
  ///
  /// In en, this message translates to:
  /// **'Some routers also have a physical WPS button on the device — that will stop working too, which is the goal.'**
  String get hardeningDisableWpsStep5;

  /// Label for hardeningDisableWpsStep6
  ///
  /// In en, this message translates to:
  /// **'Save / Apply.'**
  String get hardeningDisableWpsStep6;

  /// Label for hardeningDisableWpsStep7
  ///
  /// In en, this message translates to:
  /// **'From now on, when you connect a new device just type the Wi-Fi password normally. Takes 10 extra seconds, removes a serious attack path.'**
  String get hardeningDisableWpsStep7;

  /// Label for hardeningDisableWpsStep8
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningDisableWpsStep8;

  /// Label for hardeningEnablePmfStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningEnablePmfStep1;

  /// Label for hardeningEnablePmfStep2
  ///
  /// In en, this message translates to:
  /// **'Go to the Wireless / Wi-Fi section.'**
  String get hardeningEnablePmfStep2;

  /// Label for hardeningEnablePmfStep3
  ///
  /// In en, this message translates to:
  /// **'Look in \"Advanced\" or \"Wireless Security\" for a setting called \"PMF\", \"802.11w\" or \"Management Frame Protection\".'**
  String get hardeningEnablePmfStep3;

  /// Label for hardeningEnablePmfStep4
  ///
  /// In en, this message translates to:
  /// **'Set it to \"Required\" if all your devices are recent (last ~5 years). If older devices stop seeing the network, change it to \"Optional / Capable\" — that still helps, just less strictly.'**
  String get hardeningEnablePmfStep4;

  /// Label for hardeningEnablePmfStep5
  ///
  /// In en, this message translates to:
  /// **'If you cannot find this setting at all, your router may have it baked into WPA3 mode (so completing item 2 above already covers it). In that case, tap MARK DONE here too.'**
  String get hardeningEnablePmfStep5;

  /// Label for hardeningEnablePmfStep6
  ///
  /// In en, this message translates to:
  /// **'Save / Apply.'**
  String get hardeningEnablePmfStep6;

  /// Label for hardeningEnablePmfStep7
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningEnablePmfStep7;

  /// Label for hardeningEnableGuestNetworkStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningEnableGuestNetworkStep1;

  /// Label for hardeningEnableGuestNetworkStep2
  ///
  /// In en, this message translates to:
  /// **'Find a menu called \"Guest Network\", \"Guest Wi-Fi\" or \"Multi-SSID\".'**
  String get hardeningEnableGuestNetworkStep2;

  /// Label for hardeningEnableGuestNetworkStep3
  ///
  /// In en, this message translates to:
  /// **'Enable it. Give it a different name from your main Wi-Fi — for example, if your main is \"Home\", call the guest one \"Home-Guest\".'**
  String get hardeningEnableGuestNetworkStep3;

  /// Label for hardeningEnableGuestNetworkStep4
  ///
  /// In en, this message translates to:
  /// **'Set a password. It can be simpler than your main one (guests will type it), but still 10+ characters.'**
  String get hardeningEnableGuestNetworkStep4;

  /// Label for hardeningEnableGuestNetworkStep5
  ///
  /// In en, this message translates to:
  /// **'Look for a setting called \"Client Isolation\", \"AP Isolation\" or \"Guest network isolation\". Turn it ON. This stops guest devices from talking to each other or to your private network.'**
  String get hardeningEnableGuestNetworkStep5;

  /// Label for hardeningEnableGuestNetworkStep6
  ///
  /// In en, this message translates to:
  /// **'Move your IoT devices (smart plugs, cameras, robot vacuum, smart TV) over to the guest network — connect them with the new password.'**
  String get hardeningEnableGuestNetworkStep6;

  /// Label for hardeningEnableGuestNetworkStep7
  ///
  /// In en, this message translates to:
  /// **'Save / Apply.'**
  String get hardeningEnableGuestNetworkStep7;

  /// Label for hardeningEnableGuestNetworkStep8
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningEnableGuestNetworkStep8;

  /// Label for hardeningDisableRemoteAdminStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningDisableRemoteAdminStep1;

  /// Label for hardeningDisableRemoteAdminStep2
  ///
  /// In en, this message translates to:
  /// **'Go to \"Administration\", \"System Tools\" or \"Security\".'**
  String get hardeningDisableRemoteAdminStep2;

  /// Label for hardeningDisableRemoteAdminStep3
  ///
  /// In en, this message translates to:
  /// **'Find a setting called \"Remote Management\", \"Web Access from WAN\" or \"Remote admin\".'**
  String get hardeningDisableRemoteAdminStep3;

  /// Label for hardeningDisableRemoteAdminStep4
  ///
  /// In en, this message translates to:
  /// **'Switch it OFF / Disabled.'**
  String get hardeningDisableRemoteAdminStep4;

  /// Label for hardeningDisableRemoteAdminStep5
  ///
  /// In en, this message translates to:
  /// **'While here, also check for \"Cloud / Remote App access\" (some brands have this — TP-Link Tether, Asus Router app, Mi Wi-Fi). If you do not actively use that app, turn it off too.'**
  String get hardeningDisableRemoteAdminStep5;

  /// Label for hardeningDisableRemoteAdminStep6
  ///
  /// In en, this message translates to:
  /// **'Save / Apply.'**
  String get hardeningDisableRemoteAdminStep6;

  /// Label for hardeningDisableRemoteAdminStep7
  ///
  /// In en, this message translates to:
  /// **'You can still manage your router from inside your home — only the remote / public-internet path is closed.'**
  String get hardeningDisableRemoteAdminStep7;

  /// Label for hardeningDisableRemoteAdminStep8
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningDisableRemoteAdminStep8;

  /// Label for hardeningUpdateFirmwareStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningUpdateFirmwareStep1;

  /// Label for hardeningUpdateFirmwareStep2
  ///
  /// In en, this message translates to:
  /// **'Find a menu called \"Firmware Update\", \"System Update\", \"Online Upgrade\" or \"Maintenance\".'**
  String get hardeningUpdateFirmwareStep2;

  /// Label for hardeningUpdateFirmwareStep3
  ///
  /// In en, this message translates to:
  /// **'Tap \"Check for update\" or \"Online check\". The router will look for a newer version on the vendor server.'**
  String get hardeningUpdateFirmwareStep3;

  /// Label for hardeningUpdateFirmwareStep4
  ///
  /// In en, this message translates to:
  /// **'If an update is offered, install it. The router will reboot for 2-5 minutes — do NOT unplug it during the update or it can become a paperweight.'**
  String get hardeningUpdateFirmwareStep4;

  /// Label for hardeningUpdateFirmwareStep5
  ///
  /// In en, this message translates to:
  /// **'After it comes back, go to the same menu and look for \"Auto update\" or \"Automatic upgrade\". Turn it ON if available.'**
  String get hardeningUpdateFirmwareStep5;

  /// Label for hardeningUpdateFirmwareStep6
  ///
  /// In en, this message translates to:
  /// **'Some older routers do not have online updates. In that case, note the router model from the device sticker, search the vendor website, download the latest firmware file, and use the \"Manual upload\" option in the same menu.'**
  String get hardeningUpdateFirmwareStep6;

  /// Label for hardeningUpdateFirmwareStep7
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningUpdateFirmwareStep7;

  /// Label for hardeningStrongPassphraseStep1
  ///
  /// In en, this message translates to:
  /// **'Open the admin panel.'**
  String get hardeningStrongPassphraseStep1;

  /// Label for hardeningStrongPassphraseStep2
  ///
  /// In en, this message translates to:
  /// **'Go to \"Wireless\", \"Wi-Fi\" or \"WLAN\".'**
  String get hardeningStrongPassphraseStep2;

  /// Label for hardeningStrongPassphraseStep3
  ///
  /// In en, this message translates to:
  /// **'Find the password field — labelled \"Wireless password\", \"Pre-Shared Key (PSK)\", \"Wireless Key\" or simply \"Password\".'**
  String get hardeningStrongPassphraseStep3;

  /// Label for hardeningStrongPassphraseStep4
  ///
  /// In en, this message translates to:
  /// **'Replace it with a NEW passphrase: at least 12 characters, with a mix of uppercase, lowercase, numbers and a symbol. Avoid dictionary words and personal info (birthdays, pet names).'**
  String get hardeningStrongPassphraseStep4;

  /// Label for hardeningStrongPassphraseStep5
  ///
  /// In en, this message translates to:
  /// **'A good trick: pick three unrelated words plus a number, e.g. \"correct-horse-battery-9\". Long passphrases are harder to crack than short complex ones.'**
  String get hardeningStrongPassphraseStep5;

  /// Label for hardeningStrongPassphraseStep6
  ///
  /// In en, this message translates to:
  /// **'If you have separate 2.4 GHz and 5 GHz networks, change BOTH.'**
  String get hardeningStrongPassphraseStep6;

  /// Label for hardeningStrongPassphraseStep7
  ///
  /// In en, this message translates to:
  /// **'Save / Apply. Every device will disconnect — re-enter the new password on each one.'**
  String get hardeningStrongPassphraseStep7;

  /// Label for hardeningStrongPassphraseStep8
  ///
  /// In en, this message translates to:
  /// **'Write the password down (password manager, fridge note for visitors, whatever works for you).'**
  String get hardeningStrongPassphraseStep8;

  /// Label for hardeningStrongPassphraseStep9
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap MARK DONE.'**
  String get hardeningStrongPassphraseStep9;

  /// Label for severity_critical
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get severity_critical;

  /// Label for severity_high
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get severity_high;

  /// Label for severity_medium
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get severity_medium;

  /// Label for severity_low
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get severity_low;

  /// Label for severity_info
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get severity_info;

  /// Label for rule_scan_deep_scan_active_title
  ///
  /// In en, this message translates to:
  /// **'Active probing active'**
  String get rule_scan_deep_scan_active_title;

  /// Label for rule_scan_deep_scan_active_desc
  ///
  /// In en, this message translates to:
  /// **'Deep scan is enabled, performing more intrusive network tests.'**
  String get rule_scan_deep_scan_active_desc;

  /// Label for rule_scan_deep_scan_active_rec
  ///
  /// In en, this message translates to:
  /// **'Use only on networks you own or have permission to scan.'**
  String get rule_scan_deep_scan_active_rec;

  /// Label for rule_wifi_open_network_title
  ///
  /// In en, this message translates to:
  /// **'Open network'**
  String get rule_wifi_open_network_title;

  /// Label for rule_wifi_open_network_desc
  ///
  /// In en, this message translates to:
  /// **'No encryption detected. All traffic can be sniffed in plaintext.'**
  String get rule_wifi_open_network_desc;

  /// Label for rule_wifi_open_network_rec
  ///
  /// In en, this message translates to:
  /// **'Avoid sensitive activity. Prefer trusted VPN or different network.'**
  String get rule_wifi_open_network_rec;

  /// Label for rule_wifi_wep_title
  ///
  /// In en, this message translates to:
  /// **'WEP encryption'**
  String get rule_wifi_wep_title;

  /// Label for rule_wifi_wep_desc
  ///
  /// In en, this message translates to:
  /// **'WEP is deprecated and can be cracked quickly.'**
  String get rule_wifi_wep_desc;

  /// Label for rule_wifi_wep_rec
  ///
  /// In en, this message translates to:
  /// **'Reconfigure AP to WPA2 or WPA3 immediately.'**
  String get rule_wifi_wep_rec;

  /// Label for rule_wifi_legacy_wpa_title
  ///
  /// In en, this message translates to:
  /// **'Legacy WPA'**
  String get rule_wifi_legacy_wpa_title;

  /// Label for rule_wifi_legacy_wpa_desc
  ///
  /// In en, this message translates to:
  /// **'WPA/TKIP is older and weaker against modern attack techniques.'**
  String get rule_wifi_legacy_wpa_desc;

  /// Label for rule_wifi_legacy_wpa_rec
  ///
  /// In en, this message translates to:
  /// **'Upgrade AP and clients to WPA2/WPA3.'**
  String get rule_wifi_legacy_wpa_rec;

  /// Label for rule_wifi_hidden_ssid_title
  ///
  /// In en, this message translates to:
  /// **'Hidden SSID'**
  String get rule_wifi_hidden_ssid_title;

  /// Label for rule_wifi_hidden_ssid_desc
  ///
  /// In en, this message translates to:
  /// **'Hidden SSIDs are still discoverable and may hurt compatibility.'**
  String get rule_wifi_hidden_ssid_desc;

  /// Label for rule_wifi_hidden_ssid_rec
  ///
  /// In en, this message translates to:
  /// **'Hidden SSID alone is not protection. Focus on strong encryption.'**
  String get rule_wifi_hidden_ssid_rec;

  /// Label for rule_wifi_very_weak_signal_title
  ///
  /// In en, this message translates to:
  /// **'Very weak signal'**
  String get rule_wifi_very_weak_signal_title;

  /// Label for rule_wifi_very_weak_signal_desc
  ///
  /// In en, this message translates to:
  /// **'Weak signal can indicate unstable links and spoofing susceptibility.'**
  String get rule_wifi_very_weak_signal_desc;

  /// Label for rule_wifi_very_weak_signal_rec
  ///
  /// In en, this message translates to:
  /// **'Move closer to AP or validate BSSID consistency.'**
  String get rule_wifi_very_weak_signal_rec;

  /// Label for rule_wifi_wps_enabled_title
  ///
  /// In en, this message translates to:
  /// **'WPS enabled'**
  String get rule_wifi_wps_enabled_title;

  /// Label for rule_wifi_wps_enabled_desc
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Protected Setup (WPS) is enabled. The WPS PIN mode can be brute-forced in hours, bypassing any password.'**
  String get rule_wifi_wps_enabled_desc;

  /// Label for rule_wifi_wps_enabled_rec
  ///
  /// In en, this message translates to:
  /// **'Disable WPS in your router admin panel. Use WPA2/WPA3 passphrase only.'**
  String get rule_wifi_wps_enabled_rec;

  /// Label for rule_wifi_pmf_not_enforced_title
  ///
  /// In en, this message translates to:
  /// **'Management frames unprotected'**
  String get rule_wifi_pmf_not_enforced_title;

  /// Label for rule_wifi_pmf_not_enforced_desc
  ///
  /// In en, this message translates to:
  /// **'This access point does not enforce Protected Management Frames (PMF / 802.11w), allowing deauthentication attacks.'**
  String get rule_wifi_pmf_not_enforced_desc;

  /// Label for rule_wifi_pmf_not_enforced_rec
  ///
  /// In en, this message translates to:
  /// **'Enable PMF in your router settings (often labelled \"802.11w\" or \"Management Frame Protection\").'**
  String get rule_wifi_pmf_not_enforced_rec;

  /// Label for rule_wifi_suspicious_sibling_ap_title
  ///
  /// In en, this message translates to:
  /// **'Potential Evil Twin'**
  String get rule_wifi_suspicious_sibling_ap_title;

  /// Label for rule_wifi_suspicious_sibling_ap_desc
  ///
  /// In en, this message translates to:
  /// **'A nearby access point shares this SSID but its fingerprint doesn\'t match — that\'s the pattern an attacker uses to impersonate a real Wi-Fi.'**
  String get rule_wifi_suspicious_sibling_ap_desc;

  /// Label for rule_wifi_suspicious_sibling_ap_rec
  ///
  /// In en, this message translates to:
  /// **'Don\'t enter passwords on this network until you\'ve verified the BSSID on the back of your router.'**
  String get rule_wifi_suspicious_sibling_ap_rec;

  /// Label for rule_wifi_suspicious_ssid_title
  ///
  /// In en, this message translates to:
  /// **'Suspicious network name'**
  String get rule_wifi_suspicious_ssid_title;

  /// Label for rule_wifi_suspicious_ssid_desc
  ///
  /// In en, this message translates to:
  /// **'This SSID matches common honeypot/lure patterns (e.g. \"Free WiFi\") used by attackers to trick users.'**
  String get rule_wifi_suspicious_ssid_desc;

  /// Label for rule_wifi_suspicious_ssid_rec
  ///
  /// In en, this message translates to:
  /// **'Verify this network with the venue operator before connecting. Use a VPN if you must connect.'**
  String get rule_wifi_suspicious_ssid_rec;

  /// Label for rule_wifi_high_channel_congestion_title
  ///
  /// In en, this message translates to:
  /// **'High channel congestion'**
  String get rule_wifi_high_channel_congestion_title;

  /// Label for rule_wifi_high_channel_congestion_desc
  ///
  /// In en, this message translates to:
  /// **'Heavy congestion on this channel degrades performance and connection reliability.'**
  String get rule_wifi_high_channel_congestion_desc;

  /// Label for rule_wifi_high_channel_congestion_rec
  ///
  /// In en, this message translates to:
  /// **'Ask the network admin to switch to a less congested channel.'**
  String get rule_wifi_high_channel_congestion_rec;

  /// Label for rule_wifi_only_24ghz_title
  ///
  /// In en, this message translates to:
  /// **'2.4 GHz only'**
  String get rule_wifi_only_24ghz_title;

  /// Label for rule_wifi_only_24ghz_desc
  ///
  /// In en, this message translates to:
  /// **'This network only broadcasts on the crowded 2.4 GHz band. 5 GHz offers better performance.'**
  String get rule_wifi_only_24ghz_desc;

  /// Label for rule_wifi_only_24ghz_rec
  ///
  /// In en, this message translates to:
  /// **'Enable 5 GHz band on your router for better performance.'**
  String get rule_wifi_only_24ghz_rec;

  /// Label for rule_trusted_baseline_drift_title
  ///
  /// In en, this message translates to:
  /// **'Trusted baseline drift'**
  String get rule_trusted_baseline_drift_title;

  /// Label for rule_trusted_baseline_drift_desc
  ///
  /// In en, this message translates to:
  /// **'This access point no longer matches the fingerprint you previously trusted.'**
  String get rule_trusted_baseline_drift_desc;

  /// Label for rule_trusted_baseline_drift_rec
  ///
  /// In en, this message translates to:
  /// **'Re-validate the router configuration and only re-trust if the change was intentional.'**
  String get rule_trusted_baseline_drift_rec;

  /// Label for rule_hardware_vulnerability_title
  ///
  /// In en, this message translates to:
  /// **'Vulnerable hardware'**
  String get rule_hardware_vulnerability_title;

  /// Label for rule_hardware_vulnerability_desc
  ///
  /// In en, this message translates to:
  /// **'BSSID prefix matches a known vulnerable hardware profile.'**
  String get rule_hardware_vulnerability_desc;

  /// Label for rule_hardware_vulnerability_rec
  ///
  /// In en, this message translates to:
  /// **'Check for manufacturer firmware updates addressing known CVEs for this model.'**
  String get rule_hardware_vulnerability_rec;

  /// Label for noLiveScanAvailable
  ///
  /// In en, this message translates to:
  /// **'No live scan available'**
  String get noLiveScanAvailable;

  /// Label for noLiveScanDesc
  ///
  /// In en, this message translates to:
  /// **'We don\'t have a fresh Wi-Fi scan that includes \"{ssid}\" right now, so the live signal breakdown isn\'t available. Run a new Wi-Fi scan from the Discovery tab and reopen this alert to see the full evidence.'**
  String noLiveScanDesc(String ssid);

  /// Label for outOf100Label
  ///
  /// In en, this message translates to:
  /// **'/100'**
  String get outOf100Label;

  /// Label for networkLabel
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkLabel;

  /// Label for noActivityYet
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get noActivityYet;

  /// Label for runFirstScanDesc
  ///
  /// In en, this message translates to:
  /// **'Run your first scan to populate the timeline.'**
  String get runFirstScanDesc;

  /// Label for networkContextTitle
  ///
  /// In en, this message translates to:
  /// **'Network context'**
  String get networkContextTitle;

  /// Label for networkContextHomeDesc
  ///
  /// In en, this message translates to:
  /// **'Your home, office, or known router. Strict standards apply.'**
  String get networkContextHomeDesc;

  /// Label for networkContextPublicDesc
  ///
  /// In en, this message translates to:
  /// **'Café, hotel, airport, or open hotspot. VPN/HTTPS strongly advised.'**
  String get networkContextPublicDesc;

  /// Label for networkContextGuestDesc
  ///
  /// In en, this message translates to:
  /// **'Guest segment of a known network. Natural drift expected.'**
  String get networkContextGuestDesc;

  /// Label for networkContextUnknownDesc
  ///
  /// In en, this message translates to:
  /// **'Let Torcav infer the context from passive signals.'**
  String get networkContextUnknownDesc;

  /// Label for scanVia
  ///
  /// In en, this message translates to:
  /// **'Scan via {backend}'**
  String scanVia(String backend);

  /// Label for justNow
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// Label for minutesAgo
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// Label for hoursAgo
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// Label for daysAgo
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// Label for rogueApSuspected
  ///
  /// In en, this message translates to:
  /// **'Rogue AP suspected'**
  String get rogueApSuspected;

  /// Label for deauthActivity
  ///
  /// In en, this message translates to:
  /// **'Deauth activity'**
  String get deauthActivity;

  /// Label for captivePortal
  ///
  /// In en, this message translates to:
  /// **'Captive portal'**
  String get captivePortal;

  /// Label for evilTwinDetected
  ///
  /// In en, this message translates to:
  /// **'Evil twin detected'**
  String get evilTwinDetected;

  /// Label for encryptionDowngrade
  ///
  /// In en, this message translates to:
  /// **'Encryption downgrade'**
  String get encryptionDowngrade;

  /// Label for unsupportedOp
  ///
  /// In en, this message translates to:
  /// **'Unsupported op'**
  String get unsupportedOp;

  /// Label for arpSpoofing
  ///
  /// In en, this message translates to:
  /// **'ARP spoofing'**
  String get arpSpoofing;

  /// Label for dnsHijacking
  ///
  /// In en, this message translates to:
  /// **'DNS hijacking'**
  String get dnsHijacking;

  /// Label for networksWithCount
  ///
  /// In en, this message translates to:
  /// **'Networks ({count})'**
  String networksWithCount(int count);

  /// Label for signalStability
  ///
  /// In en, this message translates to:
  /// **'Stability {stability}'**
  String signalStability(String stability);

  /// Label for metricSignal
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get metricSignal;

  /// Label for metricScoreTrend
  ///
  /// In en, this message translates to:
  /// **'Score trend'**
  String get metricScoreTrend;

  /// Label for metricChannels
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get metricChannels;

  /// Label for metricNewDevices
  ///
  /// In en, this message translates to:
  /// **'New devices'**
  String get metricNewDevices;

  /// Label for metricThreats
  ///
  /// In en, this message translates to:
  /// **'Threats'**
  String get metricThreats;

  /// Label for metricSpeed
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get metricSpeed;

  /// Label for severityCrit
  ///
  /// In en, this message translates to:
  /// **'Crit.'**
  String get severityCrit;

  /// Label for severityHighShort
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get severityHighShort;

  /// Label for severityMedShort
  ///
  /// In en, this message translates to:
  /// **'Med'**
  String get severityMedShort;

  /// Label for severityInfoShort
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get severityInfoShort;

  /// Label for hardenRouterTitle
  ///
  /// In en, this message translates to:
  /// **'Harden router'**
  String get hardenRouterTitle;

  /// Label for hardenRouterSubtitle
  ///
  /// In en, this message translates to:
  /// **'Security checklist'**
  String get hardenRouterSubtitle;

  /// Label for packetLossLabel
  ///
  /// In en, this message translates to:
  /// **'Packet loss'**
  String get packetLossLabel;

  /// Label for loadedLatencyLabel
  ///
  /// In en, this message translates to:
  /// **'Loaded latency'**
  String get loadedLatencyLabel;

  /// Label for clearHistoryTooltip
  ///
  /// In en, this message translates to:
  /// **'Clear all history'**
  String get clearHistoryTooltip;

  /// Label for whatIsThisSection
  ///
  /// In en, this message translates to:
  /// **'What is this?'**
  String get whatIsThisSection;

  /// Label for whyItMattersSection
  ///
  /// In en, this message translates to:
  /// **'Why it matters'**
  String get whyItMattersSection;

  /// Label for covShort
  ///
  /// In en, this message translates to:
  /// **'COV'**
  String get covShort;

  /// Label for sigShort
  ///
  /// In en, this message translates to:
  /// **'SIG'**
  String get sigShort;

  /// Label for motShort
  ///
  /// In en, this message translates to:
  /// **'MOT'**
  String get motShort;

  /// Label for wifiShort
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifiShort;

  /// Label for camShort
  ///
  /// In en, this message translates to:
  /// **'CAM'**
  String get camShort;

  /// Label for discardSurveyTooltip
  ///
  /// In en, this message translates to:
  /// **'Discard survey'**
  String get discardSurveyTooltip;

  /// Label for finishReviewTooltip
  ///
  /// In en, this message translates to:
  /// **'Finish & review'**
  String get finishReviewTooltip;

  /// Label for noDataAtLocation
  ///
  /// In en, this message translates to:
  /// **'No data at this location'**
  String get noDataAtLocation;

  /// Label for rssiLabel
  ///
  /// In en, this message translates to:
  /// **'RSSI'**
  String get rssiLabel;

  /// Label for statusLabel
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// Label for floorLabel
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floorLabel;

  /// Label for positionLabel
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get positionLabel;

  /// Label for samplesLabel
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get samplesLabel;

  /// Label for capturedLabel
  ///
  /// In en, this message translates to:
  /// **'Captured'**
  String get capturedLabel;

  /// Label for heatmapPermissionsTitle
  ///
  /// In en, this message translates to:
  /// **'Heatmap permissions'**
  String get heatmapPermissionsTitle;

  /// Label for realignCompassTooltip
  ///
  /// In en, this message translates to:
  /// **'Realign compass'**
  String get realignCompassTooltip;

  /// Label for exportCsvLabel
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvLabel;

  /// Label for setDeviceType
  ///
  /// In en, this message translates to:
  /// **'Set device type'**
  String get setDeviceType;

  /// Label for resetToAiLabel
  ///
  /// In en, this message translates to:
  /// **'Reset to AI label'**
  String get resetToAiLabel;

  /// Label for gatewayCaps
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get gatewayCaps;

  /// Label for identifiedCaps
  ///
  /// In en, this message translates to:
  /// **'Identified'**
  String get identifiedCaps;

  /// Label for unknownMacRestricted
  ///
  /// In en, this message translates to:
  /// **'Unknown MAC (restricted)'**
  String get unknownMacRestricted;

  /// Label for scanPortsCaps
  ///
  /// In en, this message translates to:
  /// **'Scan ports'**
  String get scanPortsCaps;

  /// Label for noOpenPortsFound
  ///
  /// In en, this message translates to:
  /// **'No open ports found'**
  String get noOpenPortsFound;

  /// Label for criticalCaps
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get criticalCaps;

  /// Label for wpsActiveCaps
  ///
  /// In en, this message translates to:
  /// **'WPS active'**
  String get wpsActiveCaps;

  /// Label for protectPdfTitle
  ///
  /// In en, this message translates to:
  /// **'Protect PDF with a password'**
  String get protectPdfTitle;

  /// Label for pdfLockedHint
  ///
  /// In en, this message translates to:
  /// **'Optional. Locked file: .torcav-pdf — open it again from Reports.'**
  String get pdfLockedHint;

  /// Label for pdfLockedLabel
  ///
  /// In en, this message translates to:
  /// **'Locked file: .torcav-pdf — open it again from Reports.'**
  String get pdfLockedLabel;

  /// Label for pdfPasswordHint
  ///
  /// In en, this message translates to:
  /// **'Password (leave empty for plain PDF)'**
  String get pdfPasswordHint;

  /// Label for pdfPasswordWarning
  ///
  /// In en, this message translates to:
  /// **'Heads up: this is lightweight obfuscation, not bank-grade encryption. It protects the file against casual leaks (cloud thumbnails, mailbox cache) but a determined attacker who has the file could still attempt to brute-force a weak password. Use a long, unique passphrase.'**
  String get pdfPasswordWarning;

  /// Button that opens a previously locked .torcav-pdf report
  ///
  /// In en, this message translates to:
  /// **'Open a locked report'**
  String get openLockedReport;

  /// Instruction in the unlock-password dialog
  ///
  /// In en, this message translates to:
  /// **'Enter the password you used when locking this file.'**
  String get unlockDialogBody;

  /// Hint for the unlock password field
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get unlockPasswordHint;

  /// Error when the unlock password is wrong or the file is not ours
  ///
  /// In en, this message translates to:
  /// **'Wrong password, or this file was not locked by Torcav.'**
  String get unlockFailed;

  /// Confirmation after a locked report was unlocked
  ///
  /// In en, this message translates to:
  /// **'Report unlocked: {path}'**
  String unlockedToast(String path);

  /// Label for understandEnable
  ///
  /// In en, this message translates to:
  /// **'I understand — enable'**
  String get understandEnable;

  /// Label for categorySignal
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get categorySignal;

  /// Label for categoryChannel
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get categoryChannel;

  /// Label for categoryBufferbloat
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat'**
  String get categoryBufferbloat;

  /// Label for categoryIsp
  ///
  /// In en, this message translates to:
  /// **'ISP throughput'**
  String get categoryIsp;

  /// Label for categoryDns
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get categoryDns;

  /// Label for categoryHealthy
  ///
  /// In en, this message translates to:
  /// **'Healthy'**
  String get categoryHealthy;

  /// Label for severityHigh
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get severityHigh;

  /// Label for severityMed
  ///
  /// In en, this message translates to:
  /// **'Med'**
  String get severityMed;

  /// Label for severityLow
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get severityLow;

  /// Label for speedDoctorActionMoveCloser
  ///
  /// In en, this message translates to:
  /// **'Move closer to router'**
  String get speedDoctorActionMoveCloser;

  /// Label for speedDoctorActionAddMesh
  ///
  /// In en, this message translates to:
  /// **'Add a mesh node'**
  String get speedDoctorActionAddMesh;

  /// Label for speedDoctorActionSwitchTo5Ghz
  ///
  /// In en, this message translates to:
  /// **'Switch to 5 GHz'**
  String get speedDoctorActionSwitchTo5Ghz;

  /// Label for speedDoctorActionChangeChannel
  ///
  /// In en, this message translates to:
  /// **'Change Wi-Fi channel'**
  String get speedDoctorActionChangeChannel;

  /// Label for speedDoctorActionMoveTo5Ghz
  ///
  /// In en, this message translates to:
  /// **'Move to 5/6 GHz band'**
  String get speedDoctorActionMoveTo5Ghz;

  /// Label for speedDoctorActionEnableQos
  ///
  /// In en, this message translates to:
  /// **'Enable router QoS'**
  String get speedDoctorActionEnableQos;

  /// Label for speedDoctorActionUpdateFirmware
  ///
  /// In en, this message translates to:
  /// **'Update router firmware'**
  String get speedDoctorActionUpdateFirmware;

  /// Label for speedDoctorActionCallIsp
  ///
  /// In en, this message translates to:
  /// **'Contact your ISP'**
  String get speedDoctorActionCallIsp;

  /// Label for speedDoctorActionRunWiredTest
  ///
  /// In en, this message translates to:
  /// **'Re-test with cable'**
  String get speedDoctorActionRunWiredTest;

  /// Label for speedDoctorActionChangeDns
  ///
  /// In en, this message translates to:
  /// **'Change DNS provider'**
  String get speedDoctorActionChangeDns;

  /// Label for speedDoctorActionEnableDoh
  ///
  /// In en, this message translates to:
  /// **'Enable DoH / DoT'**
  String get speedDoctorActionEnableDoh;

  /// Label for waitingForHistory
  ///
  /// In en, this message translates to:
  /// **'Waiting for history'**
  String get waitingForHistory;

  /// Label for noScanData
  ///
  /// In en, this message translates to:
  /// **'No scan data'**
  String get noScanData;

  /// Label for mbps
  ///
  /// In en, this message translates to:
  /// **'Mbps'**
  String get mbps;

  /// Label for primaryCauseWeakSignalTitle
  ///
  /// In en, this message translates to:
  /// **'Weak signal'**
  String get primaryCauseWeakSignalTitle;

  /// Label for primaryCauseWeakSignalDesc
  ///
  /// In en, this message translates to:
  /// **'Your device is far from the router or has too many walls in the way. Move closer or add a mesh node in this area.'**
  String get primaryCauseWeakSignalDesc;

  /// Label for primaryCauseCrowdedChannelTitle
  ///
  /// In en, this message translates to:
  /// **'Crowded channel'**
  String get primaryCauseCrowdedChannelTitle;

  /// Label for primaryCauseCrowdedChannelDesc
  ///
  /// In en, this message translates to:
  /// **'Several neighbouring access points are sharing your channel. Switching to a less crowded channel — or to 5/6 GHz — should help.'**
  String get primaryCauseCrowdedChannelDesc;

  /// Label for primaryCauseBufferbloatTitle
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat'**
  String get primaryCauseBufferbloatTitle;

  /// Label for primaryCauseBufferbloatDesc
  ///
  /// In en, this message translates to:
  /// **'Latency spikes when the link is busy. Enable QoS / SQM on your router to manage traffic spikes.'**
  String get primaryCauseBufferbloatDesc;

  /// Label for primaryCauseIspSlowTitle
  ///
  /// In en, this message translates to:
  /// **'ISP throughput limit'**
  String get primaryCauseIspSlowTitle;

  /// Label for primaryCauseIspSlowDesc
  ///
  /// In en, this message translates to:
  /// **'Your Wi-Fi link is healthy but the download speed is low. The bottleneck is most likely your internet plan or upstream provider.'**
  String get primaryCauseIspSlowDesc;

  /// Label for primaryCauseSlowDnsTitle
  ///
  /// In en, this message translates to:
  /// **'Slow DNS'**
  String get primaryCauseSlowDnsTitle;

  /// Label for primaryCauseSlowDnsDesc
  ///
  /// In en, this message translates to:
  /// **'Names take too long to resolve. Switching DNS provider or enabling DoH/DoT typically removes the delay.'**
  String get primaryCauseSlowDnsDesc;

  /// Label for primaryCauseHealthyTitle
  ///
  /// In en, this message translates to:
  /// **'Network healthy'**
  String get primaryCauseHealthyTitle;

  /// Label for primaryCauseHealthyDesc
  ///
  /// In en, this message translates to:
  /// **'No bottleneck reached an alert threshold. Your link looks fine right now.'**
  String get primaryCauseHealthyDesc;

  /// Label for diagStepReadingSignal
  ///
  /// In en, this message translates to:
  /// **'Reading signal'**
  String get diagStepReadingSignal;

  /// Label for diagStepAnalysingChannels
  ///
  /// In en, this message translates to:
  /// **'Analysing channels'**
  String get diagStepAnalysingChannels;

  /// Label for diagStepMeasuringSpeed
  ///
  /// In en, this message translates to:
  /// **'Measuring speed'**
  String get diagStepMeasuringSpeed;

  /// Label for diagStepBenchmarkingDns
  ///
  /// In en, this message translates to:
  /// **'Benchmarking DNS'**
  String get diagStepBenchmarkingDns;

  /// Label for hideDetails
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get hideDetails;

  /// Label for whatIsThisHowToFix
  ///
  /// In en, this message translates to:
  /// **'What is this? · How to fix'**
  String get whatIsThisHowToFix;

  /// Label for reviewing
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewing;

  /// Label for idle
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get idle;

  /// Label for surveyComplete
  ///
  /// In en, this message translates to:
  /// **'Survey complete'**
  String get surveyComplete;

  /// Label for coverage
  ///
  /// In en, this message translates to:
  /// **'Coverage'**
  String get coverage;

  /// Label for blindSpots
  ///
  /// In en, this message translates to:
  /// **'Blind spots'**
  String get blindSpots;

  /// Label for saveAndFinish
  ///
  /// In en, this message translates to:
  /// **'Save & finish'**
  String get saveAndFinish;

  /// Label for diagStepFinalizing
  ///
  /// In en, this message translates to:
  /// **'Finalising diagnosis'**
  String get diagStepFinalizing;

  /// Button that aborts a running diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get diagStopLabel;

  /// Header of the card showing the previously stored diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Last diagnosis'**
  String get diagLastRunTitle;

  /// Title line of the shareable diagnosis text.
  ///
  /// In en, this message translates to:
  /// **'Torcav — diagnosis report'**
  String get diagReportTitle;

  /// Field name for the network the diagnosis ran on.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get diagReportNetwork;

  /// Field name for the diagnosed root cause.
  ///
  /// In en, this message translates to:
  /// **'Primary cause'**
  String get diagReportPrimaryCause;

  /// Section header for the suggested steps.
  ///
  /// In en, this message translates to:
  /// **'Suggested steps'**
  String get diagReportActions;

  /// Field name for the DNS resolver measurement.
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get diagReportDns;

  /// Closing note of the shareable diagnosis text.
  ///
  /// In en, this message translates to:
  /// **'Note: measured on-device over Wi-Fi with the Torcav app. Readings vary with time of day and in-home conditions; for a persistent problem, the finding that repeats across several diagnoses is the meaningful one.'**
  String get diagReportDisclaimer;

  /// Button that shares the diagnosis result as text.
  ///
  /// In en, this message translates to:
  /// **'Share diagnosis'**
  String get diagShareLabel;

  /// How long ago something happened, in minutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String timeAgoMinutes(int minutes);

  /// How long ago something happened, in hours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h ago'**
  String timeAgoHours(int hours);

  /// How long ago something happened, in days.
  ///
  /// In en, this message translates to:
  /// **'{days} d ago'**
  String timeAgoDays(int days);

  /// Estimated time left in a running diagnosis.
  ///
  /// In en, this message translates to:
  /// **'~{seconds}s left'**
  String diagRemainingSeconds(int seconds);

  /// Shown on the channel step when no Wi-Fi scan data was available to analyse.
  ///
  /// In en, this message translates to:
  /// **'skipped — no scan data'**
  String get diagStepSkippedNoScan;

  /// Inline signal finding on the diagnosis progress list.
  ///
  /// In en, this message translates to:
  /// **'{rssi} dBm'**
  String diagFindingSignal(int rssi);

  /// Inline channel finding: channel number and co-channel neighbour count.
  ///
  /// In en, this message translates to:
  /// **'CH{channel} · {count} neighbours'**
  String diagFindingChannel(int channel, int count);

  /// Inline channel finding when the scan could not be refreshed, so its age is shown.
  ///
  /// In en, this message translates to:
  /// **'CH{channel} · {count} neighbours · {minutes} min ago'**
  String diagFindingChannelAged(int channel, int count, int minutes);

  /// Inline DNS finding: winning resolver and its latency.
  ///
  /// In en, this message translates to:
  /// **'{name} · {ms} ms'**
  String diagFindingDns(String name, int ms);

  /// Inline latency-under-load reading during the speed step.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms under load'**
  String diagFindingLoadedLatency(int ms);

  /// Label for heatmapPageTitle
  ///
  /// In en, this message translates to:
  /// **'Home plan + Wi-Fi heatmap'**
  String get heatmapPageTitle;

  /// Label for heatmapPageSubtitle
  ///
  /// In en, this message translates to:
  /// **'Outline, coverage, and weak zones'**
  String get heatmapPageSubtitle;

  /// Label for heatmapHistoryTooltip
  ///
  /// In en, this message translates to:
  /// **'Open saved surveys'**
  String get heatmapHistoryTooltip;

  /// Label for heatmapThemeToggleTooltip
  ///
  /// In en, this message translates to:
  /// **'Toggle view (Blueprint / Neon)'**
  String get heatmapThemeToggleTooltip;

  /// Label for heatmapSamplesShort
  ///
  /// In en, this message translates to:
  /// **'samples'**
  String get heatmapSamplesShort;

  /// Label for heatmapRestartSurvey
  ///
  /// In en, this message translates to:
  /// **'Restart survey'**
  String get heatmapRestartSurvey;

  /// Label for heatmapRenameSurvey
  ///
  /// In en, this message translates to:
  /// **'Rename survey'**
  String get heatmapRenameSurvey;

  /// Label for heatmapShareHeatmap
  ///
  /// In en, this message translates to:
  /// **'Share heatmap'**
  String get heatmapShareHeatmap;

  /// Label for heatmapRenameDialogTitle
  ///
  /// In en, this message translates to:
  /// **'Rename survey'**
  String get heatmapRenameDialogTitle;

  /// Label for heatmapSave
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get heatmapSave;

  /// Label for heatmapShareSubject
  ///
  /// In en, this message translates to:
  /// **'My Torcav AR Wi-Fi scan'**
  String get heatmapShareSubject;

  /// Label for heatmapShareText
  ///
  /// In en, this message translates to:
  /// **'I just mapped my home Wi-Fi with Torcav! Check out the dead zones. Find out why your internet is slow and download Torcav today: torcav.com'**
  String get heatmapShareText;

  /// Label for heatmapSamplesLabel
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get heatmapSamplesLabel;

  /// Label for heatmapAvgSignalLabel
  ///
  /// In en, this message translates to:
  /// **'Avg signal'**
  String get heatmapAvgSignalLabel;

  /// Label for heatmapNotAvailable
  ///
  /// In en, this message translates to:
  /// **'Not ready'**
  String get heatmapNotAvailable;

  /// Label for heatmapNoSurveyYetTitle
  ///
  /// In en, this message translates to:
  /// **'Start a survey'**
  String get heatmapNoSurveyYetTitle;

  /// Label for heatmapNoSurveyYetBody
  ///
  /// In en, this message translates to:
  /// **'Start a walkthrough first. The result view will then show the outline and heatmap together.'**
  String get heatmapNoSurveyYetBody;

  /// Label for heatmapWalkToBeginTitle
  ///
  /// In en, this message translates to:
  /// **'Start walking'**
  String get heatmapWalkToBeginTitle;

  /// Label for heatmapWalkToBeginBody
  ///
  /// In en, this message translates to:
  /// **'The trail and signal points appear as you take a few steps in each room.'**
  String get heatmapWalkToBeginBody;

  /// Label for heatmapStartSurvey
  ///
  /// In en, this message translates to:
  /// **'Start survey'**
  String get heatmapStartSurvey;

  /// Label for heatmapNewSurveyDialogTitle
  ///
  /// In en, this message translates to:
  /// **'New survey'**
  String get heatmapNewSurveyDialogTitle;

  /// Label for heatmapDefaultSessionName
  ///
  /// In en, this message translates to:
  /// **'Survey {time}'**
  String heatmapDefaultSessionName(String time);

  /// Label for heatmapSessionNameField
  ///
  /// In en, this message translates to:
  /// **'Survey name'**
  String get heatmapSessionNameField;

  /// Label for heatmapNewSurveyHint
  ///
  /// In en, this message translates to:
  /// **'Once the survey starts, signal samples are added automatically as you move. Switch to AR if you want a stronger room outline.'**
  String get heatmapNewSurveyHint;

  /// Label for heatmapSavedSurveysTitle
  ///
  /// In en, this message translates to:
  /// **'Saved surveys'**
  String get heatmapSavedSurveysTitle;

  /// Label for heatmapNoSavedSurveys
  ///
  /// In en, this message translates to:
  /// **'No saved surveys yet.'**
  String get heatmapNoSavedSurveys;

  /// Label for heatmapSavedSurveySubtitle
  ///
  /// In en, this message translates to:
  /// **'{samples} samples · {weak} weak zones · {timestamp}'**
  String heatmapSavedSurveySubtitle(int samples, int weak, String timestamp);

  /// Label for heatmapDeleteSurveyTooltip
  ///
  /// In en, this message translates to:
  /// **'Delete survey'**
  String get heatmapDeleteSurveyTooltip;

  /// Label for channelShort
  ///
  /// In en, this message translates to:
  /// **'CH {channel}'**
  String channelShort(int channel);

  /// Label for langEnglish
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// Label for langTurkish
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get langTurkish;

  /// Label for langKurdish
  ///
  /// In en, this message translates to:
  /// **'Kurdî'**
  String get langKurdish;

  /// Label for langGerman
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get langGerman;

  /// Label for startNowCaps
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startNowCaps;

  /// Section title for fix instructions in evidence card
  ///
  /// In en, this message translates to:
  /// **'How to fix'**
  String get howToFixSection;

  /// Title of dialog when user tries to exit an active survey
  ///
  /// In en, this message translates to:
  /// **'End survey?'**
  String get endSurveyDialogTitle;

  /// Body of end survey dialog when recording
  ///
  /// In en, this message translates to:
  /// **'Your current survey data will be lost if you discard it. Save or Discard?'**
  String get endSurveyDialogBody;

  /// Body of end survey dialog when reviewing
  ///
  /// In en, this message translates to:
  /// **'Exit session review?'**
  String get endSurveyReviewBody;

  /// Button label to discard a survey
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardAction;

  /// Button label to exit review
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitAction;

  /// Button label to continue with an action
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// Title of confirm discard dialog in HUD
  ///
  /// In en, this message translates to:
  /// **'Discard survey?'**
  String get discardSurveyDialogTitle;

  /// Body text of discard survey confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'All recorded data for this session will be permanently deleted.'**
  String get discardSurveyDialogBody;

  /// Label for the auto-sampling distance slider in heatmap settings
  ///
  /// In en, this message translates to:
  /// **'Auto-sampling Distance'**
  String get autoSamplingDistance;

  /// Label for the appearance section in heatmap settings
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceLabel;

  /// Button label to clear channel scan history
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistoryAction;

  /// Title of data usage warning dialog before speed test
  ///
  /// In en, this message translates to:
  /// **'Data usage warning'**
  String get dataUsageWarningTitle;

  /// Body of data usage warning dialog
  ///
  /// In en, this message translates to:
  /// **'This speed test downloads ~300–500 MB of data. If you are on a mobile/metered connection this may incur charges or consume your data allowance.'**
  String get dataUsageWarningBody;

  /// Interpretation card title for excellent latency
  ///
  /// In en, this message translates to:
  /// **'Latency: {ms} ms — Excellent'**
  String latencyExcellentTitle(String ms);

  /// Interpretation card title for good latency
  ///
  /// In en, this message translates to:
  /// **'Latency: {ms} ms — Good'**
  String latencyGoodTitle(String ms);

  /// Interpretation card title for acceptable latency
  ///
  /// In en, this message translates to:
  /// **'Latency: {ms} ms — Acceptable'**
  String latencyAcceptableTitle(String ms);

  /// Interpretation card title for high latency
  ///
  /// In en, this message translates to:
  /// **'Latency: {ms} ms — High'**
  String latencyHighTitle(String ms);

  /// Interpretation body for excellent latency
  ///
  /// In en, this message translates to:
  /// **'Near-instant response. Ideal for gaming, video calls, and real-time apps.'**
  String get latencyExcellentBody;

  /// Interpretation body for good latency
  ///
  /// In en, this message translates to:
  /// **'Good for video calls and streaming. Most apps will feel responsive.'**
  String get latencyGoodBody;

  /// Interpretation body for acceptable latency
  ///
  /// In en, this message translates to:
  /// **'Fine for browsing and streaming, but video calls may have slight delays.'**
  String get latencyAcceptableBody;

  /// Interpretation body for high latency
  ///
  /// In en, this message translates to:
  /// **'Noticeable lag. Video calls and gaming may feel sluggish. Try moving closer to your router.'**
  String get latencyHighBody;

  /// Interpretation card title for stable jitter
  ///
  /// In en, this message translates to:
  /// **'Jitter: {ms} ms — Stable'**
  String jitterStableTitle(String ms);

  /// Interpretation card title for good jitter
  ///
  /// In en, this message translates to:
  /// **'Jitter: {ms} ms — Good'**
  String jitterGoodTitle(String ms);

  /// Interpretation card title for moderate jitter
  ///
  /// In en, this message translates to:
  /// **'Jitter: {ms} ms — Moderate'**
  String jitterModerateTitle(String ms);

  /// Interpretation card title for unstable jitter
  ///
  /// In en, this message translates to:
  /// **'Jitter: {ms} ms — Unstable'**
  String jitterUnstableTitle(String ms);

  /// Interpretation body for stable jitter
  ///
  /// In en, this message translates to:
  /// **'Very consistent connection. Your packets arrive with minimal timing variation.'**
  String get jitterStableBody;

  /// Interpretation body for good jitter
  ///
  /// In en, this message translates to:
  /// **'Stable enough for calls and streaming. Minor variation is normal on Wi-Fi.'**
  String get jitterGoodBody;

  /// Interpretation body for moderate jitter
  ///
  /// In en, this message translates to:
  /// **'Some inconsistency detected. Voice calls may sound choppy during spikes.'**
  String get jitterModerateBody;

  /// Interpretation body for unstable jitter
  ///
  /// In en, this message translates to:
  /// **'High variation — audio and video calls will likely break up. This can be caused by interference or a congested channel.'**
  String get jitterUnstableBody;

  /// Interpretation card title for fast download
  ///
  /// In en, this message translates to:
  /// **'Download: {mbps} Mbps — Fast'**
  String downloadFastTitle(String mbps);

  /// Interpretation card title for good download
  ///
  /// In en, this message translates to:
  /// **'Download: {mbps} Mbps — Good'**
  String downloadGoodTitle(String mbps);

  /// Interpretation card title for moderate download
  ///
  /// In en, this message translates to:
  /// **'Download: {mbps} Mbps — Moderate'**
  String downloadModerateTitle(String mbps);

  /// Interpretation card title for slow download
  ///
  /// In en, this message translates to:
  /// **'Download: {mbps} Mbps — Slow'**
  String downloadSlowTitle(String mbps);

  /// Interpretation body for fast download
  ///
  /// In en, this message translates to:
  /// **'Handles {streams}+ simultaneous HD streams with ease. Great for large households.'**
  String downloadFastBody(int streams);

  /// Interpretation body for good download
  ///
  /// In en, this message translates to:
  /// **'Supports {streams} simultaneous HD streams. Good for most households.'**
  String downloadGoodBody(int streams);

  /// Interpretation body for moderate download
  ///
  /// In en, this message translates to:
  /// **'Enough for browsing and one or two SD streams. Large downloads will be slow.'**
  String get downloadModerateBody;

  /// Interpretation body for slow download
  ///
  /// In en, this message translates to:
  /// **'Very limited. Consider moving closer to your router or checking for interference.'**
  String get downloadSlowBody;

  /// Interpretation card title for fast upload
  ///
  /// In en, this message translates to:
  /// **'Upload: {mbps} Mbps — Fast'**
  String uploadFastTitle(String mbps);

  /// Interpretation card title for good upload
  ///
  /// In en, this message translates to:
  /// **'Upload: {mbps} Mbps — Good'**
  String uploadGoodTitle(String mbps);

  /// Interpretation card title for limited upload
  ///
  /// In en, this message translates to:
  /// **'Upload: {mbps} Mbps — Limited'**
  String uploadLimitedTitle(String mbps);

  /// Interpretation card title for slow upload
  ///
  /// In en, this message translates to:
  /// **'Upload: {mbps} Mbps — Slow'**
  String uploadSlowTitle(String mbps);

  /// Interpretation body for fast upload
  ///
  /// In en, this message translates to:
  /// **'Excellent for video conferencing, cloud backups, and live streaming.'**
  String get uploadFastBody;

  /// Interpretation body for good upload
  ///
  /// In en, this message translates to:
  /// **'Good for video calls and sharing files. Cloud uploads will be reasonable.'**
  String get uploadGoodBody;

  /// Interpretation body for limited upload
  ///
  /// In en, this message translates to:
  /// **'Enough for basic video calls. Large file uploads will take a while.'**
  String get uploadLimitedBody;

  /// Interpretation body for slow upload
  ///
  /// In en, this message translates to:
  /// **'Very slow upload. Live video and cloud sync will struggle.'**
  String get uploadSlowBody;

  /// Interpretation card title for zero packet loss
  ///
  /// In en, this message translates to:
  /// **'Packet loss: 0% — perfect'**
  String get packetLossPerfectTitle;

  /// Interpretation card title for minimal packet loss
  ///
  /// In en, this message translates to:
  /// **'Packet Loss: {pct}% — Minimal'**
  String packetLossMinimalTitle(String pct);

  /// Interpretation card title for high packet loss
  ///
  /// In en, this message translates to:
  /// **'Packet Loss: {pct}% — High'**
  String packetLossHighTitle(String pct);

  /// Interpretation body for zero packet loss
  ///
  /// In en, this message translates to:
  /// **'Solid connection. No data packets were lost during the assessment.'**
  String get packetLossPerfectBody;

  /// Interpretation body for minimal packet loss
  ///
  /// In en, this message translates to:
  /// **'Very minor loss. Likely unnoticeable for most activities.'**
  String get packetLossMinimalBody;

  /// Interpretation body for high packet loss
  ///
  /// In en, this message translates to:
  /// **'Data is being dropped. This causes stuttering in calls and gaming. Check for Wi-Fi interference.'**
  String get packetLossHighBody;

  /// Loaded latency title for excellent grade
  ///
  /// In en, this message translates to:
  /// **'Loaded Latency: {ms} ms — Excellent'**
  String loadedLatencyExcellentTitle(String ms);

  /// Loaded latency title for good grade
  ///
  /// In en, this message translates to:
  /// **'Loaded Latency: {ms} ms — Good'**
  String loadedLatencyGoodTitle(String ms);

  /// Loaded latency title for fair grade
  ///
  /// In en, this message translates to:
  /// **'Loaded Latency: {ms} ms — Fair'**
  String loadedLatencyFairTitle(String ms);

  /// Loaded latency title for poor grade
  ///
  /// In en, this message translates to:
  /// **'Loaded Latency: {ms} ms — Poor'**
  String loadedLatencyPoorTitle(String ms);

  /// Loaded latency body for excellent grade
  ///
  /// In en, this message translates to:
  /// **'Your network stays responsive even when downloading. Excellent router quality.'**
  String get loadedLatencyExcellentBody;

  /// Loaded latency body for good grade
  ///
  /// In en, this message translates to:
  /// **'Response time increases slightly under load, but stays very usable.'**
  String get loadedLatencyGoodBody;

  /// Loaded latency body for fair grade
  ///
  /// In en, this message translates to:
  /// **'Noticeable delay when others are using the network. Gaming while downloading may suffer.'**
  String get loadedLatencyFairBody;

  /// Loaded latency body for poor grade
  ///
  /// In en, this message translates to:
  /// **'High Bufferbloat. Connection becomes unresponsive during large downloads. Consider enabling QoS on your router.'**
  String get loadedLatencyPoorBody;

  /// Label for the bufferbloat grade card
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat grade'**
  String get bufferbloatGradeLabel;

  /// Description for bufferbloat grade A
  ///
  /// In en, this message translates to:
  /// **'Excellent bufferbloat control. Your router keeps latency low even under heavy load.'**
  String get bufferbloatGradeA;

  /// Description for bufferbloat grade B
  ///
  /// In en, this message translates to:
  /// **'Good bufferbloat. Minor latency increase under load — most users won\'t notice.'**
  String get bufferbloatGradeB;

  /// Description for bufferbloat grade C
  ///
  /// In en, this message translates to:
  /// **'Moderate bufferbloat. Gaming and video calls may lag when others are downloading.'**
  String get bufferbloatGradeC;

  /// Description for bufferbloat grade D
  ///
  /// In en, this message translates to:
  /// **'Poor bufferbloat. Connection becomes sluggish under load. Enable QoS on your router.'**
  String get bufferbloatGradeD;

  /// Description for bufferbloat grade E
  ///
  /// In en, this message translates to:
  /// **'Severe bufferbloat. Real-time apps will fail during concurrent downloads.'**
  String get bufferbloatGradeE;

  /// Description for bufferbloat grade F
  ///
  /// In en, this message translates to:
  /// **'Critical bufferbloat. Your router does not control queue depth. Upgrade firmware or hardware.'**
  String get bufferbloatGradeF;

  /// Disclaimer shown after speed test results
  ///
  /// In en, this message translates to:
  /// **'Results reflect speed to Cloudflare\'s nearest server and are affected by Wi-Fi, device hardware, and PoP distance. They are not a direct measure of your ISP contract speed.'**
  String get speedTestDisclaimer;

  /// Button label to clear all speed test history
  ///
  /// In en, this message translates to:
  /// **'Clear all history'**
  String get clearAllHistoryAction;

  /// Confirmation body for deleting all speed test history
  ///
  /// In en, this message translates to:
  /// **'Delete all speed test records? This cannot be undone.'**
  String get deleteAllHistoryConfirm;

  /// Confirm button label to delete all items
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get deleteAllAction;

  /// Question shown in trust badge sheet explaining why a device has a trust level
  ///
  /// In en, this message translates to:
  /// **'WHY IS THIS {level}?'**
  String whyIsThisLabel(String level);

  /// Shown when a device has no specific trust concerns logged
  ///
  /// In en, this message translates to:
  /// **'No specific concerns logged for this device. The badge reflects an aggregate score.'**
  String get noSpecificConcerns;

  /// Section label for remediation steps in host trust sheet
  ///
  /// In en, this message translates to:
  /// **'What to do'**
  String get whatToDoLabel;

  /// Trust level label for safe hosts
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get trustLevelSafe;

  /// Trust level label for hosts that need caution
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get trustLevelCaution;

  /// Trust level label for risky hosts
  ///
  /// In en, this message translates to:
  /// **'Risky'**
  String get trustLevelRisky;

  /// Title of wipe all data confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Wipe all data'**
  String get wipeAllDialogTitle;

  /// Body of wipe all data confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all local scan history, speed test records, security events, channel ratings and in-memory snapshots. This action cannot be undone.'**
  String get wipeAllDialogBody;

  /// Confirm button label for wipe all data dialog
  ///
  /// In en, this message translates to:
  /// **'Wipe all'**
  String get wipeAllAction;

  /// Snackbar message shown after all data is wiped
  ///
  /// In en, this message translates to:
  /// **'All local data wiped.'**
  String get allDataWiped;

  /// Label for system default language option in settings
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// Display value for port scan timeout slider
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String portScanTimeoutMs(int ms);

  /// Section header for the legend panel in topology info sheet
  ///
  /// In en, this message translates to:
  /// **'Legend & nodes'**
  String get legendAndNodes;

  /// Legend tile label for gateway/router node
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get legendGateway;

  /// Legend tile description for gateway node
  ///
  /// In en, this message translates to:
  /// **'Central network entry point'**
  String get legendGatewayDesc;

  /// Legend tile label for access point node
  ///
  /// In en, this message translates to:
  /// **'Access point'**
  String get legendAccessPoint;

  /// Legend tile description for access point node
  ///
  /// In en, this message translates to:
  /// **'WiFi signal distributor'**
  String get legendAccessPointDesc;

  /// Legend tile label for mobile device node
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get legendMobile;

  /// Legend tile description for mobile device node
  ///
  /// In en, this message translates to:
  /// **'Personal handheld devices'**
  String get legendMobileDesc;

  /// Legend tile label for IoT device node
  ///
  /// In en, this message translates to:
  /// **'IoT'**
  String get legendIot;

  /// Legend tile description for IoT device node
  ///
  /// In en, this message translates to:
  /// **'Smart home & sensors'**
  String get legendIotDesc;

  /// Legend tile label for generic device node
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get legendDevice;

  /// Legend tile description for generic device node
  ///
  /// In en, this message translates to:
  /// **'Computers, TVs, etc.'**
  String get legendDeviceDesc;

  /// Survey pilot card label for idle stage
  ///
  /// In en, this message translates to:
  /// **'Standby'**
  String get surveyStageStandby;

  /// Survey pilot card label for calibration stage
  ///
  /// In en, this message translates to:
  /// **'Initializing'**
  String get surveyStageInitializing;

  /// Survey pilot card label for coverage sweep stage
  ///
  /// In en, this message translates to:
  /// **'Sweep rooms'**
  String get surveyStageSweepRooms;

  /// Survey pilot card label for weak zone review stage
  ///
  /// In en, this message translates to:
  /// **'Weak zone'**
  String get surveyStageWeakZone;

  /// Survey pilot card label for wrap up stage
  ///
  /// In en, this message translates to:
  /// **'Wrap up'**
  String get surveyStageWrapUp;

  /// Survey pilot card label for review stage
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get surveyStageReview;

  /// Section header for connection types in topology info sheet
  ///
  /// In en, this message translates to:
  /// **'Connection types'**
  String get connectionTypesHeader;

  /// Connection type label for solid blue line
  ///
  /// In en, this message translates to:
  /// **'Solid line (blue)'**
  String get connTypeSolidLineLabel;

  /// Connection type description for solid blue line
  ///
  /// In en, this message translates to:
  /// **'High-speed wired Ethernet connection'**
  String get connTypeSolidLineDesc;

  /// Connection type label for glowing gradient
  ///
  /// In en, this message translates to:
  /// **'Glowing gradient (cyan)'**
  String get connTypeGradientLabel;

  /// Connection type description for glowing gradient
  ///
  /// In en, this message translates to:
  /// **'Wireless WiFi connection'**
  String get connTypeGradientDesc;

  /// Connection type label for pulsing data point
  ///
  /// In en, this message translates to:
  /// **'Pulsing data point'**
  String get connTypePulsingLabel;

  /// Connection type description for pulsing data point
  ///
  /// In en, this message translates to:
  /// **'Active traffic detected on the link'**
  String get connTypePulsingDesc;

  /// Center label on speedometer arc during upload phase
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadLabel;

  /// Center label on speedometer arc during download phase
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadLabel;

  /// Semantics label for speedometer when idle
  ///
  /// In en, this message translates to:
  /// **'Speed test gauge. Tap to start.'**
  String get speedTestSemanticsIdle;

  /// Semantics label for speedometer while running
  ///
  /// In en, this message translates to:
  /// **'Speed test running — {mbps} Mbps download. Tap to stop.'**
  String speedTestSemanticsRunning(String mbps);

  /// Semantics label for speedometer after completion
  ///
  /// In en, this message translates to:
  /// **'Speed test complete — {dl} Mbps download, {ul} Mbps upload.'**
  String speedTestSemanticsComplete(String dl, String ul);

  /// Banner title when measurement is locked due to no Wi-Fi
  ///
  /// In en, this message translates to:
  /// **'Measurement locked'**
  String get measurementLockedTitle;

  /// Banner body when no Wi-Fi is connected
  ///
  /// In en, this message translates to:
  /// **'Connect to a Wi-Fi network to lock the survey target.'**
  String get measurementLockNoWifi;

  /// Banner body when disconnected from survey BSSID
  ///
  /// In en, this message translates to:
  /// **'Reconnect to {bssid} to resume sampling.'**
  String measurementLockReconnect(String bssid);

  /// Banner title when RSSI signal is stale
  ///
  /// In en, this message translates to:
  /// **'Waiting for fresh signal'**
  String get waitingForSignalTitle;

  /// Banner body when RSSI signal is stale
  ///
  /// In en, this message translates to:
  /// **'RSSI is older than 3 seconds. Walk briefly or hold position for a new scan.'**
  String get waitingForSignalBody;

  /// Banner title when signal is below threshold
  ///
  /// In en, this message translates to:
  /// **'Signal dropped'**
  String get signalDroppedTitle;

  /// Banner body when signal is below threshold
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi signal is below -85dBm. Move closer to the Access Point.'**
  String get signalDroppedBody;

  /// Banner title when compass drift is detected
  ///
  /// In en, this message translates to:
  /// **'Compass drift detected'**
  String get compassDriftTitle;

  /// Banner body for magnetic interference / compass drift
  ///
  /// In en, this message translates to:
  /// **'Magnetic interference found. Walk in a figure-8 or tap Realign.'**
  String get measurementLockMagnetic;

  /// Banner title when AR origin not yet placed
  ///
  /// In en, this message translates to:
  /// **'Place survey origin'**
  String get placeSurveyOriginTitle;

  /// Banner body when AR origin not placed
  ///
  /// In en, this message translates to:
  /// **'Tap a detected plane to anchor the AR survey before recording points.'**
  String get measurementLockAnchor;

  /// Banner title when motion tracking is lost
  ///
  /// In en, this message translates to:
  /// **'Tracking lost'**
  String get trackingLostTitle;

  /// Banner body when motion tracking is lost
  ///
  /// In en, this message translates to:
  /// **'Motion tracking is unavailable. Move slowly until tracking returns.'**
  String get measurementLockTracking;

  /// Label shown on the ready banner to finish the scan
  ///
  /// In en, this message translates to:
  /// **'Tap to finish scan'**
  String get readyBannerTapFinish;

  /// SSID chip lock state label
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get ssidChipLock;

  /// SSID chip hold state label
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get ssidChipHold;

  /// Guidance pill stage label for idle
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get guidanceStageIdle;

  /// Guidance pill stage label for initializing
  ///
  /// In en, this message translates to:
  /// **'Initializing'**
  String get guidanceStageInitializing;

  /// Guidance pill stage label for coverage sweep
  ///
  /// In en, this message translates to:
  /// **'Mapping signal'**
  String get guidanceStageMappingSignal;

  /// Guidance pill stage label for weak zone review
  ///
  /// In en, this message translates to:
  /// **'Scanning weak zones'**
  String get guidanceStageScanningWeakZones;

  /// Guidance pill stage label for wrap up
  ///
  /// In en, this message translates to:
  /// **'Ready to Finish'**
  String get guidanceStageReadyToFinish;

  /// Guidance pill stage label for review
  ///
  /// In en, this message translates to:
  /// **'Reviewing'**
  String get guidanceStageReviewing;

  /// Hint shown when user taps empty area in signal probe overlay
  ///
  /// In en, this message translates to:
  /// **'Try tapping closer to a captured signal point.'**
  String get signalProbeHint;

  /// Security type label for open (unencrypted) Wi-Fi networks
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get wifiSecurityOpen;

  /// Body text explaining permissions needed for new heatmap session
  ///
  /// In en, this message translates to:
  /// **'To generate accurate heatmaps and map your network coverage, Torcav requires access to certain device features:'**
  String get newSessionPermissionsBody;

  /// Permission item: location access for heatmap
  ///
  /// In en, this message translates to:
  /// **'Location (to map signal to coordinates)'**
  String get newSessionPermLocation;

  /// Permission item: camera for heatmap
  ///
  /// In en, this message translates to:
  /// **'Camera (optional, for visual mapping features)'**
  String get newSessionPermCamera;

  /// Description for MAC address masking toggle in reports page
  ///
  /// In en, this message translates to:
  /// **'Masks last 3 octets (XX:XX:XX) before export'**
  String get reportsMacMaskDesc;

  /// Subject/name used when sharing a scan report
  ///
  /// In en, this message translates to:
  /// **'Torcav scan report'**
  String get reportsShareSubject;

  /// Message shown when selected export category has no data
  ///
  /// In en, this message translates to:
  /// **'No data in \"{label}\" yet.'**
  String exportNoDataYet(String label);

  /// Email/share subject for local data export
  ///
  /// In en, this message translates to:
  /// **'Torcav local data export'**
  String get exportSubject;

  /// Error message when export fails
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailedError(String error);

  /// Speedometer idle state label prompting to start test
  ///
  /// In en, this message translates to:
  /// **'Tap to start'**
  String get tapToStart;

  /// Speedometer running state label prompting to stop test
  ///
  /// In en, this message translates to:
  /// **'Tap to stop'**
  String get tapToStop;

  /// SSID chip fallback label when no SSID is known
  ///
  /// In en, this message translates to:
  /// **'Live Wi-Fi'**
  String get liveWifi;

  /// Title for the signal probe overlay
  ///
  /// In en, this message translates to:
  /// **'Signal probe'**
  String get signalProbeTitle;

  /// Signal status: optimal
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get statusOptimal;

  /// Signal status: fair
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get statusFair;

  /// Signal status: critical
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get statusCritical;

  /// Label for daysCount
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String daysCount(int count);

  /// Label for secondsCount
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String secondsCount(int count);

  /// Label for millisecondsCount
  ///
  /// In en, this message translates to:
  /// **'{count} ms'**
  String millisecondsCount(int count);

  /// English language
  ///
  /// In en, this message translates to:
  /// **'English 🇺🇸'**
  String get languageEnglish;

  /// Turkish language
  ///
  /// In en, this message translates to:
  /// **'Türkçe 🇹🇷'**
  String get languageTurkish;

  /// Kurdish language
  ///
  /// In en, this message translates to:
  /// **'Kurdî ☀️'**
  String get languageKurdish;

  /// German language
  ///
  /// In en, this message translates to:
  /// **'Deutsch 🇩🇪'**
  String get languageGerman;

  /// Label for sdWeakSignalWhatIs
  ///
  /// In en, this message translates to:
  /// **'Signal strength (RSSI) measures how loudly your device hears the router. Below about −70 dBm, Wi-Fi has to drop to slower, more redundant encodings to stay reliable.'**
  String get sdWeakSignalWhatIs;

  /// Label for sdWeakSignalWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'A weak signal forces the radio into low-rate modes. Even if your internet plan is fast, the Wi-Fi link itself becomes the ceiling — downloads stall, video calls drop, and pages take longer.'**
  String get sdWeakSignalWhyItMatters;

  /// Label for sdWeakSignalHowToFix1
  ///
  /// In en, this message translates to:
  /// **'Move closer to the router or to a less obstructed spot.'**
  String get sdWeakSignalHowToFix1;

  /// Label for sdWeakSignalHowToFix2
  ///
  /// In en, this message translates to:
  /// **'Add a mesh node / Wi-Fi extender in this area.'**
  String get sdWeakSignalHowToFix2;

  /// Label for sdWeakSignalHowToFix3
  ///
  /// In en, this message translates to:
  /// **'If your router supports 5 GHz or 6 GHz on this SSID, use that band when you are in line-of-sight of it.'**
  String get sdWeakSignalHowToFix3;

  /// Label for sdWeakSignalHowToFix4
  ///
  /// In en, this message translates to:
  /// **'Check that the router is not buried inside a cabinet, behind a TV, or next to a microwave.'**
  String get sdWeakSignalHowToFix4;

  /// Label for sdWeakSignalEstimate
  ///
  /// In en, this message translates to:
  /// **'Estimated gain: up to +{gain} Mbps download if you can pull the device closer to the router.'**
  String sdWeakSignalEstimate(String gain);

  /// Label for sdCrowdedChannelWhatIs
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi channels are shared spectrum. When several nearby access points transmit on the same channel, they have to take turns — air-time is split between all of them, including yours.'**
  String get sdCrowdedChannelWhatIs;

  /// Label for sdCrowdedChannelWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'On a crowded channel your throughput drops even when no one in your home is using the network. The radio is healthy, but it has to wait for its turn to talk.'**
  String get sdCrowdedChannelWhyItMatters;

  /// Label for sdCrowdedChannelHowToFix1
  ///
  /// In en, this message translates to:
  /// **'Open the router admin page and switch the Wi-Fi channel manually (Channel Rating in the app suggests the cleanest one).'**
  String get sdCrowdedChannelHowToFix1;

  /// Label for sdCrowdedChannelHowToFix2
  ///
  /// In en, this message translates to:
  /// **'On 2.4 GHz, prefer channels 1 / 6 / 11 — they do not overlap.'**
  String get sdCrowdedChannelHowToFix2;

  /// Label for sdCrowdedChannelHowToFix3
  ///
  /// In en, this message translates to:
  /// **'If your router supports 5 GHz or 6 GHz, move the device to that band: there are far more clean channels available.'**
  String get sdCrowdedChannelHowToFix3;

  /// Label for sdCrowdedChannelHowToFix4
  ///
  /// In en, this message translates to:
  /// **'For dual-band routers, give each band its own SSID so devices stop flipping back to a crowded 2.4 GHz channel.'**
  String get sdCrowdedChannelHowToFix4;

  /// Label for sdCrowdedChannelEstimate
  ///
  /// In en, this message translates to:
  /// **'Estimated gain: up to +{gain} Mbps download after switching to a quieter channel.'**
  String sdCrowdedChannelEstimate(String gain);

  /// Label for sdBufferbloatWhatIs
  ///
  /// In en, this message translates to:
  /// **'Bufferbloat is the latency that builds up inside your router\'s send buffers when the link is fully loaded — typical packets have to queue behind a backlog of bulk traffic.'**
  String get sdBufferbloatWhatIs;

  /// Label for sdBufferbloatWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'Your download speed can look great while a file is in flight, but voice calls jitter, video conferences freeze, and games lag — anything time-sensitive is held up behind the queue.'**
  String get sdBufferbloatWhyItMatters;

  /// Label for sdBufferbloatHowToFix1
  ///
  /// In en, this message translates to:
  /// **'Enable QoS / SQM (sometimes called \"Smart Queue Management\" or \"Adaptive QoS\") in your router admin page.'**
  String get sdBufferbloatHowToFix1;

  /// Label for sdBufferbloatHowToFix2
  ///
  /// In en, this message translates to:
  /// **'Update the router firmware — modern firmware ships better queue discipline by default.'**
  String get sdBufferbloatHowToFix2;

  /// Label for sdBufferbloatHowToFix3
  ///
  /// In en, this message translates to:
  /// **'If the router is many years old and lacks SQM, replacing it with a recent model is often the only real fix.'**
  String get sdBufferbloatHowToFix3;

  /// Label for sdBufferbloatHowToFix4
  ///
  /// In en, this message translates to:
  /// **'Cap upload bandwidth in the router slightly below your real plan (e.g. 90%) so the queue lives on the router, not at the ISP.'**
  String get sdBufferbloatHowToFix4;

  /// Label for sdBufferbloatEstimate
  ///
  /// In en, this message translates to:
  /// **'Estimated gain: about −{reduction} ms loaded latency. Calls and gaming will feel responsive even during large downloads.'**
  String sdBufferbloatEstimate(String reduction);

  /// Label for sdIspSlowWhatIs
  ///
  /// In en, this message translates to:
  /// **'Your Wi-Fi link is healthy and the radio could carry far more than what is actually flowing through it. The bottleneck sits upstream of the router.'**
  String get sdIspSlowWhatIs;

  /// Label for sdIspSlowWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'No amount of router or Wi-Fi tuning will help — the link from your ISP to the router is the ceiling. Treat this as data for a plan-upgrade or support call, not as a Wi-Fi problem.'**
  String get sdIspSlowWhyItMatters;

  /// Label for sdIspSlowHowToFix1
  ///
  /// In en, this message translates to:
  /// **'Re-run the test with a wired Ethernet cable to confirm the radio is not at fault.'**
  String get sdIspSlowHowToFix1;

  /// Label for sdIspSlowHowToFix2
  ///
  /// In en, this message translates to:
  /// **'Check the ISP plan you are paying for — the test result should match it within ~80% on a good day.'**
  String get sdIspSlowHowToFix2;

  /// Label for sdIspSlowHowToFix3
  ///
  /// In en, this message translates to:
  /// **'Try at different times of day. If only evenings are slow, the ISP segment may be congested.'**
  String get sdIspSlowHowToFix3;

  /// Label for sdIspSlowHowToFix4
  ///
  /// In en, this message translates to:
  /// **'If the result is consistently far below your plan, contact the ISP with the speed test output.'**
  String get sdIspSlowHowToFix4;

  /// Label for sdIspSlowEstimate
  ///
  /// In en, this message translates to:
  /// **'Your Wi-Fi can carry up to ~{phy} Mbps; you are currently getting {download} Mbps. The gap is upstream of the router.'**
  String sdIspSlowEstimate(String phy, String download);

  /// Label for sdSlowDnsWhatIs
  ///
  /// In en, this message translates to:
  /// **'DNS turns names like example.com into the IP addresses your device actually connects to. Every page load fires off a handful of these lookups before any data flows.'**
  String get sdSlowDnsWhatIs;

  /// Label for sdSlowDnsWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'Slow DNS does not lower your download speed — it adds a delay at the start of every connection. The web feels \"laggy\" even when speed tests look fine.'**
  String get sdSlowDnsWhyItMatters;

  /// Label for sdSlowDnsHowToFix1
  ///
  /// In en, this message translates to:
  /// **'Switch your device or router DNS to a fast public resolver — 1.1.1.1 (Cloudflare), 8.8.8.8 (Google), or 9.9.9.9 (Quad9).'**
  String get sdSlowDnsHowToFix1;

  /// Label for sdSlowDnsHowToFix2
  ///
  /// In en, this message translates to:
  /// **'Enable DNS-over-HTTPS (DoH) or DNS-over-TLS (DoT) in your OS or browser to also encrypt the lookups.'**
  String get sdSlowDnsHowToFix2;

  /// Label for sdSlowDnsHowToFix3
  ///
  /// In en, this message translates to:
  /// **'If your ISP\'s DNS is slow, set the resolver on the router so the whole household benefits, not just one device.'**
  String get sdSlowDnsHowToFix3;

  /// Label for sdSlowDnsEstimate
  ///
  /// In en, this message translates to:
  /// **'Estimated gain: about −{reduction} ms per name lookup. Page loads usually feel 5–20% snappier because each page kicks off a dozen lookups.'**
  String sdSlowDnsEstimate(int reduction);

  /// Label for sdHealthyWhatIs
  ///
  /// In en, this message translates to:
  /// **'Speed Doctor checks five things: signal strength, channel congestion, speed-under-load (bufferbloat), download throughput vs Wi-Fi capacity, and DNS resolution time.'**
  String get sdHealthyWhatIs;

  /// Label for sdHealthyWhyItMatters
  ///
  /// In en, this message translates to:
  /// **'None of those crossed an alert threshold this run. Your link is in good shape right now — re-run the test if you start noticing a problem to see whether anything shifted.'**
  String get sdHealthyWhyItMatters;

  /// Label for sdMetricRssi
  ///
  /// In en, this message translates to:
  /// **'RSSI: {rssi} dBm'**
  String sdMetricRssi(int rssi);

  /// Label for sdThresholdRssi
  ///
  /// In en, this message translates to:
  /// **'Healthy ≥ {healthy} dBm · Severe ≤ {severe} dBm'**
  String sdThresholdRssi(int healthy, int severe);

  /// Label for sdMetricChannel
  ///
  /// In en, this message translates to:
  /// **'Channel {channel} · score {score}/10'**
  String sdMetricChannel(int channel, String score);

  /// Label for sdThresholdChannel
  ///
  /// In en, this message translates to:
  /// **'Healthy ≥ {healthy} · Severe ≤ {severe}'**
  String sdThresholdChannel(String healthy, String severe);

  /// Label for sdMetricBufferbloat
  ///
  /// In en, this message translates to:
  /// **'Loaded latency Δ: {induced} ms ({latency} → {loaded})'**
  String sdMetricBufferbloat(String induced, String latency, String loaded);

  /// Label for sdThresholdBufferbloat
  ///
  /// In en, this message translates to:
  /// **'Healthy ≤ {healthy} ms · Severe ≥ {severe} ms'**
  String sdThresholdBufferbloat(String healthy, String severe);

  /// Label for sdMetricIsp
  ///
  /// In en, this message translates to:
  /// **'Download: {download} Mbps · PHY: {phy} Mbps'**
  String sdMetricIsp(String download, String phy);

  /// Label for sdMetricIspNoPhy
  ///
  /// In en, this message translates to:
  /// **'Download: {download} Mbps'**
  String sdMetricIspNoPhy(String download);

  /// Label for sdThresholdIsp
  ///
  /// In en, this message translates to:
  /// **'Healthy ≥ {healthy} Mbps when radio is uncongested'**
  String sdThresholdIsp(String healthy);

  /// Label for sdMetricDns
  ///
  /// In en, this message translates to:
  /// **'Best resolver: {name} · {latency} ms'**
  String sdMetricDns(String name, int latency);

  /// Label for sdThresholdDns
  ///
  /// In en, this message translates to:
  /// **'Healthy ≤ {healthy} ms · Severe ≥ {severe} ms'**
  String sdThresholdDns(int healthy, int severe);

  /// Label for networkContextHomeLabel
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get networkContextHomeLabel;

  /// Label for networkContextPublicLabel
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get networkContextPublicLabel;

  /// Label for networkContextGuestLabel
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get networkContextGuestLabel;

  /// Label for networkContextUnknownLabel
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get networkContextUnknownLabel;

  /// Label for noChangeLabel
  ///
  /// In en, this message translates to:
  /// **'no change'**
  String get noChangeLabel;

  /// Label for sinceLastScanLabel
  ///
  /// In en, this message translates to:
  /// **'since last scan'**
  String get sinceLastScanLabel;

  /// Label for allClearLabel
  ///
  /// In en, this message translates to:
  /// **'all clear'**
  String get allClearLabel;

  /// Label for tapToTestLabel
  ///
  /// In en, this message translates to:
  /// **'tap to test'**
  String get tapToTestLabel;

  /// Label for notificationChannelSecurityCritical
  ///
  /// In en, this message translates to:
  /// **'Critical alerts'**
  String get notificationChannelSecurityCritical;

  /// Label for notificationChannelSecurityHigh
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get notificationChannelSecurityHigh;

  /// Label for notificationChannelSecurityMedium
  ///
  /// In en, this message translates to:
  /// **'Medium priority'**
  String get notificationChannelSecurityMedium;

  /// Label for notificationChannelSecurityWarning
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get notificationChannelSecurityWarning;

  /// Label for notificationChannelSecurityLow
  ///
  /// In en, this message translates to:
  /// **'Low priority'**
  String get notificationChannelSecurityLow;

  /// Label for notificationChannelSecurityInfo
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get notificationChannelSecurityInfo;

  /// Label for notificationChannelSecurityDescription
  ///
  /// In en, this message translates to:
  /// **'Security alert notifications'**
  String get notificationChannelSecurityDescription;

  /// Label for wifiChannelQualityDroppedBody
  ///
  /// In en, this message translates to:
  /// **'Channel {channel} is now {rating}/10. Channel {recommendedChannel} is at {recommendedRating}/10 — consider switching.'**
  String wifiChannelQualityDroppedBody(
    int channel,
    String rating,
    int recommendedChannel,
    String recommendedRating,
  );

  /// Label for stabilizerJitterSpikeTitle
  ///
  /// In en, this message translates to:
  /// **'Jitter spike detected'**
  String get stabilizerJitterSpikeTitle;

  /// Label for stabilizerFasterDnsTitle
  ///
  /// In en, this message translates to:
  /// **'Faster DNS available'**
  String get stabilizerFasterDnsTitle;

  /// Label for stabilizerPacketLossTitle
  ///
  /// In en, this message translates to:
  /// **'Persistent packet loss'**
  String get stabilizerPacketLossTitle;

  /// Label for stabilizerJitterSpikeBody
  ///
  /// In en, this message translates to:
  /// **'Jitter exceeded {threshold} ms for {window} samples. The cause is on the network path, not this device: move closer to the router, prefer 5 GHz or cable, and pause large downloads.'**
  String stabilizerJitterSpikeBody(String threshold, int window);

  /// Label for stabilizerFasterDnsBody
  ///
  /// In en, this message translates to:
  /// **'A faster DNS ({label}) is available.'**
  String stabilizerFasterDnsBody(String label);

  /// Label for stabilizerPacketLossBody
  ///
  /// In en, this message translates to:
  /// **'Packet loss is {loss}%. Moving to a stronger network (closer to the router, or cellular) usually helps.'**
  String stabilizerPacketLossBody(String loss);

  /// Label for connCompareTitle
  ///
  /// In en, this message translates to:
  /// **'Connection comparison'**
  String get connCompareTitle;

  /// Label for connCompareCellular
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get connCompareCellular;

  /// Label for connCompareNoWifi
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi not connected'**
  String get connCompareNoWifi;

  /// Label for connCompareNoCell
  ///
  /// In en, this message translates to:
  /// **'No mobile signal info'**
  String get connCompareNoCell;

  /// Label for connCompareCellPermission
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to read the mobile signal'**
  String get connCompareCellPermission;

  /// Label for connCompareWifiStronger
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi looks stronger right now'**
  String get connCompareWifiStronger;

  /// Label for connCompareCellStronger
  ///
  /// In en, this message translates to:
  /// **'Mobile data looks stronger right now'**
  String get connCompareCellStronger;

  /// Label for connCompareBothWeak
  ///
  /// In en, this message translates to:
  /// **'Both connections look weak'**
  String get connCompareBothWeak;

  /// Label for connCompareEven
  ///
  /// In en, this message translates to:
  /// **'Connections look comparable'**
  String get connCompareEven;

  /// Label for connCompareInUse
  ///
  /// In en, this message translates to:
  /// **'in use for data'**
  String get connCompareInUse;

  /// Label for stabilizerNativeJitterBody
  ///
  /// In en, this message translates to:
  /// **'Jitter is {jitter} ms (threshold {threshold} ms). Move closer to the router or pause large downloads.'**
  String stabilizerNativeJitterBody(String jitter, String threshold);

  /// Label for stabilizerDnsSwitchedTitle
  ///
  /// In en, this message translates to:
  /// **'DNS switched'**
  String get stabilizerDnsSwitchedTitle;

  /// Label for stabilizerDnsSwitchedBody
  ///
  /// In en, this message translates to:
  /// **'Now using {dns} — it responded {delta} ms faster.'**
  String stabilizerDnsSwitchedBody(String dns, String delta);

  /// Label for stabilizerAlertChannelName
  ///
  /// In en, this message translates to:
  /// **'Stabilizer alerts'**
  String get stabilizerAlertChannelName;

  /// Label for stabilizerAlertChannelDesc
  ///
  /// In en, this message translates to:
  /// **'Jitter, packet-loss and DNS recommendations from the ping stabilizer.'**
  String get stabilizerAlertChannelDesc;

  /// Label for stabilizerHudChannelDesc
  ///
  /// In en, this message translates to:
  /// **'Persistent notification while the on-device ping stabilizer tunnel is active.'**
  String get stabilizerHudChannelDesc;

  /// Label for stabilizerHudMeasuring
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get stabilizerHudMeasuring;

  /// Persistent stabilizer notification body
  ///
  /// In en, this message translates to:
  /// **'DNS {dns}'**
  String stabilizerHudBody(String dns);

  /// Label for stabilizerActionStop
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stabilizerActionStop;

  /// Title for Pre-Call Health Check card
  ///
  /// In en, this message translates to:
  /// **'Pre-call health check'**
  String get callHealthTitle;

  /// Subtitle describing Pre-Call Health Check
  ///
  /// In en, this message translates to:
  /// **'Evaluates ITU-T G.107 MOS score, latency, jitter and NAT traversal for VoIP & video calls.'**
  String get callHealthSubtitle;

  /// Button label to run pre-call health assessment
  ///
  /// In en, this message translates to:
  /// **'Test call health'**
  String get callHealthRunTest;

  /// Status text while testing call health
  ///
  /// In en, this message translates to:
  /// **'Probing STUN & media path...'**
  String get callHealthTesting;

  /// Label for MOS score metric
  ///
  /// In en, this message translates to:
  /// **'MOS quality score'**
  String get callHealthScoreLabel;

  /// Rating label for excellent MOS
  ///
  /// In en, this message translates to:
  /// **'Excellent HD quality'**
  String get callHealthRatingExcellent;

  /// Rating label for good MOS
  ///
  /// In en, this message translates to:
  /// **'Good call quality'**
  String get callHealthRatingGood;

  /// Rating label for fair MOS
  ///
  /// In en, this message translates to:
  /// **'Fair quality (occasional blur)'**
  String get callHealthRatingFair;

  /// Rating label for poor MOS
  ///
  /// In en, this message translates to:
  /// **'Poor quality (stutter / jitter)'**
  String get callHealthRatingPoor;

  /// Rating label for bad MOS
  ///
  /// In en, this message translates to:
  /// **'Unusable (frequent dropouts)'**
  String get callHealthRatingBad;

  /// Label for NAT traversal metric
  ///
  /// In en, this message translates to:
  /// **'NAT traversal'**
  String get callHealthNatType;

  /// Label for open internet NAT
  ///
  /// In en, this message translates to:
  /// **'Open internet (no NAT)'**
  String get callHealthNatOpen;

  /// Label for cone NAT
  ///
  /// In en, this message translates to:
  /// **'Cone NAT (P2P friendly)'**
  String get callHealthNatCone;

  /// Label for symmetric NAT
  ///
  /// In en, this message translates to:
  /// **'Symmetric NAT (relay required)'**
  String get callHealthNatSymmetric;

  /// Label for blocked UDP NAT
  ///
  /// In en, this message translates to:
  /// **'UDP blocked (firewall drop)'**
  String get callHealthNatBlocked;

  /// Label for batteryOptimizationTitle
  ///
  /// In en, this message translates to:
  /// **'Allow background operation'**
  String get batteryOptimizationTitle;

  /// Label for batteryOptimizationBody
  ///
  /// In en, this message translates to:
  /// **'To keep alerts working while the app is closed, Torcav needs to be excluded from battery optimization. Android may otherwise silence monitoring on this device.'**
  String get batteryOptimizationBody;

  /// Label for batteryOptimizationAction
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get batteryOptimizationAction;

  /// Label for batteryOptimizationLater
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get batteryOptimizationLater;

  /// Label for backgroundMonitoringNotifWarning
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled — background monitoring will run, but alerts won\'t be visible. Enable notifications in system settings.'**
  String get backgroundMonitoringNotifWarning;

  /// Label for monitorChannelName
  ///
  /// In en, this message translates to:
  /// **'Network watch alerts'**
  String get monitorChannelName;

  /// Label for monitorChannelDesc
  ///
  /// In en, this message translates to:
  /// **'Alerts from the periodic background Wi-Fi check.'**
  String get monitorChannelDesc;

  /// Label for monitorBssidChangedTitle
  ///
  /// In en, this message translates to:
  /// **'Unfamiliar access point'**
  String get monitorBssidChangedTitle;

  /// Label for monitorBssidChangedBody
  ///
  /// In en, this message translates to:
  /// **'Your device joined an access point it has not seen on this network before. If you did not add a router or mesh node, check it in Torcav.'**
  String get monitorBssidChangedBody;

  /// Label for monitorEnvironmentChangedTitle
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi environment changed'**
  String get monitorEnvironmentChangedTitle;

  /// Label for monitorEnvironmentChangedBody
  ///
  /// In en, this message translates to:
  /// **'Nearby networks moved from {from} to {to}. Open Torcav to review.'**
  String monitorEnvironmentChangedBody(String from, String to);

  /// Label for lanDiscoveryTitle
  ///
  /// In en, this message translates to:
  /// **'LAN devices discovered'**
  String get lanDiscoveryTitle;

  /// Label for lanDiscoveryRecommendation
  ///
  /// In en, this message translates to:
  /// **'Ensure you recognize all devices on your local network.'**
  String get lanDiscoveryRecommendation;

  /// Label for gatewayPortsExposedTitle
  ///
  /// In en, this message translates to:
  /// **'Gateway ports exposed'**
  String get gatewayPortsExposedTitle;

  /// Label for gatewayPortsExposedRecommendation
  ///
  /// In en, this message translates to:
  /// **'Disable unnecessary services on the gateway router and ensure strong passwords.'**
  String get gatewayPortsExposedRecommendation;

  /// Label for openServiceDetectedTitle
  ///
  /// In en, this message translates to:
  /// **'Open service detected'**
  String get openServiceDetectedTitle;

  /// Label for openServiceDetectedRecommendation
  ///
  /// In en, this message translates to:
  /// **'Ensure this service is intended to be accessible.'**
  String get openServiceDetectedRecommendation;

  /// Label for lanDeviceDiscoveredTitle
  ///
  /// In en, this message translates to:
  /// **'LAN Device: {name}'**
  String lanDeviceDiscoveredTitle(String name);

  /// Label for lanDeviceDiscoveredRecommendation
  ///
  /// In en, this message translates to:
  /// **'Verify this device is yours. Malicious devices often hide in the LAN.'**
  String get lanDeviceDiscoveredRecommendation;

  /// Label for rule_arp_spoofing_title
  ///
  /// In en, this message translates to:
  /// **'ARP spoofing detected'**
  String get rule_arp_spoofing_title;

  /// Label for rule_arp_spoofing_desc
  ///
  /// In en, this message translates to:
  /// **'Multiple MAC addresses are claiming the same IP address. An attacker may be intercepting your traffic.'**
  String get rule_arp_spoofing_desc;

  /// Label for rule_arp_spoofing_rec
  ///
  /// In en, this message translates to:
  /// **'Switch to a different network or use a VPN immediately.'**
  String get rule_arp_spoofing_rec;

  /// Label for rule_dns_hijacking_title
  ///
  /// In en, this message translates to:
  /// **'DNS hijacking detected'**
  String get rule_dns_hijacking_title;

  /// Label for rule_dns_hijacking_desc
  ///
  /// In en, this message translates to:
  /// **'Your DNS queries are being redirected to an unexpected server. This allows an attacker to control which websites you visit.'**
  String get rule_dns_hijacking_desc;

  /// Label for rule_dns_hijacking_rec
  ///
  /// In en, this message translates to:
  /// **'Switch to a VPN immediately. Your DNS queries are being tampered with.'**
  String get rule_dns_hijacking_rec;

  /// Title for the dns.check_unavailable rule
  ///
  /// In en, this message translates to:
  /// **'DNS check could not run'**
  String get rule_dns_check_unavailable_title;

  /// Description for the dns.check_unavailable rule
  ///
  /// In en, this message translates to:
  /// **'The DNS integrity probe could not complete, so this network was not checked for DNS hijacking. This is not a finding about your network — it means we could not look.'**
  String get rule_dns_check_unavailable_desc;

  /// Recommendation for the dns.check_unavailable rule
  ///
  /// In en, this message translates to:
  /// **'Re-run the scan once your connection is stable.'**
  String get rule_dns_check_unavailable_rec;

  /// Label for channelWithRating
  ///
  /// In en, this message translates to:
  /// **'CH {channel} ({rating})'**
  String channelWithRating(int channel, String rating);

  /// Label for lanDiscoveryEvidence
  ///
  /// In en, this message translates to:
  /// **'Discovered: {devices}'**
  String lanDiscoveryEvidence(String devices);

  /// Label for gatewayPortsExposedEvidence
  ///
  /// In en, this message translates to:
  /// **'Open Ports: {ports}'**
  String gatewayPortsExposedEvidence(String ports);

  /// Label for openServiceDetectedEvidence
  ///
  /// In en, this message translates to:
  /// **'Target: {ip}, Port: {port}, Service: {service}'**
  String openServiceDetectedEvidence(String ip, int port, String service);

  /// Label for lanDeviceDiscoveredEvidence
  ///
  /// In en, this message translates to:
  /// **'IP: {ip}, MAC: {mac}, Vendor: {vendor}'**
  String lanDeviceDiscoveredEvidence(String ip, String mac, String vendor);

  /// Label for evidenceNoEncryption
  ///
  /// In en, this message translates to:
  /// **'The access point advertises no encryption for {network}.'**
  String evidenceNoEncryption(String network);

  /// Label for lanDiscoveryDesc
  ///
  /// In en, this message translates to:
  /// **'Active scanning identified {count} devices on this network.'**
  String lanDiscoveryDesc(int count);

  /// Label for gatewayPortsExposedDesc
  ///
  /// In en, this message translates to:
  /// **'Host {ip} has open ports that may be vulnerable.'**
  String gatewayPortsExposedDesc(String ip);

  /// Label for openServiceDetectedDesc
  ///
  /// In en, this message translates to:
  /// **'Host {ip} is running {service} on port {port}.'**
  String openServiceDetectedDesc(String ip, String service, int port);

  /// Generic fallback error message shown to users.
  ///
  /// In en, this message translates to:
  /// **'An error occurred.'**
  String get genericErrorMessage;

  /// Shown when a network/scan/server failure surfaces.
  ///
  /// In en, this message translates to:
  /// **'Network error — please check your connection.'**
  String get networkErrorMessage;

  /// Shown when a PermissionFailure surfaces.
  ///
  /// In en, this message translates to:
  /// **'Permission denied.'**
  String get permissionDeniedMessage;

  /// Shown when a database/cache failure surfaces.
  ///
  /// In en, this message translates to:
  /// **'Storage error.'**
  String get storageErrorMessage;

  /// Shown when a SecurityFailure surfaces.
  ///
  /// In en, this message translates to:
  /// **'Security check failed.'**
  String get securityErrorMessage;

  /// No description provided for @recommendedActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended actions'**
  String get recommendedActionsTitle;

  /// No description provided for @ptsLabel.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get ptsLabel;

  /// No description provided for @hardenRouterTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Harden router'**
  String get hardenRouterTaskTitle;

  /// No description provided for @hardenRouterTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Secure your router against common vulnerabilities.'**
  String get hardenRouterTaskDesc;

  /// No description provided for @enableWpa3TaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable WPA3'**
  String get enableWpa3TaskTitle;

  /// No description provided for @enableWpa3TaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to WPA3 for stronger encryption.'**
  String get enableWpa3TaskDesc;

  /// No description provided for @disableWpsTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Disable WPS'**
  String get disableWpsTaskTitle;

  /// No description provided for @disableWpsTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Disable WPS to prevent brute-force PIN attacks.'**
  String get disableWpsTaskDesc;

  /// No description provided for @changeDefaultPasswordsTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Change default passwords'**
  String get changeDefaultPasswordsTaskTitle;

  /// No description provided for @changeDefaultPasswordsTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Change default admin credentials.'**
  String get changeDefaultPasswordsTaskDesc;

  /// No description provided for @runSpeedTestTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Run speed test'**
  String get runSpeedTestTaskTitle;

  /// No description provided for @runSpeedTestTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Check if you are getting the speed you pay for.'**
  String get runSpeedTestTaskDesc;

  /// No description provided for @optimizeChannelTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Optimize WiFi channel'**
  String get optimizeChannelTaskTitle;

  /// No description provided for @optimizeChannelTaskDesc.
  ///
  /// In en, this message translates to:
  /// **'Switch to a less congested WiFi channel.'**
  String get optimizeChannelTaskDesc;

  /// No description provided for @lanViewListLabel.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get lanViewListLabel;

  /// No description provided for @lanViewMapLabel.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get lanViewMapLabel;

  /// No description provided for @speedHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speedHubTitle;

  /// No description provided for @speedHubCompareSection.
  ///
  /// In en, this message translates to:
  /// **'Paying vs getting · Wi-Fi/mobile comparison'**
  String get speedHubCompareSection;

  /// No description provided for @speedModeQuickTest.
  ///
  /// In en, this message translates to:
  /// **'Quick test'**
  String get speedModeQuickTest;

  /// No description provided for @speedModeDiagnose.
  ///
  /// In en, this message translates to:
  /// **'Diagnose'**
  String get speedModeDiagnose;

  /// No description provided for @opsGroupSecurity.
  ///
  /// In en, this message translates to:
  /// **'Is my network safe?'**
  String get opsGroupSecurity;

  /// No description provided for @opsGroupSpeed.
  ///
  /// In en, this message translates to:
  /// **'Am I getting the speed?'**
  String get opsGroupSpeed;

  /// Operations row status: number of unread security alerts.
  ///
  /// In en, this message translates to:
  /// **'{count} open alerts'**
  String opsStatusAlerts(int count);

  /// Operations row status when nothing needs attention.
  ///
  /// In en, this message translates to:
  /// **'No open alerts'**
  String get opsStatusNoAlerts;

  /// Operations row status: when the last speed test ran and what it measured.
  ///
  /// In en, this message translates to:
  /// **'{ago} · ↓ {mbps} Mbps'**
  String opsStatusLastSpeed(String ago, String mbps);

  /// Operations row status before the tool has ever been used.
  ///
  /// In en, this message translates to:
  /// **'Not run yet'**
  String get opsStatusNeverRun;

  /// No description provided for @opsGroupCoverage.
  ///
  /// In en, this message translates to:
  /// **'How\'s my coverage?'**
  String get opsGroupCoverage;

  /// No description provided for @opsGroupReports.
  ///
  /// In en, this message translates to:
  /// **'I need evidence'**
  String get opsGroupReports;

  /// Operations group holding the app-level destinations (profile, settings).
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get opsGroupApp;

  /// Operations row subtitle for the profile hub.
  ///
  /// In en, this message translates to:
  /// **'Device, network and permission state'**
  String get opsProfileSubtitle;

  /// Operations row subtitle for settings.
  ///
  /// In en, this message translates to:
  /// **'Theme, retention and privacy'**
  String get opsSettingsSubtitle;

  /// No description provided for @opsSpeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Speed test & slow-internet diagnosis'**
  String get opsSpeedSubtitle;

  /// No description provided for @opsSecuritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Threats, encryption & deep audit'**
  String get opsSecuritySubtitle;

  /// No description provided for @opsHeatmapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Map coverage, find dead zones'**
  String get opsHeatmapSubtitle;

  /// No description provided for @opsReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export a network health report'**
  String get opsReportsSubtitle;

  /// No description provided for @breachMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Breach monitor'**
  String get breachMonitorTitle;

  /// No description provided for @breachMonitorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check if a password has leaked'**
  String get breachMonitorSubtitle;

  /// No description provided for @breachInputLabel.
  ///
  /// In en, this message translates to:
  /// **'Password to check'**
  String get breachInputLabel;

  /// No description provided for @breachCheckButton.
  ///
  /// In en, this message translates to:
  /// **'Check password'**
  String get breachCheckButton;

  /// No description provided for @breachCheckingButton.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get breachCheckingButton;

  /// No description provided for @breachResultSafeTitle.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get breachResultSafeTitle;

  /// No description provided for @breachResultCompromisedTitle.
  ///
  /// In en, this message translates to:
  /// **'Compromised'**
  String get breachResultCompromisedTitle;

  /// No description provided for @breachResultSafe.
  ///
  /// In en, this message translates to:
  /// **'This password was not found in any known data breach. That does not guarantee it is strong — choose long, unique passwords.'**
  String get breachResultSafe;

  /// No description provided for @breachResultCompromised.
  ///
  /// In en, this message translates to:
  /// **'This password appears in {count} known breach records. Stop using it everywhere and change it immediately.'**
  String breachResultCompromised(int count);

  /// No description provided for @breachAdvice.
  ///
  /// In en, this message translates to:
  /// **'Replace it with a unique password and enable two-factor authentication on affected accounts.'**
  String get breachAdvice;

  /// No description provided for @breachError.
  ///
  /// In en, this message translates to:
  /// **'Breach check failed. Check your connection and try again.'**
  String get breachError;

  /// No description provided for @breachPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Only a 5-character hash prefix is sent. Your password never leaves this device.'**
  String get breachPrivacyNote;

  /// No description provided for @breachWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What is this?'**
  String get breachWhatTitle;

  /// No description provided for @breachWhatBody.
  ///
  /// In en, this message translates to:
  /// **'Over the years countless websites have been hacked, and billions of passwords were stolen and leaked online. Attackers reuse these ready-made lists to break into accounts. This tool tells you whether a password you use appears in those leak lists. If it does, that password is no longer safe and should be changed.'**
  String get breachWhatBody;

  /// No description provided for @breachHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How does it work?'**
  String get breachHowTitle;

  /// No description provided for @breachStep1.
  ///
  /// In en, this message translates to:
  /// **'The password you enter is turned into an irreversible fingerprint (a SHA-1 hash) on this device.'**
  String get breachStep1;

  /// No description provided for @breachStep2.
  ///
  /// In en, this message translates to:
  /// **'Only the first 5 characters of that fingerprint are sent to the Have I Been Pwned service. It returns thousands of possible fingerprints starting with those 5 characters.'**
  String get breachStep2;

  /// No description provided for @breachStep3.
  ///
  /// In en, this message translates to:
  /// **'Which fingerprint belongs to your password is matched entirely on this device. The service can never learn which password you asked about.'**
  String get breachStep3;

  /// No description provided for @breachSafetyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why it is safe to type your password'**
  String get breachSafetyTitle;

  /// No description provided for @breachSafety1.
  ///
  /// In en, this message translates to:
  /// **'The password itself never leaves your device — only a 5-character fingerprint prefix is sent over the internet.'**
  String get breachSafety1;

  /// No description provided for @breachSafety2.
  ///
  /// In en, this message translates to:
  /// **'That 5-character prefix is shared by thousands of different passwords, so it reveals neither your identity nor your password (k-anonymity).'**
  String get breachSafety2;

  /// No description provided for @breachSafety3.
  ///
  /// In en, this message translates to:
  /// **'The password is never saved or logged, and it is wiped from the screen the moment the check finishes.'**
  String get breachSafety3;

  /// No description provided for @breachTransparencyLabel.
  ///
  /// In en, this message translates to:
  /// **'The only thing sent online'**
  String get breachTransparencyLabel;

  /// No description provided for @breachTransparencyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type a password and the 5 characters that will be sent appear here live.'**
  String get breachTransparencyEmpty;

  /// No description provided for @breachTransparencyHint.
  ///
  /// In en, this message translates to:
  /// **'These 5 characters are only the start of your password\'s fingerprint — the password cannot be reconstructed from them.'**
  String get breachTransparencyHint;

  /// No description provided for @dnsInfoDohTitle.
  ///
  /// In en, this message translates to:
  /// **'DNS over HTTPS (DoH)'**
  String get dnsInfoDohTitle;

  /// No description provided for @dnsInfoDohDesc.
  ///
  /// In en, this message translates to:
  /// **'DoH encrypts the DNS queries that reveal which sites you visit, hiding them inside ordinary HTTPS web traffic. This stops your internet provider or an attacker on the network from seeing your queries or redirecting you to a fake site. \'Reachable\' means this network allows DoH.'**
  String get dnsInfoDohDesc;

  /// No description provided for @dnsInfoDotTitle.
  ///
  /// In en, this message translates to:
  /// **'DNS over TLS (DoT)'**
  String get dnsInfoDotTitle;

  /// No description provided for @dnsInfoDotDesc.
  ///
  /// In en, this message translates to:
  /// **'DoT also encrypts your DNS queries, but over a separate encrypted channel on port 853. The goal is the same: keeping DNS lookups private. Some networks block port 853 — then you see \'Blocked\' and your device may fall back to unencrypted DNS.'**
  String get dnsInfoDotDesc;

  /// Header of the collapsed dashboard section holding pro-depth widgets.
  ///
  /// In en, this message translates to:
  /// **'Advanced metrics'**
  String get dashAdvancedMetrics;

  /// Dashboard section holding the actionable cards (tasks, stabilizer, channel advice).
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get dashSectionTools;

  /// No description provided for @dashHeroOtherIssues.
  ///
  /// In en, this message translates to:
  /// **'Other findings'**
  String get dashHeroOtherIssues;

  /// No description provided for @dashSignalLabel.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get dashSignalLabel;

  /// Connection bar title when connected but Android hides the SSID (no location permission).
  ///
  /// In en, this message translates to:
  /// **'Network name hidden'**
  String get dashSsidHidden;

  /// Tappable hint under the connection bar title asking for location permission.
  ///
  /// In en, this message translates to:
  /// **'Allow location access to see the network name'**
  String get dashGrantLocationHint;

  /// Title of the bottom sheet opened by tapping the dashboard connection bar.
  ///
  /// In en, this message translates to:
  /// **'Connection details'**
  String get dashConnDetailTitle;

  /// Helper line in the connection detail sheet.
  ///
  /// In en, this message translates to:
  /// **'Tap a value to copy it'**
  String get dashConnDetailCopyHint;

  /// Snackbar after copying a value from the connection detail sheet.
  ///
  /// In en, this message translates to:
  /// **'{label} copied'**
  String dashValueCopied(String label);

  /// Overline above the hero card's single action button.
  ///
  /// In en, this message translates to:
  /// **'Best next move'**
  String get dashHeroTopAction;

  /// Text link on the hero card opening the full Speed Doctor run.
  ///
  /// In en, this message translates to:
  /// **'See full diagnosis'**
  String get dashHeroSeeFullDiagnosis;

  /// Hero card body shown when the device has no Wi-Fi connection.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi and I\'ll analyze your network and summarize its health.'**
  String get dashHeroDisconnectedHint;

  /// Title of the ISP plan speed comparison card.
  ///
  /// In en, this message translates to:
  /// **'Paying vs getting'**
  String get planSpeedTitle;

  /// Button that opens the plan-speed input sheet.
  ///
  /// In en, this message translates to:
  /// **'Enter plan speed'**
  String get planSpeedEnterCta;

  /// Helper text in the plan-speed input sheet.
  ///
  /// In en, this message translates to:
  /// **'The download speed your internet plan promises (Mbps). You\'ll find it on your ISP contract or invoice.'**
  String get planSpeedSheetHint;

  /// Label over the declared plan speed value.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planSpeedPlanLabel;

  /// Label over the measured average download speed.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get planSpeedMeasuredLabel;

  /// Shown when a plan is set but no speed tests exist.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet — run a speed test below.'**
  String get planSpeedNoData;

  /// Caption under the measured value.
  ///
  /// In en, this message translates to:
  /// **'average of {count} tests'**
  String planSpeedSamples(int count);

  /// Caption under the ratio bar.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of your plan'**
  String planSpeedPercentOfPlan(int percent);

  /// Verdict when measured speed is >=80% of plan.
  ///
  /// In en, this message translates to:
  /// **'You\'re getting what you pay for.'**
  String get planSpeedVerdictDelivering;

  /// Verdict when measured speed is 50-80% of plan.
  ///
  /// In en, this message translates to:
  /// **'Somewhat below your plan — worth watching.'**
  String get planSpeedVerdictAcceptable;

  /// Verdict when measured speed is <50% of plan.
  ///
  /// In en, this message translates to:
  /// **'Well below what you pay for.'**
  String get planSpeedVerdictUnder;

  /// Button that shares the plain-text ISP evidence.
  ///
  /// In en, this message translates to:
  /// **'Prepare ISP report'**
  String get planSpeedReportCta;

  /// First line of the shared ISP evidence text.
  ///
  /// In en, this message translates to:
  /// **'Torcav — internet speed evidence'**
  String get ispEvidenceTitle;

  /// Label before the evidence generation timestamp.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get ispEvidenceGeneratedAt;

  /// Label before the best measured download speed.
  ///
  /// In en, this message translates to:
  /// **'Best measurement'**
  String get ispEvidenceBest;

  /// Header above the list of individual speed tests.
  ///
  /// In en, this message translates to:
  /// **'Measurements'**
  String get ispEvidenceSamples;

  /// Honesty footer of the ISP evidence text.
  ///
  /// In en, this message translates to:
  /// **'Note: measured over Wi-Fi with the Torcav app. Individual results vary with time of day and in-home conditions; the average over multiple tests is the meaningful figure.'**
  String get ispEvidenceDisclaimer;

  /// Settings toggle for the background speed probe.
  ///
  /// In en, this message translates to:
  /// **'Scheduled speed measurements'**
  String get scheduledSpeedTestLabel;

  /// Subtitle explaining the background speed probe's behavior and cost.
  ///
  /// In en, this message translates to:
  /// **'Measures download speed about twice a day, only on Wi-Fi and never on mobile data. It stops once the speed settles, using from a few MB up to 100 MB per run depending on your line. Builds the paying-vs-getting trend automatically.'**
  String get scheduledSpeedTestDesc;

  /// Task title for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Review devices on your network'**
  String get reviewLanDevicesTaskTitle;

  /// Task description for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Open the LAN list and confirm you recognise every device and every exposed service.'**
  String get reviewLanDevicesTaskDesc;

  /// Task title for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Re-check this trusted network'**
  String get reviewTrustedNetworkTaskTitle;

  /// Task description for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Its fingerprint changed since you trusted it. Confirm it is still the network you think it is.'**
  String get reviewTrustedNetworkTaskDesc;

  /// Task title for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Leave this network'**
  String get leaveNetworkTaskTitle;

  /// Task description for the dashboard action list
  ///
  /// In en, this message translates to:
  /// **'Traffic here may be intercepted. No router setting fixes this — disconnect and use mobile data or a network you trust.'**
  String get leaveNetworkTaskDesc;

  /// Tooltip / screen-reader label for an icon-only button
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get openMenuTooltip;

  /// Tooltip / screen-reader label for an icon-only button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeTooltip;

  /// Tooltip / screen-reader label for an icon-only button
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPasswordTooltip;

  /// Tooltip / screen-reader label for an icon-only button
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePasswordTooltip;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Where to put your router'**
  String get placementTitle;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Walk around your space with the survey running so we can suggest where to place your router.'**
  String get placementNoSurvey;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Coverage looks good — under 5% of the area you walked had a weak signal.'**
  String get placementGoodCoverage;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'No router move needed. Re-run the survey if you move the router or add new walls or furniture.'**
  String get placementGoodCoverageDetail;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'The weak spots cluster together — try moving the router toward that area.'**
  String get placementRelocate;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Aim for roughly halfway between where the router is now and the centre of the dead zone, away from large metal objects (TVs, microwaves, fridges).'**
  String get placementRelocateDetail;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Weak spots are spread across several rooms, so moving the router alone will not fix it.'**
  String get placementAddMesh;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'Add a mesh node near the centre of the dead zone, in line of sight of your existing router. Two access points fix scattered weak zones in a way relocation cannot.'**
  String get placementAddMeshDetail;

  /// Router placement advice shown after a heatmap survey
  ///
  /// In en, this message translates to:
  /// **'{dead} of {total} measurement points were weak'**
  String placementDeadZoneCount(int dead, int total);

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Home network health'**
  String get healthReportTitle;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get healthDialWifi;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get healthDialSecurity;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get healthDialInternet;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'LAN exposure'**
  String get healthDialLan;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Your home network is in good shape.'**
  String get healthHeadlineGreat;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'{dial} is the area to focus on.'**
  String healthHeadlineFocus(String dial);

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'{dial} needs attention — see the steps below.'**
  String healthHeadlineAttention(String dial);

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Re-run this report monthly so you notice if anything drifts.'**
  String get healthActionMonthlyRecheck;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Move the router higher and away from large metal objects, or add a mesh node where the signal drops.'**
  String get healthActionWifi;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Open the security center and resolve the flagged findings — the router-hardening wizard walks through the common ones.'**
  String get healthActionSecurity;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Run Speed Doctor for a root-cause breakdown: bufferbloat, a crowded channel or an ISP plan limit.'**
  String get healthActionInternet;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'The device at {ip} ({vendor}) is flagged as risky. Open its card in the network scan to see why.'**
  String healthActionLanRisky(String ip, String vendor);

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Several devices have minor exposure. Tap each CAUTION badge in the network scan to review what is open.'**
  String get healthActionLanCaution;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Share this report with whoever maintains the network so the same picture is on record.'**
  String get healthActionShare;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Share health report'**
  String get healthReportShare;

  /// Home network health report
  ///
  /// In en, this message translates to:
  /// **'Run a Wi-Fi scan first — the health report is built from what the other tools have measured.'**
  String get healthReportEmpty;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'{quality} percent quality, {count} recent samples, latest {rssi} dBm'**
  String a11ySignalTrend(int quality, int count, int rssi);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'no signal reading yet'**
  String get a11ySignalTrendUnknown;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'latest {score} out of 100, {count} points recorded'**
  String a11yScoreTrend(int score, int count);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'no history yet'**
  String get a11yScoreTrendEmpty;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'{count} channels rated, best is channel {channel} at {rating} out of 10'**
  String a11yChannelBars(int count, int channel, String rating);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'no channel ratings yet'**
  String get a11yChannelBarsEmpty;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no new devices} =1{1 new device} other{{count} new devices}}'**
  String a11yNewDevices(int count);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no recent security events} =1{1 recent security event} other{{count} recent security events}}'**
  String a11yThreatEvents(int count);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'download {down} megabits, upload {up} megabits'**
  String a11ySpeedSnapshot(String down, String up);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'no speed test yet'**
  String get a11ySpeedSnapshotEmpty;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'Speed trend: {count} tests between {min} and {max} megabits, against a {plan} megabit plan'**
  String a11ySpeedTrendChart(int count, String min, String max, String plan);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no networks visible in this band} =1{1 network in this band} other{{count} networks in this band}}, plotted by channel and width'**
  String a11ySpectrumChart(int count);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'Channel quality by hour: {count} samples across {channels} channels'**
  String a11yHourlyChart(int count, int channels);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'no hourly history yet'**
  String get a11yHourlyChartEmpty;

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'Channel quality history: {count} samples across {channels} channels'**
  String a11yChannelHistoryChart(int count, int channels);

  /// Screen-reader summary of a chart
  ///
  /// In en, this message translates to:
  /// **'Coverage map: {count, plural, =0{no measurements yet} =1{1 measurement} other{{count} measurements}}, {weak} of them weak'**
  String a11yCoverageMap(int count, int weak);

  /// Screen-reader summary of the topology graph
  ///
  /// In en, this message translates to:
  /// **'Network map: {nodes, plural, =0{no devices} =1{1 device} other{{nodes} devices}}, {edges, plural, =0{no links} =1{1 link} other{{edges} links}}. The device list below carries the same information as text.'**
  String a11yTopologyGraph(int nodes, int edges);

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get failureGeneric;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'No hostname is published for this device.'**
  String get failureHostnameNotFound;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'The operating system could not be identified from the open ports.'**
  String get failureOsUnknown;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'That network is no longer in range.'**
  String get failureNetworkNotFound;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi scanning needs location permission on Android. Grant it in system settings and try again.'**
  String get failureLocationPermission;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'Scan results could not be read. Check that Location is turned on in system settings.'**
  String get failureScanUnavailable;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'No Wi-Fi networks found. Check that Wi-Fi and Location are both on.'**
  String get failureNoNetworksFound;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'Scanning your network needs your acknowledgement first.'**
  String get failureScanConsentRequired;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'That range is too large to scan. Keep it to a /24 subnet or smaller.'**
  String get failureScanTargetTooLarge;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'Deep scanning is off while Strict Safety Mode is on.'**
  String get failureDeepScanBlocked;

  /// User-facing failure message
  ///
  /// In en, this message translates to:
  /// **'This device is outside your local network, so Torcav will not scan it.'**
  String get failureScanTargetNotLocal;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi scan history'**
  String get dataCatWifiScanHistory;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Speed test results'**
  String get dataCatSpeedTests;

  /// Data category name for stored diagnosis runs, interpolated into sentences.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis history'**
  String get dataCatDiagnoses;

  /// Export category label for stored diagnosis runs.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis history'**
  String get categoryDiagnosisHistory;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Security events'**
  String get dataCatSecurityEvents;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Known and trusted networks'**
  String get dataCatKnownNetworks;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Channel ratings history'**
  String get dataCatChannelRatings;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Heatmap sessions'**
  String get dataCatHeatmapSessions;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'LAN scan (latest)'**
  String get dataCatLanScan;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Device label overrides'**
  String get dataCatDeviceLabels;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Pinned networks'**
  String get dataCatPinnedNetworks;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Security score history'**
  String get dataCatScoreHistory;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Network context overrides'**
  String get dataCatNetworkContexts;

  /// Local data category name
  ///
  /// In en, this message translates to:
  /// **'Router hardening progress'**
  String get dataCatRouterHardening;

  /// Explainer risk bullet: side effects of intercepting resolver IPs
  ///
  /// In en, this message translates to:
  /// **'While it runs, other apps cannot ping the intercepted resolvers (e.g. 8.8.8.8) and encrypted DNS to them (DoH/DoT) is refused, so browsers fall back to regular DNS.'**
  String get risksBullet7;

  /// Call health advice when NAT is symmetric
  ///
  /// In en, this message translates to:
  /// **'Your router uses symmetric NAT, which can force calls through relays. Enabling UPnP on the router, or using mobile data for the call, usually helps.'**
  String get callHealthAdviceSymmetricNat;

  /// Call health advice when rating is below excellent
  ///
  /// In en, this message translates to:
  /// **'Call quality is limited by jitter or loss on your connection. Move closer to the router, prefer 5 GHz or cable, and pause large downloads during the call.'**
  String get callHealthAdviceJitter;

  /// Warning when Hive runs in-memory because the Keystore failed
  ///
  /// In en, this message translates to:
  /// **'Secure storage could not be opened, so settings changed now will not be saved. Your earlier data is untouched; restarting the phone usually fixes this.'**
  String get storageEphemeralNotice;

  /// Button to give a LAN device a nickname
  ///
  /// In en, this message translates to:
  /// **'Name this device'**
  String get deviceNicknameAdd;

  /// Button to change a LAN device nickname
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get deviceNicknameEdit;

  /// Title of the device nickname dialog
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get deviceNicknameDialogTitle;

  /// Hint text for device nickname
  ///
  /// In en, this message translates to:
  /// **'e.g. Ayşe\'s tablet'**
  String get deviceNicknameHint;

  /// Clears a device nickname
  ///
  /// In en, this message translates to:
  /// **'Remove name'**
  String get deviceNicknameClear;

  /// Operations hub group header for guest features
  ///
  /// In en, this message translates to:
  /// **'Having guests?'**
  String get opsGroupGuests;

  /// Operations hub subtitle for Wi-Fi QR sharing
  ///
  /// In en, this message translates to:
  /// **'Guests join by scanning — no typing the password'**
  String get opsWifiShareSubtitle;

  /// Title of the Wi-Fi QR sharing page
  ///
  /// In en, this message translates to:
  /// **'Share Wi-Fi'**
  String get wifiShareTitle;

  /// Intro text on Wi-Fi share page
  ///
  /// In en, this message translates to:
  /// **'Create a QR code for your network. Guests point their phone camera at it and join with one tap.'**
  String get wifiShareIntro;

  /// SSID field label
  ///
  /// In en, this message translates to:
  /// **'Network name (SSID)'**
  String get wifiShareSsidLabel;

  /// Security dropdown label
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get wifiShareSecurityLabel;

  /// WPA option
  ///
  /// In en, this message translates to:
  /// **'WPA / WPA2 / WPA3'**
  String get wifiShareSecurityWpa;

  /// WEP option
  ///
  /// In en, this message translates to:
  /// **'WEP (outdated)'**
  String get wifiShareSecurityWep;

  /// Open network option
  ///
  /// In en, this message translates to:
  /// **'Open (no password)'**
  String get wifiShareSecurityOpen;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi password'**
  String get wifiSharePasswordLabel;

  /// Tooltip for password visibility toggle
  ///
  /// In en, this message translates to:
  /// **'Show or hide password'**
  String get wifiShareTogglePassword;

  /// Hidden SSID switch
  ///
  /// In en, this message translates to:
  /// **'Hidden network'**
  String get wifiShareHiddenLabel;

  /// Shown instead of QR when SSID is empty
  ///
  /// In en, this message translates to:
  /// **'Enter the network name to create the code.'**
  String get wifiShareMissingSsid;

  /// Shown when WPA password is too short
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi passwords are at least 8 characters.'**
  String get wifiSharePasswordShort;

  /// Shown when WPA password is too long
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi passwords are at most 64 characters.'**
  String get wifiSharePasswordLong;

  /// Hint under the QR code
  ///
  /// In en, this message translates to:
  /// **'Open the camera on the guest\'s phone and point it at the code.'**
  String get wifiShareScanHint;

  /// Share QR image button
  ///
  /// In en, this message translates to:
  /// **'Share code'**
  String get wifiShareButton;

  /// Text accompanying the shared QR image
  ///
  /// In en, this message translates to:
  /// **'Scan to join \"{ssid}\"'**
  String wifiShareMessage(String ssid);

  /// Privacy note on Wi-Fi share page
  ///
  /// In en, this message translates to:
  /// **'The password is never saved or sent anywhere by Torcav. Note that anyone with the code or its image can join your network.'**
  String get wifiSharePrivacyNote;

  /// No description provided for @statusLevelGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get statusLevelGood;

  /// No description provided for @statusLevelAttention.
  ///
  /// In en, this message translates to:
  /// **'Attention'**
  String get statusLevelAttention;

  /// No description provided for @statusLevelProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get statusLevelProblem;

  /// No description provided for @statusLevelUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusLevelUnknown;

  /// No description provided for @statusTitleHealthy.
  ///
  /// In en, this message translates to:
  /// **'All good'**
  String get statusTitleHealthy;

  /// No description provided for @statusTitleDisconnected.
  ///
  /// In en, this message translates to:
  /// **'You\'re not on Wi-Fi'**
  String get statusTitleDisconnected;

  /// No description provided for @statusBodyDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Connect to a Wi-Fi network and its status shows up here.'**
  String get statusBodyDisconnected;

  /// No description provided for @statusTitleWeakSignal.
  ///
  /// In en, this message translates to:
  /// **'Your Wi-Fi signal is weak'**
  String get statusTitleWeakSignal;

  /// No description provided for @statusTitleCrowdedChannel.
  ///
  /// In en, this message translates to:
  /// **'Your router\'s channel is crowded'**
  String get statusTitleCrowdedChannel;

  /// No description provided for @statusTitleBufferbloat.
  ///
  /// In en, this message translates to:
  /// **'Your connection lags when it\'s busy'**
  String get statusTitleBufferbloat;

  /// No description provided for @statusTitleIspSlow.
  ///
  /// In en, this message translates to:
  /// **'You may not be getting the speed you pay for'**
  String get statusTitleIspSlow;

  /// No description provided for @statusTitleSlowDns.
  ///
  /// In en, this message translates to:
  /// **'Pages are slow to start loading'**
  String get statusTitleSlowDns;

  /// No description provided for @statusCauseHealthy.
  ///
  /// In en, this message translates to:
  /// **'Your signal and connection look fine right now.'**
  String get statusCauseHealthy;

  /// No description provided for @statusCauseWeakSignal.
  ///
  /// In en, this message translates to:
  /// **'Your phone is far from the router, or there are too many walls in between.'**
  String get statusCauseWeakSignal;

  /// No description provided for @statusCauseCrowdedChannel.
  ///
  /// In en, this message translates to:
  /// **'Nearby networks share your channel, and that slows you down.'**
  String get statusCauseCrowdedChannel;

  /// No description provided for @statusCauseBufferbloat.
  ///
  /// In en, this message translates to:
  /// **'While something downloads, calls and games lag.'**
  String get statusCauseBufferbloat;

  /// No description provided for @statusCauseIspSlow.
  ///
  /// In en, this message translates to:
  /// **'Your Wi-Fi is healthy; the slowdown looks to be on your provider\'s side.'**
  String get statusCauseIspSlow;

  /// No description provided for @statusCauseSlowDns.
  ///
  /// In en, this message translates to:
  /// **'Looking up web addresses (DNS) takes too long.'**
  String get statusCauseSlowDns;

  /// No description provided for @statusMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured: {metric}'**
  String statusMeasured(String metric);

  /// No description provided for @statusFixCta.
  ///
  /// In en, this message translates to:
  /// **'How do I fix it?'**
  String get statusFixCta;

  /// No description provided for @statusFixCtaSub.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step guide'**
  String get statusFixCtaSub;

  /// No description provided for @statusSpeedTestCta.
  ///
  /// In en, this message translates to:
  /// **'Run a speed test'**
  String get statusSpeedTestCta;

  /// No description provided for @statusSpeedTestCtaSub.
  ///
  /// In en, this message translates to:
  /// **'About 20 seconds'**
  String get statusSpeedTestCtaSub;

  /// No description provided for @statusOtherIssues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{+1 more minor issue} other{+{count} more minor issues}}'**
  String statusOtherIssues(int count);

  /// No description provided for @statusHideOtherIssues.
  ///
  /// In en, this message translates to:
  /// **'Hide minor issues'**
  String get statusHideOtherIssues;

  /// No description provided for @statusFixShort.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get statusFixShort;

  /// No description provided for @statusRecheck.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get statusRecheck;

  /// No description provided for @statusConnectedNetwork.
  ///
  /// In en, this message translates to:
  /// **'Connected network'**
  String get statusConnectedNetwork;

  /// No description provided for @statusRevealSsid.
  ///
  /// In en, this message translates to:
  /// **'Allow to see the network name'**
  String get statusRevealSsid;

  /// No description provided for @statusHealthScore.
  ///
  /// In en, this message translates to:
  /// **'Health score {score}/100'**
  String statusHealthScore(int score);

  /// No description provided for @statusExpertDetails.
  ///
  /// In en, this message translates to:
  /// **'Expert details'**
  String get statusExpertDetails;

  /// No description provided for @tileSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get tileSignal;

  /// No description provided for @tileSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get tileSpeed;

  /// No description provided for @tileSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get tileSecurity;

  /// No description provided for @signalStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get signalStrong;

  /// No description provided for @signalFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get signalFair;

  /// No description provided for @signalWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get signalWeak;

  /// No description provided for @signalCaptionStrong.
  ///
  /// In en, this message translates to:
  /// **'Good reception'**
  String get signalCaptionStrong;

  /// No description provided for @signalCaptionFair.
  ///
  /// In en, this message translates to:
  /// **'May slow down at times'**
  String get signalCaptionFair;

  /// No description provided for @signalCaptionWeak.
  ///
  /// In en, this message translates to:
  /// **'Speed may drop'**
  String get signalCaptionWeak;

  /// No description provided for @speedGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get speedGood;

  /// No description provided for @speedLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get speedLow;

  /// No description provided for @speedVeryLow.
  ///
  /// In en, this message translates to:
  /// **'Very low'**
  String get speedVeryLow;

  /// No description provided for @speedNotMeasured.
  ///
  /// In en, this message translates to:
  /// **'Not measured'**
  String get speedNotMeasured;

  /// No description provided for @speedCaptionVsPlan.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of your plan'**
  String speedCaptionVsPlan(int pct);

  /// No description provided for @speedCaptionRunTest.
  ///
  /// In en, this message translates to:
  /// **'Tap to test'**
  String get speedCaptionRunTest;

  /// No description provided for @securityCaptionNoAlerts.
  ///
  /// In en, this message translates to:
  /// **'No alerts'**
  String get securityCaptionNoAlerts;

  /// No description provided for @securityCaptionAlerts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 alert} other{{count} alerts}}'**
  String securityCaptionAlerts(int count);

  /// No description provided for @securityCaptionModerate.
  ///
  /// In en, this message translates to:
  /// **'Could be stronger'**
  String get securityCaptionModerate;

  /// No description provided for @securityCaptionAtRisk.
  ///
  /// In en, this message translates to:
  /// **'Weak protection'**
  String get securityCaptionAtRisk;

  /// No description provided for @securityCaptionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not checked yet'**
  String get securityCaptionUnknown;

  /// No description provided for @connCompareBasis.
  ///
  /// In en, this message translates to:
  /// **'Compared by signal strength, not by a speed test.'**
  String get connCompareBasis;

  /// No description provided for @fixGuideLabel.
  ///
  /// In en, this message translates to:
  /// **'Fix guide'**
  String get fixGuideLabel;

  /// No description provided for @fixGuideTitleWeakSignal.
  ///
  /// In en, this message translates to:
  /// **'Strengthen the signal'**
  String get fixGuideTitleWeakSignal;

  /// No description provided for @fixGuideTitleCrowdedChannel.
  ///
  /// In en, this message translates to:
  /// **'Change the channel'**
  String get fixGuideTitleCrowdedChannel;

  /// No description provided for @fixGuideTitleBufferbloat.
  ///
  /// In en, this message translates to:
  /// **'Cut lag under load'**
  String get fixGuideTitleBufferbloat;

  /// No description provided for @fixGuideTitleIspSlow.
  ///
  /// In en, this message translates to:
  /// **'Raise it with your provider'**
  String get fixGuideTitleIspSlow;

  /// No description provided for @fixGuideTitleSlowDns.
  ///
  /// In en, this message translates to:
  /// **'Speed up DNS'**
  String get fixGuideTitleSlowDns;

  /// No description provided for @fixWhatHappened.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get fixWhatHappened;

  /// No description provided for @fixStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steps · tap the ones you\'ve done'**
  String get fixStepsTitle;

  /// No description provided for @fixStepsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} steps'**
  String fixStepsProgress(int done, int total);

  /// No description provided for @fixOpenRouterPage.
  ///
  /// In en, this message translates to:
  /// **'Open the router page'**
  String get fixOpenRouterPage;

  /// No description provided for @fixRecommendedChannel.
  ///
  /// In en, this message translates to:
  /// **'Recommended channel: {channel}'**
  String fixRecommendedChannel(int channel);

  /// No description provided for @fixOpenDnsOptimizer.
  ///
  /// In en, this message translates to:
  /// **'Change DNS on this phone'**
  String get fixOpenDnsOptimizer;

  /// No description provided for @fixOpenPlanReport.
  ///
  /// In en, this message translates to:
  /// **'Open the provider report'**
  String get fixOpenPlanReport;

  /// No description provided for @fixOpenHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Find weak rooms on a map'**
  String get fixOpenHeatmap;

  /// No description provided for @fixOpenHardening.
  ///
  /// In en, this message translates to:
  /// **'Router settings wizard'**
  String get fixOpenHardening;

  /// No description provided for @fixOpenExpertTool.
  ///
  /// In en, this message translates to:
  /// **'Expert: open the detailed tool'**
  String get fixOpenExpertTool;

  /// No description provided for @fixHandsOffNote.
  ///
  /// In en, this message translates to:
  /// **'Torcav never touches your router; you make the change. Your router password never enters the app — the page opens in your own browser.'**
  String get fixHandsOffNote;

  /// No description provided for @fixRecheckCta.
  ///
  /// In en, this message translates to:
  /// **'Done — measure again'**
  String get fixRecheckCta;

  /// No description provided for @fixRecheckRunning.
  ///
  /// In en, this message translates to:
  /// **'Measuring again…'**
  String get fixRecheckRunning;

  /// No description provided for @fixRecheckRunningBody.
  ///
  /// In en, this message translates to:
  /// **'Running the same checks to see whether the change helped.'**
  String get fixRecheckRunningBody;

  /// No description provided for @fixRecheckFailed.
  ///
  /// In en, this message translates to:
  /// **'The measurement couldn\'t finish.'**
  String get fixRecheckFailed;

  /// No description provided for @fixResultFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get fixResultFixed;

  /// No description provided for @fixResultFixedBody.
  ///
  /// In en, this message translates to:
  /// **'This issue no longer shows up in the measurements.'**
  String get fixResultFixedBody;

  /// No description provided for @fixResultImproved.
  ///
  /// In en, this message translates to:
  /// **'A bit better'**
  String get fixResultImproved;

  /// No description provided for @fixResultImprovedBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s smaller, but not gone. Try the remaining steps too.'**
  String get fixResultImprovedBody;

  /// No description provided for @fixResultUnchanged.
  ///
  /// In en, this message translates to:
  /// **'No change yet'**
  String get fixResultUnchanged;

  /// No description provided for @fixResultUnchangedBody.
  ///
  /// In en, this message translates to:
  /// **'The measurements haven\'t changed. Make sure the setting was saved, or try the next step.'**
  String get fixResultUnchangedBody;

  /// No description provided for @fixNextCause.
  ///
  /// In en, this message translates to:
  /// **'Next thing to look at: {cause}'**
  String fixNextCause(String cause);

  /// No description provided for @fixBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get fixBefore;

  /// No description provided for @fixAfter.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get fixAfter;

  /// No description provided for @fixBackToStatus.
  ///
  /// In en, this message translates to:
  /// **'Back to status'**
  String get fixBackToStatus;

  /// No description provided for @fixTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Measure again'**
  String get fixTryAgain;

  /// No description provided for @expertViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Expert view'**
  String get expertViewTitle;

  /// No description provided for @expertViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows raw values (dBm, channel, IP) and the expert tools.'**
  String get expertViewSubtitle;

  /// No description provided for @toolsExpertGroup.
  ///
  /// In en, this message translates to:
  /// **'Expert tools'**
  String get toolsExpertGroup;

  /// No description provided for @toolsExpertHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on the expert view to see more tools and raw values.'**
  String get toolsExpertHint;

  /// No description provided for @toolsNearbyNetworks.
  ///
  /// In en, this message translates to:
  /// **'Nearby Wi-Fi networks'**
  String get toolsNearbyNetworks;

  /// No description provided for @toolsNearbyNetworksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live signal, channel and security type'**
  String get toolsNearbyNetworksSubtitle;

  /// No description provided for @settingsPlanSpeed.
  ///
  /// In en, this message translates to:
  /// **'My plan speed'**
  String get settingsPlanSpeed;

  /// No description provided for @settingsPlanSpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'We use it to tell you whether you get what you pay for.'**
  String get settingsPlanSpeedDesc;

  /// No description provided for @settingsPlanSpeedNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsPlanSpeedNotSet;

  /// No description provided for @settingsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get settingsAdvanced;

  /// No description provided for @settingsAdvancedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning, deep scan and other details'**
  String get settingsAdvancedSubtitle;

  /// No description provided for @onboardingIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll tell you why your internet is slow.'**
  String get onboardingIntroTitle;

  /// No description provided for @onboardingIntroBody.
  ///
  /// In en, this message translates to:
  /// **'No technical knowledge needed. Torcav checks, finds the cause and shows you what to do.'**
  String get onboardingIntroBody;

  /// No description provided for @onboardingPromisePlain.
  ///
  /// In en, this message translates to:
  /// **'Says what\'s wrong in plain words'**
  String get onboardingPromisePlain;

  /// No description provided for @onboardingPromiseSteps.
  ///
  /// In en, this message translates to:
  /// **'Shows step by step how to fix it'**
  String get onboardingPromiseSteps;

  /// No description provided for @onboardingPromisePrivate.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this phone; no account needed'**
  String get onboardingPromisePrivate;

  /// No description provided for @onboardingLocationWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Seeing your network\'s name needs one permission'**
  String get onboardingLocationWhyTitle;

  /// No description provided for @onboardingLocationWhyBody.
  ///
  /// In en, this message translates to:
  /// **'Android shows Wi-Fi network names to apps only with the location permission.'**
  String get onboardingLocationWhyBody;

  /// No description provided for @onboardingLocationPromise.
  ///
  /// In en, this message translates to:
  /// **'Torcav doesn\'t read or store your location; the permission is only for seeing network names.'**
  String get onboardingLocationPromise;

  /// No description provided for @onboardingPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'How fast is your internet plan?'**
  String get onboardingPlanTitle;

  /// No description provided for @onboardingPlanBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s on your bill or in your provider\'s app. We use it to tell you whether you get what you pay for.'**
  String get onboardingPlanBody;

  /// No description provided for @onboardingPlanField.
  ///
  /// In en, this message translates to:
  /// **'Plan speed'**
  String get onboardingPlanField;

  /// No description provided for @onboardingPlanSkip.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know — I\'ll add it later'**
  String get onboardingPlanSkip;

  /// No description provided for @onboardingAgreeTitle.
  ///
  /// In en, this message translates to:
  /// **'One last step'**
  String get onboardingAgreeTitle;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @statusTitleMobile.
  ///
  /// In en, this message translates to:
  /// **'You\'re on mobile data'**
  String get statusTitleMobile;

  /// No description provided for @statusBodyMobile.
  ///
  /// In en, this message translates to:
  /// **'Your internet comes through {network}. Connect to Wi-Fi to see your home network here.'**
  String statusBodyMobile(String network);

  /// No description provided for @statusMobileNetworkFallback.
  ///
  /// In en, this message translates to:
  /// **'the mobile network'**
  String get statusMobileNetworkFallback;

  /// No description provided for @statusUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {ago}'**
  String statusUpdatedAgo(String ago);

  /// No description provided for @bgWatchTitle.
  ///
  /// In en, this message translates to:
  /// **'While the app was closed'**
  String get bgWatchTitle;

  /// No description provided for @bgWatchOutages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 internet outage} other{{count} internet outages}}'**
  String bgWatchOutages(int count);

  /// No description provided for @bgWatchDnsFailures.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 DNS failure} other{{count} DNS failures}}'**
  String bgWatchDnsFailures(int count);

  /// No description provided for @bgWatchWeakSignal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{weak signal once} other{weak signal {count} times}}'**
  String bgWatchWeakSignal(int count);

  /// No description provided for @bgWatchAccessPoints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unfamiliar access point} other{{count} unfamiliar access points}}'**
  String bgWatchAccessPoints(int count);

  /// No description provided for @bgWatchSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Background check — last 24 hours'**
  String get bgWatchSheetTitle;

  /// No description provided for @bgWatchCheckNote.
  ///
  /// In en, this message translates to:
  /// **'Checks run when Android allows (about every 30 min); times are check times, not exact start times.'**
  String get bgWatchCheckNote;

  /// No description provided for @bgFindingInternetDown.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi was connected but had no internet'**
  String get bgFindingInternetDown;

  /// No description provided for @bgFindingInternetRestored.
  ///
  /// In en, this message translates to:
  /// **'Internet back (problem first seen at the {since} check)'**
  String bgFindingInternetRestored(String since);

  /// No description provided for @bgFindingDnsFailure.
  ///
  /// In en, this message translates to:
  /// **'The modem\'s DNS did not answer'**
  String get bgFindingDnsFailure;

  /// No description provided for @bgFindingDnsRestored.
  ///
  /// In en, this message translates to:
  /// **'DNS answering again (problem first seen at the {since} check)'**
  String bgFindingDnsRestored(String since);

  /// No description provided for @bgFindingWeakSignal.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi signal got weak ({rssi} dBm)'**
  String bgFindingWeakSignal(int rssi);

  /// No description provided for @bgFindingUnfamiliarAp.
  ///
  /// In en, this message translates to:
  /// **'The phone joined an access point not seen on this network before'**
  String get bgFindingUnfamiliarAp;

  /// No description provided for @bgFindingEnvShift.
  ///
  /// In en, this message translates to:
  /// **'Nearby networks went from {from} to {to}'**
  String bgFindingEnvShift(int from, int to);

  /// No description provided for @monitorNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi has no internet'**
  String get monitorNoInternetTitle;

  /// No description provided for @monitorNoInternetBody.
  ///
  /// In en, this message translates to:
  /// **'Your phone is on Wi-Fi but cannot reach the internet. Restarting the modem usually helps; details are in Torcav.'**
  String get monitorNoInternetBody;

  /// No description provided for @monitorDnsFailureTitle.
  ///
  /// In en, this message translates to:
  /// **'Your modem\'s DNS is not answering'**
  String get monitorDnsFailureTitle;

  /// No description provided for @monitorDnsFailureBody.
  ///
  /// In en, this message translates to:
  /// **'The internet is reachable, but site names cannot be looked up. Open Torcav for the steps to fix it.'**
  String get monitorDnsFailureBody;

  /// No description provided for @bgLastCheck.
  ///
  /// In en, this message translates to:
  /// **'Last check: {ago}'**
  String bgLastCheck(String ago);

  /// No description provided for @bgNeverRan.
  ///
  /// In en, this message translates to:
  /// **'No check has run yet'**
  String get bgNeverRan;

  /// No description provided for @bgStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Background monitoring could not be started.'**
  String get bgStartFailed;

  /// No description provided for @apWatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Access-point watch'**
  String get apWatchTitle;

  /// No description provided for @apWatchOn.
  ///
  /// In en, this message translates to:
  /// **'On — tells you if an unfamiliar access point joins your network.'**
  String get apWatchOn;

  /// No description provided for @apWatchOff.
  ///
  /// In en, this message translates to:
  /// **'Needs location set to “Allow all the time”; without it Android hides access points from background checks.'**
  String get apWatchOff;

  /// No description provided for @apWatchGrant.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get apWatchGrant;

  /// No description provided for @apWatchDisclosureTitle.
  ///
  /// In en, this message translates to:
  /// **'Location in the background'**
  String get apWatchDisclosureTitle;

  /// No description provided for @apWatchDisclosureDesc.
  ///
  /// In en, this message translates to:
  /// **'Android only reveals which Wi-Fi access point you\'re on in the background if location is allowed all the time. Torcav uses it only to notice an unfamiliar access point; your location is not recorded and never leaves the device.'**
  String get apWatchDisclosureDesc;

  /// No description provided for @apWatchSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose “Allow all the time” on the next screen.'**
  String get apWatchSettingsHint;

  /// No description provided for @signalGraphScanNote.
  ///
  /// In en, this message translates to:
  /// **'Other networks can only be read by a Wi-Fi scan, which Android allows 4 times per 2 minutes; the chart moves at that pace.'**
  String get signalGraphScanNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'ku', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'ku':
      return AppLocalizationsKu();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
