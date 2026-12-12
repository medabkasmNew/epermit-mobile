/// Central place for all API endpoints.
///
/// Paths have NO leading slash, so they append correctly to [baseUrl].
class ApiEndpoints {
  ApiEndpoints._(); // Prevent instantiation

  // ── Base URL ────────────────────────────────────────────────
  // Set per environment at build time (never edit source to deploy):
  //
  //   Dev (default):
  //     flutter run -d chrome --web-port=5000
  //
  //   Plant over plain HTTP (today):
  //     flutter build web --dart-define=API_BASE_URL=http://10.60.1.6:8000/api/v1/
  //
  //   Behind nginx, same origin (future):
  //     flutter build web --dart-define=API_BASE_URL=/api/v1/
  //
  // MUST end with a trailing slash, or Dio joins paths incorrectly.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.60.1.46:8000/api/v1/',
  );

  // ── Auth ────────────────────────────────────────────────────
  static const String login = 'auth/token/';
  static const String refresh = 'auth/token/refresh/';
  static const String smp3Overview = 'smp3-overview/';
  // ── Diagnostics ─────────────────────────────────────────────
  static const String health = 'health/';
  static const String whoami = 'whoami/';

  // ── Production ──────────────────────────────────────────────
  static const String productionList = 'production-list/';
  static const String smpPool = 'smp-pool/';
  static const String ccmPool = 'ccm-pool/';
  static const String smp3Status = 'smp3-status/';

  // ── CCM Details ─────────────────────────────────────────────
  static const String ccmHeatInCast = 'ccm-heat-in-cast/';
  static const String ccmTundishStatus = 'ccm-tundish-status/';
  static const String ccmActiveHeats = 'ccm-active-heats/';
  static const String ccmProductionReport = 'ccm-production-report/';
  static const String ccmAnalysis = 'ccm-analysis/';

  // ── LF Details ──────────────────────────────────────────────
  static const String lf1CurrentHeat = 'lf1-current-heat/';
  static const String lf2CurrentHeat = 'lf2-current-heat/';
  static const String lf1Analysis = 'lf1-analysis/';
  static const String lf2Analysis = 'lf2-analysis/';
  static const String lfUpdateHeat = 'lf-update-heat/';

  // ── PLC Extra Data ──────────────────────────────────────────
  static const String lf1PlcExtra = 'lf1-plc-extra/';
  static const String lf2PlcExtra = 'lf2-plc-extra/';

  // ── Live Polling (each call writes to SMP3_STATUS) ──────────
  static const String eafData = 'eaf-data/';
  static const String ccmData = 'ccm-data/';
  static const String lf1Data = 'lf1-data/';
  static const String lf2Data = 'lf2-data/';

  // ── Trends (JSON) ───────────────────────────────────────────
  static const String trendsHeatDurationScatter = 'trends-heat-duration-scatter/';
  static const String trendsHeatDurationBar = 'trends-heat-duration-bar/';
  static const String trendsProductivityPerHeat = 'trends-productivity-per-heat/';
  static const String trendsMonthlyPowerOnVsDelay = 'trends-monthly-power-on-vs-delay/';
  static const String trendsBestHeatTable = 'trends-best-heat-table/';
  static const String trendsTotalTimePie = 'trends-total-time-pie/';

  // ── Charts (Plotly HTML, loaded via Dio then shown in an iframe) ──
  static const String chartHeatDurationScatter = 'charts/heat-duration-scatter/';
  static const String chartHeatDurationBar = 'charts/heat-duration-bar/';
  static const String chartProductivityPerHeat = 'charts/productivity-per-heat/';
  static const String chartMonthlyPowerOnVsDelay = 'charts/monthly-power-on-vs-delay/';
  static const String chartBestHeatTable = 'charts/best-heat-table/';
  static const String chartTotalTimePie = 'charts/total-time-pie/';

  // ── Reports ─────────────────────────────────────────────────
  static const String _reportsHeat = 'reports/heat/';

  /// Builds the report path for one heat,
  /// e.g. reportHeat('24A1234') -> 'reports/heat/24A1234/'.
  /// The heat number is URL-encoded, so no caller assembles paths by hand.
  static String reportHeat(String heatNumber) =>
      '$_reportsHeat${Uri.encodeComponent(heatNumber)}/';

  // ── Public endpoints (sent WITHOUT the Authorization header) ──
  static const Set<String> _publicPaths = {login, refresh, health};

  /// True when [path] must be sent without a Bearer token.
  /// Expects the relative path exactly as passed to Dio.
  static bool isPublic(String path) => _publicPaths.contains(path);
}