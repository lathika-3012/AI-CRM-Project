import '../models/lead_model.dart';

class LeadService {

  static Future<List<LeadModel>>
      getLeads() async {

    await Future.delayed(
      const Duration(seconds: 1),
    );

    return [

      LeadModel(
        name: 'John Doe',
        phone: '9876543210',
        status: 'Interested',
      ),

      LeadModel(
        name: 'Rahul Kumar',
        phone: '9999999999',
        status: 'Hot Lead',
      ),

      LeadModel(
        name: 'Harish',
        phone: '7777777777',
        status: 'New Lead',
      ),

    ];
  }
}