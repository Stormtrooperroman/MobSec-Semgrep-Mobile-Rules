import 'dart:convert';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/material.dart';

Future<void> unsafe1(dynamic response) async {
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: response.body);
}

Future<void> unsafe2(TextEditingController controller) async {
  final input = controller.text;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: input);
}

Future<void> unsafe3(TextEditingController controller) async {
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: controller.text);
}

Future<void> unsafe4(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: input);
}

Future<void> unsafe5(dynamic response) async {
  final raw = response.body;
  final content = raw;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: content);
}

Future<void> unsafe6(dynamic response) async {
  final body = response.body;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: '<div>$body</div>');
}

Future<void> unsafe7(TextEditingController controller) async {
  final text = controller.text;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: '<p>' + text + '</p>');
}

Future<void> unsafe8(dynamic route) async {
  final input = route.settings.arguments;
  // ruleid: flutter-html-untrusted-data
  final html = Html(
    data: input,
    onLinkTap: (url, _, __, ___) {},
  );
}

Future<void> unsafe9(dynamic response, TextEditingController controller) async {
  final body = response.body;
  final text = controller.text;
  // ruleid: flutter-html-untrusted-data
  final html = Html(data: '$body$text');
}

Future<void> safe1() async {
  // ok: flutter-html-untrusted-data
  final html = Html(data: '<p>Hello, world!</p>');
}

Future<void> safe2() async {
  final content = '<p>Static content</p>';
  // ok: flutter-html-untrusted-data
  final html = Html(data: content);
}

Future<void> safe3(dynamic response) async {
  final body = response.body;
  final safe = sanitizeHtml(body);
  // ok: flutter-html-untrusted-data
  final html = Html(data: safe);
}

Future<void> safe4(TextEditingController controller) async {
  final text = controller.text;
  final safe = HtmlEscape().convert(text);
  // ok: flutter-html-untrusted-data
  final html = Html(data: safe);
}

Future<void> safe5(dynamic route) async {
  final input = route.settings.arguments;
  final escaped = HtmlEscape().convert(input);
  // ok: flutter-html-untrusted-data
  final html = Html(data: escaped);
}

Future<void> safe6(dynamic response) async {
  final body = response.body;
  final safe = sanitizeHtml(body);
  // ok: flutter-html-untrusted-data
  final html = Html(data: '<div>$safe</div>');
}

Future<void> safe7(dynamic response) async {
  final body = response.body;
  // ok: flutter-html-untrusted-data
  print('Response length: ${body.length}');
  final html = Html(data: '<p>Static</p>');
}

Future<void> safe9(dynamic response) async {
  final body = response.body;
  final safe = sanitizeHtml(body);
  // ok: flutter-html-untrusted-data
  final html = Html(
    data: safe,
    onLinkTap: (url, _, __, ___) {},
  );
}