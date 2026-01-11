import 'dart:convert';
import '../models/profile_model.dart';
import '../network/api_client.dart';

class ProfileService {
  static Future<ProfileModel?> getProfile() async {
    final response = await ApiClient.get('/user-profile/profile');

    if (response.statusCode != 200) return null;

    final jsonData = jsonDecode(response.body);

    if (jsonData['success'] == true) {

      final profile = ProfileModel.fromJson(jsonData['data']);

      return profile;

      //return ProfileModel.fromJson(jsonData['data']);
    }

    return null;
  }
}

