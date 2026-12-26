import '../models/conversation.dart';
import 'conversations/appointments.dart';
import 'conversations/doctor.dart';
import 'conversations/family.dart';
import 'conversations/hobbies.dart';
import 'conversations/housing.dart';
import 'conversations/introductions.dart';
import 'conversations/job_interview.dart';
import 'conversations/restaurant.dart';
import 'conversations/shopping.dart';
import 'conversations/travel.dart';
import 'conversations/weather.dart';
import 'conversations/work.dart';

/// مواضيع المحادثة بترتيب عرضها.
abstract final class ConversationCatalog {
  static const List<ConversationTopic> all = [
    introductionsConversation,
    familyConversation,
    workConversation,
    shoppingConversation,
    restaurantConversation,
    doctorConversation,
    travelConversation,
    housingConversation,
    appointmentsConversation,
    weatherConversation,
    hobbiesConversation,
    jobInterviewConversation,
  ];
}
