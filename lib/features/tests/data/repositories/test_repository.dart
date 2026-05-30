import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/question_model.dart';

class TestRepository {
  const TestRepository();

  Future<TestModel> loadTest(String assetPath) async {
    final jsonString = await rootBundle.loadString(assetPath);
    final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;

    return TestModel.fromJson(jsonMap);
  }
}
