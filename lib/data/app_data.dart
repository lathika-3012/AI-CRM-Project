import '../models/lead.dart';
import '../models/property.dart';
import '../models/customer.dart';
import '../models/task.dart';

class AppData {

  static List<Lead> leads = [

    Lead(
      name: 'John Doe',
      phone: '9876543210',
      status: 'Interested',
    ),

    Lead(
      name: 'Rahul Kumar',
      phone: '9999999999',
      status: 'Hot Lead',
    ),

    Lead(
      name: 'Harish',
      phone: '7777777777',
      status: 'New Lead',
    ),
  ];

  static List<Property> properties = [

    Property(
      name: 'Luxury Villa',
      price: '₹80,00,000',
      location: 'Chennai',
      type: 'Villa',
    ),

    Property(
      name: 'Green Acres Plot',
      price: '₹20,00,000',
      location: 'Coimbatore',
      type: 'Plot',
    ),

    Property(
  name: 'Skyline Apartment',
  price: '₹45,00,000',
  location: 'Bangalore',
  type: 'Apartment',
),

  ];

  static List<Customer> customers = [

    Customer(
      name: 'Harish',
      phone: '9876543210',
      email: 'harish@gmail.com',
    ),

    Customer(
      name: 'Rahul',
      phone: '9999999999',
      email: 'rahul@gmail.com',
    ),
  ];

  static List<Task> tasks = [

    Task(
      title: 'Call Harish',
      description: 'Discuss property options',
      status: 'Pending',
    ),

    Task(
      title: 'Site Visit',
      description: 'Show villa to Rahul',
      status: 'In Progress',
    ),
  ];
}