import '../models/conversation.dart';
import 'conversations/a1_daily.dart';
import 'conversations/a2_daily.dart';
import 'conversations/appointments.dart';
import 'conversations/b1_daily.dart';
import 'conversations/b2_daily.dart';
import 'conversations/c1_daily.dart';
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
    // موضوع لكل نهار في المستوى (`docs/daily_content_plan.md`).
    ...a1DailyConversations,
    ...a2DailyConversations,
    ...b1DailyConversations,
    ...b2DailyConversations,
    ...c1DailyConversations,
  ];
}
