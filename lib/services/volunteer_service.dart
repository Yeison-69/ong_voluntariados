import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/volunteer.dart';

class VolunteerService {
  static const String _volunteersKey = 'volunteers';

  static Future<List<Volunteer>> getVolunteers() async {
    final prefs = await SharedPreferences.getInstance();
    final volunteersJson = prefs.getStringList(_volunteersKey) ?? [];
    
    return volunteersJson.map((json) => Volunteer.fromJson(jsonDecode(json))).toList();
  }

  static Future<void> addVolunteer(Volunteer volunteer) async {
    final prefs = await SharedPreferences.getInstance();
    final volunteers = await getVolunteers();
    
    volunteers.add(volunteer);
    
    final volunteersJson = volunteers.map((v) => jsonEncode(v.toJson())).toList();
    await prefs.setStringList(_volunteersKey, volunteersJson);
  }

  static Future<void> removeVolunteer(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final volunteers = await getVolunteers();
    
    volunteers.removeWhere((volunteer) => volunteer.id == id);
    
    final volunteersJson = volunteers.map((v) => jsonEncode(v.toJson())).toList();
    await prefs.setStringList(_volunteersKey, volunteersJson);
  }
}