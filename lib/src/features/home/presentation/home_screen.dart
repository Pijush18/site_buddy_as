import 'package:flutter/material.dart';
import 'package:site_buddy_as/src/core/localization/l10n.dart';
import 'package:site_buddy_as/src/core/theme/app_colors.dart';

// ============================================================================
// SiteBuddy Home Screen - Industrial Dashboard
// Supports light/dark theme via system setting, localization, no bottom nav
// ============================================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = L10n.of(context);

    return Scaffold(
      backgroundColor: isDark ? AppColors.deepCharcoal : AppColors.surfaceLightBg,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.deepCharcoal : AppColors.surfaceLightBg,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Icon(
              Icons.precision_manufacturing,
              color: AppColors.cyberBlue,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              l10n?.appTitle ?? 'SITEBUDDY',
              style: TextStyle(
                color: AppColors.safetyOrange,
                fontWeight: FontWeight.w900,
                fontSize: 18,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          Text(
            'SYS_V2.4.0',
            style: TextStyle(
              color: isDark ? AppColors.textSecondary : AppColors.textHint,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            Icons.settings_input_component,
            color: AppColors.cyberBlue,
            size: 24,
          ),
          const SizedBox(width: 12),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppColors.cyberBlue.withValues(alpha: 0.1),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 768;
            return Column(
              children: [
                // Smart Assistant + Telemetry
                isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 8, child: _buildSmartAssistantCard(isDark, l10n)),
                          const SizedBox(width: 12),
                          Expanded(flex: 4, child: _buildTelemetrySidebar(isDark, l10n)),
                        ],
                      )
                    : Column(
                        children: [
                          _buildSmartAssistantCard(isDark, l10n),
                          const SizedBox(height: 12),
                          _buildTelemetrySidebar(isDark, l10n),
                        ],
                      ),
                const SizedBox(height: 12),
                // Recent Projects Table
                _buildProjectsTable(isDark, l10n),
                const SizedBox(height: 12),
                // Site Visualization
                _buildSiteVisualization(isDark),
              ],
            );
          },
        ),
      ),
    );
  }

  // =========================================================================
  // SMART ASSISTANT INSIGHTS CARD
  // =========================================================================
  Widget _buildSmartAssistantCard(bool isDark, L10n? l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.charcoal800 : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.psychology,
                size: 96,
                color: isDark ? AppColors.textPrimary : AppColors.charcoal500,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.hub, color: AppColors.safetyOrange, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    l10n?.smartAssistant ?? 'Smart Assistant',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      color: isDark ? AppColors.textSecondary : AppColors.textHint,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Site integrity optimal. Concrete cure at ',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                  color: isDark ? AppColors.textPrimary : AppColors.charcoal900,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '84%',
                      style: TextStyle(color: AppColors.cyberBlue),
                    ),
                    const TextSpan(text: ' in Sector 7-G.'),
                  ],
                ),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                  color: isDark ? AppColors.textPrimary : AppColors.charcoal900,
                ),
              ),
              const SizedBox(height: 16),
              // Stats Grid
              Row(
                children: [
                  Expanded(
                    child: _buildStatBox(
                      'Risk Assessment',
                      'LOW_IMPACT',
                      AppColors.success,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatBox(
                      'Weather Delay',
                      '0.4H ESTIMATED',
                      AppColors.safetyOrange,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatBox(
                      'Supply Chain',
                      'ON_SCHEDULE',
                      AppColors.cyberBlue,
                      isDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Action Buttons
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.safetyOrange,
                      foregroundColor: AppColors.textOnPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      textStyle: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    child: Text(l10n?.generateReport ?? 'Generate Full Report'),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.cyberBlue,
                      side: BorderSide(
                        color: AppColors.cyberBlue.withValues(alpha: 0.3),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      textStyle: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    child: Text(l10n?.close ?? 'Dismiss'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // STAT BOX
  // =========================================================================
  Widget _buildStatBox(String label, String value, Color valueColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.charcoal700 : AppColors.surfaceLightBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: isDark ? AppColors.textSecondary : AppColors.textHint,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // TELEMETRY SIDEBAR
  // =========================================================================
  Widget _buildTelemetrySidebar(bool isDark, L10n? l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.charcoal800 : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n?.dashboard ?? 'Live Telemetry',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: isDark ? AppColors.textSecondary : AppColors.textHint,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.cyberBlue.withValues(alpha: 0.1),
                ),
                child: Text(
                  'REFRESH_2S',
                  style: TextStyle(
                    fontSize: 10,
                    fontFamily: 'monospace',
                    color: AppColors.cyberBlue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTelemetryRow(
            Icons.thermostat,
            'Ambient Temp',
            '24.8',
            '\u00B0C',
            isDark,
          ),
          Divider(
            color: isDark ? AppColors.charcoal700 : AppColors.borderLight,
            height: 24,
          ),
          _buildTelemetryRow(
            Icons.water_drop,
            'Rel. Humidity',
            '52',
            '%',
            isDark,
          ),
          Divider(
            color: isDark ? AppColors.charcoal700 : AppColors.borderLight,
            height: 24,
          ),
          const SizedBox(height: 4),
          _buildCureProgress(isDark),
        ],
      ),
    );
  }

  // =========================================================================
  // TELEMETRY ROW
  // =========================================================================
  Widget _buildTelemetryRow(
    IconData icon,
    String label,
    String value,
    String unit,
    bool isDark,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: isDark ? AppColors.textSecondary : AppColors.textHint,
              ),
            ),
            const SizedBox(height: 4),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: AppColors.cyberBlue,
                    ),
                  ),
                  TextSpan(
                    text: ' $unit',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDark ? AppColors.textSecondary : AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Icon(
            icon,
            size: 20,
            color: isDark ? AppColors.charcoal600 : AppColors.border,
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // CURE PROGRESS
  // =========================================================================
  Widget _buildCureProgress(bool isDark) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Concrete Cure Stage',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
                color: isDark ? AppColors.textSecondary : AppColors.textHint,
              ),
            ),
            Text(
              'STAGE_04 / 05',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.safetyOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: 0.84,
            minHeight: 4,
            backgroundColor: isDark ? AppColors.charcoal700 : AppColors.borderLight,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.safetyOrange),
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // RECENT PROJECTS TABLE
  // =========================================================================
  Widget _buildProjectsTable(bool isDark, L10n? l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.charcoal800 : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n?.recentProjects ?? 'Recent Active Projects',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: isDark ? AppColors.textSecondary : AppColors.textHint,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.cyberBlue,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'View Archive',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(
                isDark ? AppColors.charcoal700 : AppColors.surfaceLightBg,
              ),
              dataRowMinHeight: 44,
              dataRowMaxHeight: 52,
              columnSpacing: 24,
              headingTextStyle: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: isDark ? AppColors.textSecondary : AppColors.textHint,
              ),
              columns: const [
                DataColumn(label: Text('PROJECT ID')),
                DataColumn(label: Text('SITE LOCATION')),
                DataColumn(label: Text('PERSONNEL')),
                DataColumn(label: Text('LAST SYNC')),
                DataColumn(label: Text('STATUS')),
                DataColumn(label: Text('ACTION')),
              ],
              rows: [
                _buildProjectRow(
                  id: 'PX-9022',
                  location: 'Neo-Port Terminal A',
                  personnel: '42 Units',
                  sync: '2M AGO',
                  isActive: true,
                  isDark: isDark,
                  l10n: l10n,
                ),
                _buildProjectRow(
                  id: 'PX-7741',
                  location: 'South Rig Extension',
                  personnel: '18 Units',
                  sync: '14M AGO',
                  isActive: false,
                  isDark: isDark,
                  l10n: l10n,
                ),
                _buildProjectRow(
                  id: 'PX-5501',
                  location: 'Vantage Point Hub',
                  personnel: '09 Units',
                  sync: '1H AGO',
                  isActive: true,
                  isDark: isDark,
                  l10n: l10n,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // PROJECT TABLE ROW
  // =========================================================================
  DataRow _buildProjectRow({
    required String id,
    required String location,
    required String personnel,
    required String sync,
    required bool isActive,
    required bool isDark,
    L10n? l10n,
  }) {
    return DataRow(
      cells: [
        DataCell(Text(
          id,
          style: TextStyle(
            fontFamily: 'monospace',
            color: AppColors.cyberBlue,
            fontSize: 12,
          ),
        )),
        DataCell(Text(
          location,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? AppColors.textPrimary : AppColors.charcoal900,
          ),
        )),
        DataCell(Text(
          personnel,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? AppColors.textPrimary : AppColors.charcoal900,
          ),
        )),
        DataCell(Text(
          sync,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? AppColors.textSecondary : AppColors.textHint,
          ),
        )),
        DataCell(_buildStatusBadge(isActive, isDark, l10n)),
        DataCell(
          Icon(
            Icons.open_in_new,
            size: 18,
            color: isDark ? AppColors.textSecondary : AppColors.textHint,
          ),
        ),
      ],
    );
  }

  // =========================================================================
  // STATUS BADGE
  // =========================================================================
  Widget _buildStatusBadge(bool isActive, bool isDark, L10n? l10n) {
    final color = isActive ? AppColors.structuralOk : AppColors.safetyOrange;
    final label = isActive ? (l10n?.ok ?? 'Active') : 'Pending';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  // =========================================================================
  // SITE VISUALIZATION
  // =========================================================================
  Widget _buildSiteVisualization(bool isDark) {
    return Container(
      height: 192,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [AppColors.charcoal700, AppColors.charcoal900]
              : [AppColors.surfaceLightBg, AppColors.borderLight],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              Icons.videocam,
              size: 48,
              color: (isDark ? AppColors.textSecondary : AppColors.textHint)
                  .withValues(alpha: 0.3),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.structuralOk,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Live Site Camera 01',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'NEO-PORT TERMINAL A | GATE 4 ACCESS',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.textSecondary : AppColors.textHint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
