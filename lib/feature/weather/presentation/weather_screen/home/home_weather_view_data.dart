import 'package:flutter/material.dart';

class HomeForecastPoint {
  const HomeForecastPoint({
    required this.label,
    required this.temperature,
    required this.condition,
    required this.iconCode,
    this.low,
  });

  final String label;
  final String temperature;
  final String condition;
  final String iconCode;
  final String? low;
}

class HomeWeatherViewData {
  const HomeWeatherViewData({
    required this.city,
    required this.date,
    required this.temperature,
    required this.condition,
    required this.feelsLike,
    required this.high,
    required this.low,
    required this.wind,
    required this.humidity,
    required this.uv,
    required this.hourly,
    required this.daily,
    this.photoAsset,
    this.photoCredit,
    this.photoSourceUrl,
    this.photoLicense,
    this.photoAlignment = const Alignment(-0.60, -0.38),
  });

  final String city;
  final String date;
  final String temperature;
  final String condition;
  final String feelsLike;
  final String high;
  final String low;
  final String wind;
  final String humidity;
  final String uv;
  final List<HomeForecastPoint> hourly;
  final List<HomeForecastPoint> daily;
  final String? photoAsset;
  final String? photoCredit;
  final String? photoSourceUrl;
  final String? photoLicense;
  final Alignment photoAlignment;

  static const unavailable = '—';
}
