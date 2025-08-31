import 'package:flutter/material.dart';
import 'package:zestics/models/restaurant_profile.dart';

class RestaurantProfileProvider extends ChangeNotifier {
  // RestaurantProfile? _restaurantProfile;

  // RestaurantProfile? get restaurantProfile => _restaurantProfile;

  // Future<void> loadProfileFromApi() async {
  //   final response = await http.get(Uri.parse('https://your.api/profile'));

  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //     _restaurantProfile = RestaurantProfile.fromJson(data);
  //     notifyListeners();
  //   }
  // }

  RestaurantProfile _restaurantProfile = RestaurantProfile.mockData;
  bool _isEditing = false;
  bool _isLoading = false;

  RestaurantProfile get restaurantProfile => _restaurantProfile;
  bool get isEditing => _isEditing;
  bool get isLoading => _isLoading;

  void toggleEditing() {
    _isEditing = !_isEditing;
    notifyListeners();
  }

  void setEditing(bool value) {
    _isEditing = value;
    notifyListeners();
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void updateRestaurantProfile(RestaurantProfile newProfile) {
    _restaurantProfile = newProfile;
    notifyListeners();
  }

  void updateRestaurantName(String name) {
    _restaurantProfile = _restaurantProfile.copyWith(name: name);
    notifyListeners();
  }

  void updateRestaurantTagline(String tagline) {
    _restaurantProfile = _restaurantProfile.copyWith(tagline: tagline);
    notifyListeners();
  }

  void updateRestaurantEmail(String email) {
    _restaurantProfile = _restaurantProfile.copyWith(email: email);
    notifyListeners();
  }


  void updateRestaurantAddress(String address) {
    _restaurantProfile = _restaurantProfile.copyWith(address: address);
    notifyListeners();
  }

  void updateRestaurantHours(String openingHours) {
    _restaurantProfile = _restaurantProfile.copyWith(
      openingHours: openingHours,
    );
    notifyListeners();
  }


  void updateRestaurantOwner(String owner) {
    _restaurantProfile = _restaurantProfile.copyWith(owner: owner);
    notifyListeners();
  }

  void updateRestaurantLogo(String? logoUrl) {
    _restaurantProfile = _restaurantProfile.copyWith(logoUrl: logoUrl);
    notifyListeners();
  }

  // Simulate loading profile data from API
  Future<void> loadRestaurantProfile() async {
    setLoading(true);

    // Simulate API call delay
    await Future.delayed(Duration(seconds: 1));

    // In real app, this would fetch from API
    _restaurantProfile = RestaurantProfile.mockData;

    setLoading(false);
  }

  // Simulate saving profile data to API
  Future<bool> saveRestaurantProfile() async {
    setLoading(true);

    // Simulate API call delay
    await Future.delayed(Duration(seconds: 1));

    // In real app, this would save to API
    // For now, just simulate success
    setLoading(false);
    setEditing(false);

    return true;
  }

  // Reset to original data
  void resetToOriginal() {
    _restaurantProfile = RestaurantProfile.mockData;
    _isEditing = false;
    notifyListeners();
  }
}
