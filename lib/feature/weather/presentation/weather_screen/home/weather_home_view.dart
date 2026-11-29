import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/core/theme/app_colors.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_view_data.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/utils/weather_icon_helper.dart';

/// Home presentation. Data and navigation come from the existing cubits and shell.
class WeatherHomeView extends StatelessWidget {
  const WeatherHomeView({
    super.key,
    required this.data,
    required this.isSaved,
    required this.onToggleSaved,
    required this.onChooseCity,
    required this.onHourly,
    required this.onDaily,
    required this.onRefresh,
    this.onPhotoCredit,
  });

  final HomeWeatherViewData data;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  final VoidCallback onChooseCity;
  final VoidCallback onHourly;
  final VoidCallback onDaily;
  final Future<void> Function() onRefresh;
  final VoidCallback? onPhotoCredit;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final width = MediaQuery.sizeOf(context).width;
    final heroHeight = 340.0 + top + (scale > 1 ? (scale - 1) * 145 : 0);
    final horizontal = width < 350 ? 16.0 : 20.0;
    final tempSize = width < 350 ? 80.0 : 92.0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Material(
        color: AppColors.homeCanvas,
        child: RefreshIndicator(
          color: AppColors.homeAccent,
          backgroundColor: AppColors.homeCanvas,
          onRefresh: onRefresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: heroHeight + 64,
                          child: _CityBackdrop(data: data),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                horizontal,
                                top + 8,
                                8,
                                0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _CitySelector(
                                      city: data.city,
                                      onTap: onChooseCity,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: isSaved
                                        ? 'Remove saved city'
                                        : 'Save city',
                                    onPressed: onToggleSaved,
                                    iconSize: 24,
                                    constraints: const BoxConstraints(
                                      minWidth: 48,
                                      minHeight: 48,
                                    ),
                                    icon: Icon(
                                      isSaved
                                          ? Icons.bookmark
                                          : Icons.bookmark_border,
                                      color: isSaved
                                          ? AppColors.homeAccent
                                          : AppColors.homeText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: scale > 1.3 ? 24 : 34),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: horizontal,
                              ),
                              child: _HeroCopy(
                                data: data,
                                temperatureSize: tempSize,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: width < 350 ? 12 : 16,
                              ),
                              child: Column(
                                children: [
                                  _Panel(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                        horizontal: 5,
                                      ),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Expanded(
                                              child: _Metric(
                                                Icons.air,
                                                data.wind,
                                                'Wind',
                                              ),
                                            ),
                                            const VerticalDivider(
                                              width: 1,
                                              color: AppColors.homeBorder,
                                            ),
                                            Expanded(
                                              child: _Metric(
                                                Icons.water_drop_outlined,
                                                data.humidity,
                                                'Humidity',
                                              ),
                                            ),
                                            const VerticalDivider(
                                              width: 1,
                                              color: AppColors.homeBorder,
                                            ),
                                            Expanded(
                                              child: _Metric(
                                                Icons.wb_sunny_outlined,
                                                data.uv,
                                                'UV index',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _Panel(
                                    child: Column(
                                      children: [
                                        _SectionHeader(
                                          'Hourly forecast',
                                          onHourly,
                                        ),
                                        const Divider(
                                          height: 1,
                                          color: AppColors.homeBorder,
                                        ),
                                        if (data.hourly.isEmpty)
                                          const _UnavailableLine(
                                            'Hourly forecast unavailable',
                                          )
                                        else
                                          SizedBox(
                                            height: 132 +
                                                (scale > 1
                                                    ? (scale - 1) * 55
                                                    : 0),
                                            child: ListView.separated(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 8,
                                              ),
                                              scrollDirection: Axis.horizontal,
                                              itemCount: data.hourly.length,
                                              separatorBuilder: (_, __) =>
                                                  const SizedBox(width: 4),
                                              itemBuilder: (_, index) => _Hour(
                                                point: data.hourly[index],
                                                selected: index == 0,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  _Panel(
                                    child: Column(
                                      children: [
                                        _SectionHeader(
                                          '7-day forecast',
                                          onDaily,
                                        ),
                                        const Divider(
                                          height: 1,
                                          color: AppColors.homeBorder,
                                        ),
                                        if (data.daily.isEmpty)
                                          const _UnavailableLine(
                                            'Daily forecast unavailable',
                                          )
                                        else
                                          for (var i = 0;
                                              i < data.daily.take(7).length;
                                              i++) ...[
                                            if (i > 0)
                                              const Divider(
                                                height: 1,
                                                indent: 14,
                                                endIndent: 14,
                                                color: AppColors.homeBorder,
                                              ),
                                            _Day(point: data.daily[i]),
                                          ],
                                      ],
                                    ),
                                  ),
                                  if (data.photoCredit != null)
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton(
                                        onPressed: onPhotoCredit,
                                        child: Text(
                                          data.photoCredit!,
                                          style: const TextStyle(
                                            color: AppColors.homeMuted,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class WeatherHomeStatus extends StatelessWidget {
  const WeatherHomeStatus({
    super.key,
    required this.title,
    this.detail,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.onSecondary,
    this.busy = false,
  });

  final String title;
  final String? detail;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.homeCanvas,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (busy) ...[
                    const CircularProgressIndicator(
                      color: AppColors.homeAccent,
                    ),
                    const SizedBox(height: 20),
                  ],
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.homeText,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (detail != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      detail!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.homeMuted,
                        fontSize: 14,
                      ),
                    ),
                  ],
                  if (actionLabel != null && onAction != null) ...[
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: onAction,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.homeAccent,
                        foregroundColor: AppColors.homeCanvas,
                        minimumSize: const Size(48, 48),
                      ),
                      child: Text(actionLabel!),
                    ),
                  ],
                  if (secondaryLabel != null && onSecondary != null)
                    TextButton(
                      onPressed: onSecondary,
                      child: Text(
                        secondaryLabel!,
                        style: const TextStyle(color: AppColors.homeAccent),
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
}

class _CityBackdrop extends StatelessWidget {
  const _CityBackdrop({required this.data});

  final HomeWeatherViewData data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _Photo(data: data),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xD0090E15),
                Color(0x70090E15),
                Color(0x16090E15),
              ],
              stops: [0, 0.48, 1],
            ),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xA8090E15),
                Color(0x00090E15),
                Color(0x30090E15),
                AppColors.homeCanvas,
              ],
              stops: [0, 0.22, 0.58, 1],
            ),
          ),
        ),
      ],
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.data});

  final HomeWeatherViewData data;

  @override
  Widget build(BuildContext context) {
    final asset = data.photoAsset;
    if (asset == null) return const _NeutralFallback();
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: data.photoAlignment,
      errorBuilder: (_, __, ___) => const _NeutralFallback(),
    );
  }
}

class _NeutralFallback extends StatelessWidget {
  const _NeutralFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF29394C), AppColors.homeCanvas],
        ),
      ),
    );
  }
}

class _CitySelector extends StatelessWidget {
  const _CitySelector({required this.city, required this.onTap});

  final String city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            const Icon(
              Icons.place_outlined,
              size: 20,
              color: AppColors.homeText,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                city,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.homeText,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 18,
              color: AppColors.homeText,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.data, required this.temperatureSize});

  final HomeWeatherViewData data;
  final double temperatureSize;

  @override
  Widget build(BuildContext context) {
    final temperature = GoogleFonts.poppins(
      fontSize: temperatureSize,
      height: 1.04,
      fontWeight: FontWeight.w300,
      letterSpacing: temperatureSize > 84 ? -5 : -4,
      color: AppColors.homeText,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.date,
          style: const TextStyle(color: AppColors.homeText, fontSize: 14),
        ),
        Text(data.temperature, style: temperature),
        Text(
          data.condition,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: AppColors.homeText,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          'Feels like ${data.feelsLike}',
          style: const TextStyle(fontSize: 14, color: AppColors.homeMuted),
        ),
        const SizedBox(height: 4),
        Text(
          'H: ${data.high}    L: ${data.low}',
          style: const TextStyle(fontSize: 15, color: AppColors.homeText),
        ),
      ],
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.homeSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.homeBorder),
      ),
      child: child,
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.icon, this.value, this.label);

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label $value',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 23, color: AppColors.homeMuted),
            const SizedBox(height: 6),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.homeText,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: AppColors.homeMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, this.onTap);

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.homeText,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 22,
                color: AppColors.homeMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hour extends StatelessWidget {
  const _Hour({required this.point, required this.selected});

  final HomeForecastPoint point;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final extra = (MediaQuery.textScalerOf(context).scale(1) - 1)
        .clamp(0.0, 3.0)
        .toDouble();
    final sun = point.iconCode.startsWith('01');
    return Semantics(
      label: '${point.label}, ${point.condition}, ${point.temperature}',
      excludeSemantics: true,
      child: Container(
        width: 60 + extra * 36,
        decoration: BoxDecoration(
          color: selected ? const Color(0x223B83CF) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 3),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              point.label,
              style: TextStyle(
                fontSize: 12,
                color: selected ? AppColors.homeAccent : AppColors.homeMuted,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 26,
              child: buildWeatherIcon(
                iconCode: point.iconCode,
                size: 24,
                color: sun ? AppColors.homeSun : AppColors.homeText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              point.temperature,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.homeText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.point});

  final HomeForecastPoint point;

  @override
  Widget build(BuildContext context) {
    final sun = point.iconCode.startsWith('01');
    return Semantics(
      label:
          '${point.label}, ${point.condition}, low ${point.low ?? HomeWeatherViewData.unavailable}, high ${point.temperature}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Text(
                point.label,
                style: const TextStyle(fontSize: 14, color: AppColors.homeText),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: buildWeatherIcon(
                  iconCode: point.iconCode,
                  size: 24,
                  color: sun ? AppColors.homeSun : AppColors.homeText,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                point.low ?? HomeWeatherViewData.unavailable,
                textAlign: TextAlign.end,
                style:
                    const TextStyle(color: AppColors.homeMuted, fontSize: 14),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: Text(
                point.temperature,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.homeText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnavailableLine extends StatelessWidget {
  const _UnavailableLine(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        message,
        style: const TextStyle(color: AppColors.homeMuted),
      ),
    );
  }
}
