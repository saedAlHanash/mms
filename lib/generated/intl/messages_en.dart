// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count) => "${count} absences";

  static String m1(count) => "${count} in a row";

  static String m2(role) => "You are acting as ${role}";

  static String m3(role, date) => "You are acting as ${role} until ${date}";

  static String m4(attended, invited) => "Attended ${attended} of ${invited}";

  static String m5(n) => "${n} s";

  static String m6(n) => "Step ${n} of 3";

  static String m7(time) => "Today at ${time}";

  static String m8(version) => "Version ${version}";

  static String m9(day) => "${day} · Today";

  static String m10(day) => "No Meetings on ${day}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'In 1 min', other: 'In ${count} min')}";

  static String m12(date) => "Next Meeting · ${date}";

  static String m13(month) => "Open ${month}";

  static String m14(count) =>
      "${Intl.plural(count, zero: 'No committees yet', one: 'Meetings of your committee', other: 'Meetings across your ${count} committees')}";

  static String m15(seconds) => "New code in ${seconds} s";

  static String m16(count) => "Votes (${count})";

  static String m17(count) => "${count} awaiting your vote";

  static String m18(days, hours) => "Closes in ${days}d ${hours}h";

  static String m19(hours, minutes) => "Closes in ${hours}h ${minutes}m";

  static String m20(minutes) => "Closes in ${minutes}m";

  static String m21(name) => "chaired by ${name}";

  static String m22(date, time) => "${date}, ${time}";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 active', other: '${count} active')}";

  static String m24(name, role) => "${name} will act as ${role}";

  static String m25(name) =>
      "${name} can act for you in these areas between these dates.";

  static String m26(role) =>
      "Someone acts for you as ${role} while you are away.";

  static String m27(count) => "Documents · ${count}";

  static String m28(date) => "Formed ${date}";

  static String m29(from, to) => "${from} → ${to}";

  static String m30(count) => "Goals · ${count}";

  static String m31(count) =>
      "${Intl.plural(count, zero: 'No members', one: '1 member', other: '${count} members')}";

  static String m32(when) => "Next: ${when}";

  static String m33(count) =>
      "${Intl.plural(count, one: 'You are on 1 committee', other: 'You are on ${count} committees')}";

  static String m34(count) =>
      "${Intl.plural(count, zero: 'No open tasks', one: '1 open task', other: '${count} open tasks')}";

  static String m35(time) => "Today, ${time}";

  static String m36(came, count) =>
      "Your attendance this year: ${came} of ${count} meetings";

  static String m37(attended, held) => "${attended} of ${held} attended";

  static String m38(date) => "Formed ${date}";

  static String m39(count) =>
      "${Intl.plural(count, zero: 'No tasks yet', one: '1 task', other: '${count} tasks')}";

  static String m40(pct) => "${pct}% of the time used";

  static String m41(count) =>
      "${Intl.plural(count, zero: 'no leads', one: '1 lead', other: '${count} leads')}";

  static String m42(leads, members) => "${leads}, ${members}";

  static String m43(year) => "Meetings in ${year}";

  static String m44(count) =>
      "${Intl.plural(count, zero: 'no meetings this month', one: '1 meeting this month', other: '${count} meetings this month')}";

  static String m45(date) => "Next on ${date}";

  static String m46(time) => "Next today at ${time}";

  static String m47(query) => "No one matches “${query}”.";

  static String m48(count) =>
      "${Intl.plural(count, zero: 'No committees', one: '1 committee', other: '${count} committees')}";

  static String m49(a, b) => "${a} of ${b} approve";

  static String m50(n) => "${n} awaiting your vote";

  static String m51(outcome) => "Closed · ${outcome}";

  static String m52(n) => "${n} decisions";

  static String m53(time) => "Deadline · ${time}";

  static String m54(d, h) => "${d}d ${h}h";

  static String m55(h, m) => "${h}h ${m}m";

  static String m56(m) => "${m}m";

  static String m57(count) => "${count} decisions";

  static String m58(name) => "Delegated by ${name}";

  static String m59(from, to) => "From ${from} to ${to}";

  static String m60(count) =>
      "${Intl.plural(count, zero: 'No discussions', one: '1 discussion', other: '${count} discussions')}";

  static String m61(count) =>
      "${Intl.plural(count, zero: 'No documents', one: '1 document', other: '${count} documents')}";

  static String m62(date) => "Due ${date}";

  static String m63(name, count) => "${name} × ${count}";

  static String m64(count) => "${count} excused";

  static String m65(name) => "From ${name}";

  static String m66(count) =>
      "${Intl.plural(count, zero: 'No goals', one: '1 goal', other: '${count} goals')}";

  static String m67(count) => "Hide sub-items (${count})";

  static String m68(name) => "Good afternoon, ${name}";

  static String m69(name) => "Good evening, ${name}";

  static String m70(name) => "Good morning, ${name}";

  static String m71(count) =>
      "${Intl.plural(count, zero: 'No one invited yet', one: '1 invited', other: '${count} invited')}";

  static String m72(count) =>
      "${Intl.plural(count, zero: 'no agenda yet', one: '1 agenda item', other: '${count} agenda items')}";

  static String m73(n) =>
      "${Intl.plural(n, one: 'Live · 1 min', other: 'Live · ${n} min')}";

  static String m74(count) => "Needs you · ${count}";

  static String m75(count) =>
      "${Intl.plural(count, zero: 'Notifications', one: 'Notifications, 1 new', other: 'Notifications, ${count} new')}";

  static String m76(n) =>
      "${Intl.plural(n, one: 'Starts in 1 hour', other: 'Starts in ${n} hours')}";

  static String m77(n) =>
      "${Intl.plural(n, one: 'Starts in 1 min', other: 'Starts in ${n} min')}";

  static String m78(date) => "by ${date}";

  static String m79(count) =>
      "${Intl.plural(count, one: '1 vote is open', other: '${count} votes are open')}";

  static String m80(name) => "Welcome, ${name}";

  static String m81(date) => "Due ${date}";

  static String m82(name) => "Good Afternoon, ${name}";

  static String m83(name) => "Good Evening, ${name}";

  static String m84(name) => "Good Morning, ${name}";

  static String m85(year) => "Meetings held in ${year}";

  static String m86(held, total) => "${held} of ${total}";

  static String m87(count) =>
      "${Intl.plural(count, zero: 'Today', one: 'Tomorrow', other: 'In ${count} Days')}";

  static String m88(count) =>
      "${Intl.plural(count, zero: 'No one invited yet', one: '1 invited', other: '${count} invited')}";

  static String m89(count) =>
      "${Intl.plural(count, zero: 'no agenda yet', one: '1 agenda item', other: '${count} agenda items')}";

  static String m90(n) => "${n} min";

  static String m91(count) =>
      "${Intl.plural(count, one: '1 member', other: '${count} members')}";

  static String m92(count) =>
      "${Intl.plural(count, one: '1 vote is open', other: '${count} votes are open')}";

  static String m93(name) => "Welcome, ${name}";

  static String m94(role) => "Your role: ${role}";

  static String m95(count) => "Hospitality for ${count}";

  static String m96(title, status) => "“${title}”: ${status}";

  static String m97(count) => "${count} in the hall";

  static String m98(count) =>
      "${Intl.plural(count, zero: 'No items', one: '1 item', other: '${count} items')}";

  static String m99(count) => "${count} min";

  static String m100(count) => "Waiting (${count})";

  static String m101(time) => "Time per speaker: ${time}";

  static String m102(place) => "You are number ${place} in the queue";

  static String m103(time) => "${time} each";

  static String m104(name) => "${name} speaks now and the timer starts.";

  static String m105(n) => "${n} in the call";

  static String m106(n) => "${n} in the hall";

  static String m107(time) => "left of ${time}";

  static String m108(time) => "Now ${time}";

  static String m109(n) => "${n} min";

  static String m110(time) => "of ${time}";

  static String m111(time) => "Per Speaker: ${time}";

  static String m112(n) => "${n} present";

  static String m113(present, required) =>
      "Quorum met: ${present} of ${required}";

  static String m114(present, required) =>
      "No quorum: ${present} of ${required}";

  static String m115(present, required) =>
      "${present} present of ${required} required";

  static String m116(n) => "${n} online";

  static String m117(n) => "You are number ${n} in the queue";

  static String m118(name) =>
      "Speak now. The chair sees your time, and ${name} speaks next.";

  static String m119(count) =>
      "${Intl.plural(count, zero: 'No meetings', one: '1 meeting', other: '${count} meetings')}";

  static String m120(count) => "${count} more needed to reach the minimum";

  static String m121(count) => "${count} members over the absence limit";

  static String m122(count) =>
      "${Intl.plural(count, zero: 'No members', one: '1 member', other: '${count} members')}";

  static String m123(date) => "Answer by ${date}";

  static String m124(approved, total) => "${approved} of ${total} approved";

  static String m125(count) => "${count} rejected";

  static String m126(time) => "Checked in ${time}";

  static String m127(n) =>
      "${Intl.plural(n, one: '1 comment', other: '${n} comments')}";

  static String m128(n) =>
      "${Intl.plural(n, one: '1 decision', other: '${n} decisions')}";

  static String m129(h, m) => "${h} h ${m} min";

  static String m130(n) =>
      "${Intl.plural(n, one: '1 hour', other: '${n} hours')}";

  static String m131(n) => "${n} invited";

  static String m132(n) =>
      "${Intl.plural(n, one: '1 item', other: '${n} items')}";

  static String m133(n) => "${n} min";

  static String m134(n) =>
      "${Intl.plural(n, zero: 'No requests', one: '1 request', other: '${n} requests')}";

  static String m135(n) => "${Intl.plural(n, one: 'day', other: 'days')}";

  static String m136(n) => "${Intl.plural(n, one: 'hour', other: 'hours')}";

  static String m137(n) => "${Intl.plural(n, one: 'min', other: 'min')}";

  static String m138(option) => "You voted: ${option}";

  static String m139(count) => "My proposals (${count})";

  static String m140(count) => "Not voted yet (${count})";

  static String m141(n) => "${n} new updates";

  static String m142(n) => "${n} this week";

  static String m143(count) => "${count} pending";

  static String m144(present, required) =>
      "Quorum met: ${present} of ${required}";

  static String m145(present, required) =>
      "No quorum: ${present} of ${required}";

  static String m146(present, required) =>
      "${present} present of ${required} required";

  static String m147(count) => "Includes ${count} by proxy";

  static String m148(time) => "Recorded when the meeting started, at ${time}";

  static String m149(value) => "Needs ${value} members";

  static String m150(value, base) => "Needs ${value}% of ${base} members";

  static String m151(hall, remote) => "${hall} in the hall · ${remote} remote";

  static String m152(name) => "Raised by ${name}";

  static String m153(date) => "Answer by ${date}";

  static String m154(name) => "Answered by ${name}";

  static String m155(a, n) => "${a} of ${n} approved";

  static String m156(name) => "From ${name}";

  static String m157(n) => "${n} pending";

  static String m158(name) => "Raised by ${name}";

  static String m159(n) => "${n} rejected";

  static String m160(n) => "${n} reservations";

  static String m161(n) => "Sub-committees (${n})";

  static String m162(n) => "${n} to answer";

  static String m163(name) => "To ${name}";

  static String m164(n) => "${n} in total";

  static String m165(reason) => "Your reason: ${reason}";

  static String m166(date) => "Built ${date}";

  static String m167(count) => "${count} reservations";

  static String m168(name) => "Answered by ${name}";

  static String m169(name) => "${name} will stop acting for you right away.";

  static String m170(n) => "${n} at risk";

  static String m171(n) => "${n} meetings held";

  static String m172(n) => "${n} open tasks";

  static String m173(date) => "Overdue · Due ${date}";

  static String m174(done, total, overdue) =>
      "${done} of ${total} tasks done · ${overdue} overdue";

  static String m175(open, overdue, soon) =>
      "${open} open · ${overdue} overdue · ${soon} due this week";

  static String m176(held, min) => "${held} of ${min}";

  static String m177(count) => "Show sub-items (${count})";

  static String m178(version) => "Version ${version}";

  static String m179(count) => "Sub-committees (${count})";

  static String m180(count) =>
      "${Intl.plural(count, zero: 'No tasks', one: '1 task', other: '${count} tasks')}";

  static String m181(done, total) => "${done} of ${total} tasks done";

  static String m182(name) => "${name}\'s tasks";

  static String m183(name) => "To ${name}";

  static String m184(voted, total) => "${voted} of ${total} voted";

  static String m185(count) => "${count} awaiting your vote";

  static String m186(time) => "Opened at ${time}";

  static String m187(n) => "${n} voted";

  static String m188(count) => "${count} done this year";

  static String m189(count) => "${count} due this week";

  static String m190(count) => "${count} open";

  static String m191(count) => "${count} overdue";

  static String m192(choice) =>
      "You voted ${choice}. You can change it until it closes.";

  static String m193(choice) => "Your vote: ${choice}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("About"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("About Us"),
    "absenceAccepted": MessageLookupByLibrary.simpleMessage(
      "The absence was accepted",
    ),
    "absenceAcceptedState": MessageLookupByLibrary.simpleMessage("Excused"),
    "absenceExcusedHint": MessageLookupByLibrary.simpleMessage(
      "You\'re excused from this meeting.",
    ),
    "absencePending": MessageLookupByLibrary.simpleMessage("Pending"),
    "absenceRejected": MessageLookupByLibrary.simpleMessage(
      "The absence was rejected",
    ),
    "absenceRejectedHint": MessageLookupByLibrary.simpleMessage(
      "The chair didn\'t accept your request.",
    ),
    "absenceRejectedState": MessageLookupByLibrary.simpleMessage("Rejected"),
    "absenceRequestSent": MessageLookupByLibrary.simpleMessage(
      "Your request was sent to the chair",
    ),
    "absenceRequests": MessageLookupByLibrary.simpleMessage("Absence requests"),
    "absenceRequestsHint": MessageLookupByLibrary.simpleMessage(
      "Members who asked to be excused from this meeting.",
    ),
    "absenceWaitingChair": MessageLookupByLibrary.simpleMessage(
      "Waiting for the chair\'s answer.",
    ),
    "absencesCount": m0,
    "absencesInRow": m1,
    "acceptAbsence": MessageLookupByLibrary.simpleMessage("Accept"),
    "acceptAbsenceTitle": MessageLookupByLibrary.simpleMessage(
      "Accept this absence request?",
    ),
    "acceptNeedsAgendaItem": MessageLookupByLibrary.simpleMessage(
      "Add the item to the agenda on the web first, then accept the proposal here.",
    ),
    "acceptProposal": MessageLookupByLibrary.simpleMessage("Accept"),
    "acceptProposalHint": MessageLookupByLibrary.simpleMessage(
      "Choose the item you added for this proposal.",
    ),
    "acceptProposalTitle": MessageLookupByLibrary.simpleMessage(
      "Which agenda item is it?",
    ),
    "accountCreated": MessageLookupByLibrary.simpleMessage("Account Created!"),
    "actingAs": m2,
    "actingAsUntil": m3,
    "addComment": MessageLookupByLibrary.simpleMessage("Add comment"),
    "addCorectData": MessageLookupByLibrary.simpleMessage(
      "يجب عليك إدخال بياناتك الصحيحة لتجنب المشاكل والأخطاء",
    ),
    "addDelegation": MessageLookupByLibrary.simpleMessage("Add delegation"),
    "addDelegationHint": MessageLookupByLibrary.simpleMessage(
      "You keep your role meanwhile. The member acts for you only in the areas you choose.",
    ),
    "addGuest": MessageLookupByLibrary.simpleMessage("Add guest"),
    "addGuestHint": MessageLookupByLibrary.simpleMessage(
      "All fields are required. The guest appears under \"Suggested guests\" after sending.",
    ),
    "addReview": MessageLookupByLibrary.simpleMessage("Add Review"),
    "add_to_cart": MessageLookupByLibrary.simpleMessage("Add To Cart"),
    "additional_service": MessageLookupByLibrary.simpleMessage(
      "Additional service",
    ),
    "agendaItem": MessageLookupByLibrary.simpleMessage("Agenda item"),
    "agendaProposals": MessageLookupByLibrary.simpleMessage("Agenda proposals"),
    "agendaProposalsClosed": MessageLookupByLibrary.simpleMessage(
      "Proposals are closed for this meeting.",
    ),
    "agendaProposalsHint": MessageLookupByLibrary.simpleMessage(
      "Suggest an item before the agenda is published.",
    ),
    "agendaRequestAccepted": MessageLookupByLibrary.simpleMessage("Accepted"),
    "agendaRequestClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "agendaRequestPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "agendaRequestRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "agendaStatusActive": MessageLookupByLibrary.simpleMessage("In progress"),
    "agendaStatusConcluded": MessageLookupByLibrary.simpleMessage("Concluded"),
    "agendaStatusDelayed": MessageLookupByLibrary.simpleMessage("Delayed"),
    "agendaStatusPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "agendas": MessageLookupByLibrary.simpleMessage("Agendas"),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allMembers": MessageLookupByLibrary.simpleMessage("All members"),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Already Have An Account?",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "apply": MessageLookupByLibrary.simpleMessage("Apply"),
    "apply_filters": MessageLookupByLibrary.simpleMessage("Apply filters"),
    "approvalNeedsHalf": MessageLookupByLibrary.simpleMessage(
      "Approved when approvals pass half of all voters\' weight. Abstaining and not voting count against.",
    ),
    "approvalWeight": MessageLookupByLibrary.simpleMessage("Approval"),
    "approve": MessageLookupByLibrary.simpleMessage("Approve"),
    "approveRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "Approve this recommendation?",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("Approved"),
    "approvedState": MessageLookupByLibrary.simpleMessage("Approved"),
    "ar": MessageLookupByLibrary.simpleMessage("Arabic"),
    "archived": MessageLookupByLibrary.simpleMessage("Published"),
    "at": MessageLookupByLibrary.simpleMessage("At"),
    "attachFileOptional": MessageLookupByLibrary.simpleMessage(
      "Attach a file (optional)",
    ),
    "attachment": MessageLookupByLibrary.simpleMessage("Attachment"),
    "attachmentLimit": MessageLookupByLibrary.simpleMessage("Up to 10 MB"),
    "attachmentTooLarge": MessageLookupByLibrary.simpleMessage(
      "The file is larger than 10 MB.",
    ),
    "attendanceCompliance": MessageLookupByLibrary.simpleMessage("Attendance"),
    "attendanceNotRecorded": MessageLookupByLibrary.simpleMessage(
      "Attendance not recorded",
    ),
    "attendanceRate": MessageLookupByLibrary.simpleMessage("Attendance"),
    "attendanceRecorded": MessageLookupByLibrary.simpleMessage(
      "Attendance recorded",
    ),
    "attendanceSubtitleLead": MessageLookupByLibrary.simpleMessage(
      "Meetings this year and members at risk",
    ),
    "attendanceSubtitleMember": MessageLookupByLibrary.simpleMessage(
      "Your attendance this year",
    ),
    "attendanceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Attendance isn\'t available",
    ),
    "attendedOf": m4,
    "attendees": MessageLookupByLibrary.simpleMessage("Attendees"),
    "attendeesAndGuests": MessageLookupByLibrary.simpleMessage(
      "Attendees & guests",
    ),
    "auFeatLang": MessageLookupByLibrary.simpleMessage("Arabic and English"),
    "auFeatLive": MessageLookupByLibrary.simpleMessage("Live Meetings"),
    "auFeatSecure": MessageLookupByLibrary.simpleMessage("Secure by Design"),
    "auHeadSub": MessageLookupByLibrary.simpleMessage(
      "Check in, follow the agenda live, vote, and sign the minutes, from your tablet or phone.",
    ),
    "auHeadline": MessageLookupByLibrary.simpleMessage(
      "Every Committee, Meeting and Vote in One Place",
    ),
    "auKicker": MessageLookupByLibrary.simpleMessage("Live, Secure Meetings"),
    "auLive": MessageLookupByLibrary.simpleMessage("Live Meeting"),
    "auReports": MessageLookupByLibrary.simpleMessage("Reports"),
    "auSecureSignIn": MessageLookupByLibrary.simpleMessage("Secure Sign-In"),
    "authAlmost": MessageLookupByLibrary.simpleMessage("Almost There"),
    "authBackToSignIn": MessageLookupByLibrary.simpleMessage("Back to Sign In"),
    "authChange": MessageLookupByLibrary.simpleMessage("Change"),
    "authChangeLanguage": MessageLookupByLibrary.simpleMessage(
      "Change Language",
    ),
    "authChangePassword": MessageLookupByLibrary.simpleMessage(
      "Change Password",
    ),
    "authCodeLabel": MessageLookupByLibrary.simpleMessage("Six-Digit Code"),
    "authCodeResent": MessageLookupByLibrary.simpleMessage("Code sent again"),
    "authConfirmBar": MessageLookupByLibrary.simpleMessage(
      "Confirm Your Account",
    ),
    "authConfirmPass": MessageLookupByLibrary.simpleMessage(
      "Confirm New Password",
    ),
    "authDoneBody": MessageLookupByLibrary.simpleMessage(
      "You’re all set. Your account is safe and ready.",
    ),
    "authDoneConfirmed": MessageLookupByLibrary.simpleMessage(
      "Account confirmed",
    ),
    "authDoneSaved": MessageLookupByLibrary.simpleMessage("New password saved"),
    "authDoneTitle": MessageLookupByLibrary.simpleMessage("Password Changed"),
    "authEnterCode": MessageLookupByLibrary.simpleMessage("Enter the Code"),
    "authEnterCodeBody": MessageLookupByLibrary.simpleMessage(
      "We sent a 6-digit code by SMS to this number.",
    ),
    "authErrBody": MessageLookupByLibrary.simpleMessage(
      "The username or password is wrong.",
    ),
    "authErrTitle": MessageLookupByLibrary.simpleMessage(
      "Couldn’t sign you in",
    ),
    "authFair": MessageLookupByLibrary.simpleMessage("Fair"),
    "authForgotBar": MessageLookupByLibrary.simpleMessage("Forgot Password"),
    "authHidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "authHow1": MessageLookupByLibrary.simpleMessage("Enter your phone number"),
    "authHow1Sub": MessageLookupByLibrary.simpleMessage(
      "The one registered to your account",
    ),
    "authHow2": MessageLookupByLibrary.simpleMessage(
      "Type the code we text you",
    ),
    "authHow2Sub": MessageLookupByLibrary.simpleMessage(
      "Six digits, sent by text message",
    ),
    "authHow3": MessageLookupByLibrary.simpleMessage("Choose a new password"),
    "authHow3Sub": MessageLookupByLibrary.simpleMessage("Then sign in with it"),
    "authHowTitle": MessageLookupByLibrary.simpleMessage("How It Works"),
    "authMatch": MessageLookupByLibrary.simpleMessage("Passwords match"),
    "authNewPass": MessageLookupByLibrary.simpleMessage("New Password"),
    "authNewPassBody": MessageLookupByLibrary.simpleMessage(
      "It has to meet every rule below.",
    ),
    "authNewPassTitle": MessageLookupByLibrary.simpleMessage(
      "Create a New Password",
    ),
    "authNoCode": MessageLookupByLibrary.simpleMessage("No Code Yet?"),
    "authNotYou": MessageLookupByLibrary.simpleMessage(
      "Didn’t do this? Contact your committee secretary.",
    ),
    "authNothingToPaste": MessageLookupByLibrary.simpleMessage(
      "No code to paste",
    ),
    "authOtherLanguage": MessageLookupByLibrary.simpleMessage("العربية"),
    "authPassHint": MessageLookupByLibrary.simpleMessage(
      "Passwords are case sensitive.",
    ),
    "authPaste": MessageLookupByLibrary.simpleMessage("Paste"),
    "authPhoneHint": MessageLookupByLibrary.simpleMessage(
      "The number registered to your account.",
    ),
    "authRecoverBody": MessageLookupByLibrary.simpleMessage(
      "Enter your registered phone number and we’ll text you a 6-digit code.",
    ),
    "authRecoverTitle": MessageLookupByLibrary.simpleMessage(
      "Recover Your Password",
    ),
    "authResendIn": MessageLookupByLibrary.simpleMessage("Resend in"),
    "authResetBar": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "authRule8": MessageLookupByLibrary.simpleMessage("8+ Characters"),
    "authRuleDigit": MessageLookupByLibrary.simpleMessage("A Number 0–9"),
    "authRuleLower": MessageLookupByLibrary.simpleMessage("Lowercase a–z"),
    "authRuleSymbol": MessageLookupByLibrary.simpleMessage("A Symbol ! @ #"),
    "authRuleUpper": MessageLookupByLibrary.simpleMessage("Uppercase A–Z"),
    "authSecondsShort": m5,
    "authSecure": MessageLookupByLibrary.simpleMessage("Secure"),
    "authSecureLine": MessageLookupByLibrary.simpleMessage(
      "Secure sign-in by CoreTech-MENA",
    ),
    "authSendCode": MessageLookupByLibrary.simpleMessage("Send Code"),
    "authShowPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "authSignIn": MessageLookupByLibrary.simpleMessage("Sign In"),
    "authSignInNow": MessageLookupByLibrary.simpleMessage("Sign In Now"),
    "authSignInSub": MessageLookupByLibrary.simpleMessage(
      "Enter your account details to continue.",
    ),
    "authStepCode": MessageLookupByLibrary.simpleMessage("Code"),
    "authStepOf": m6,
    "authStepPassword": MessageLookupByLibrary.simpleMessage("Password"),
    "authStepPhone": MessageLookupByLibrary.simpleMessage("Phone"),
    "authStrength": MessageLookupByLibrary.simpleMessage("Password Strength"),
    "authStrong": MessageLookupByLibrary.simpleMessage("Strong"),
    "authTagline": MessageLookupByLibrary.simpleMessage(
      "Committees, Meetings and Decisions in One Place",
    ),
    "authTakingYou": MessageLookupByLibrary.simpleMessage(
      "Taking you to Sign In",
    ),
    "authTip1": MessageLookupByLibrary.simpleMessage(
      "Check that the number above is yours.",
    ),
    "authTip2": MessageLookupByLibrary.simpleMessage(
      "The message can take up to a minute.",
    ),
    "authTip3": MessageLookupByLibrary.simpleMessage(
      "Still nothing? Ask your secretary to update your number.",
    ),
    "authTodayAt": m7,
    "authVerifiedBody": MessageLookupByLibrary.simpleMessage(
      "Your account is ready. Sign in to continue.",
    ),
    "authVerifiedTitle": MessageLookupByLibrary.simpleMessage(
      "Account Confirmed",
    ),
    "authVerify": MessageLookupByLibrary.simpleMessage("Verify"),
    "authVersion": m8,
    "authWeak": MessageLookupByLibrary.simpleMessage("Weak"),
    "authWelcome": MessageLookupByLibrary.simpleMessage("Welcome Back"),
    "authWelcomeSub": MessageLookupByLibrary.simpleMessage(
      "Your committees, meetings and votes, ready when you are.",
    ),
    "authYourAccount": MessageLookupByLibrary.simpleMessage("Your account"),
    "awaitingYourVote": MessageLookupByLibrary.simpleMessage(
      "Awaiting your vote",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "backToLogin": MessageLookupByLibrary.simpleMessage("Back to login"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Basic information"),
    "birthday": MessageLookupByLibrary.simpleMessage("birthday"),
    "build": MessageLookupByLibrary.simpleMessage("Build"),
    "buildNumber": MessageLookupByLibrary.simpleMessage("Build Number"),
    "calChooseMonth": MessageLookupByLibrary.simpleMessage("Choose a Month"),
    "calChooseMonthSub": MessageLookupByLibrary.simpleMessage(
      "Pick a month, or change the year",
    ),
    "calCommitteeTitle": MessageLookupByLibrary.simpleMessage(
      "Committee Meetings",
    ),
    "calDayToday": m9,
    "calEmptyDay": m10,
    "calEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Days with a dot have meetings. Pick one to see them.",
    ),
    "calFilterBy": MessageLookupByLibrary.simpleMessage("Show meetings of"),
    "calGoTo": MessageLookupByLibrary.simpleMessage("Go to Date"),
    "calInMinutes": m11,
    "calLegendMeeting": MessageLookupByLibrary.simpleMessage("Meeting"),
    "calLegendWeekend": MessageLookupByLibrary.simpleMessage("Weekend"),
    "calLiveNow": MessageLookupByLibrary.simpleMessage("Live Now"),
    "calMinutesPublished": MessageLookupByLibrary.simpleMessage(
      "Minutes Published",
    ),
    "calNextMeeting": MessageLookupByLibrary.simpleMessage("Next Meeting"),
    "calNextMonth": MessageLookupByLibrary.simpleMessage("Next month"),
    "calNextOn": m12,
    "calNoUpcoming": MessageLookupByLibrary.simpleMessage(
      "No meetings are coming up.",
    ),
    "calOpenMonth": m13,
    "calPrevMonth": MessageLookupByLibrary.simpleMessage("Previous month"),
    "calShowDay": MessageLookupByLibrary.simpleMessage("Show Day"),
    "calSub": m14,
    "calTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "cameraOff": MessageLookupByLibrary.simpleMessage("Turn camera off"),
    "cameraOn": MessageLookupByLibrary.simpleMessage("Turn camera on"),
    "cameraPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Allow camera access in the settings to scan, or type the code below.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "The camera isn\'t available. Type the code below.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelRequest": MessageLookupByLibrary.simpleMessage("Cancel request"),
    "cancelServiceTitle": MessageLookupByLibrary.simpleMessage(
      "Cancel this request?",
    ),
    "canceled": MessageLookupByLibrary.simpleMessage("Canceled"),
    "cantAttend": MessageLookupByLibrary.simpleMessage("Can\'t attend?"),
    "cantAttendHint": MessageLookupByLibrary.simpleMessage(
      "Ask the chair to excuse you from this meeting.",
    ),
    "card_name": MessageLookupByLibrary.simpleMessage("Card Name"),
    "card_number": MessageLookupByLibrary.simpleMessage("Card Number"),
    "cart": MessageLookupByLibrary.simpleMessage("Cart"),
    "cashPayment": MessageLookupByLibrary.simpleMessage("Cash Payment"),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "chair": MessageLookupByLibrary.simpleMessage("Chair"),
    "changeAddress": MessageLookupByLibrary.simpleMessage("Change Address"),
    "changeEmail": MessageLookupByLibrary.simpleMessage("Change Email"),
    "changeFile": MessageLookupByLibrary.simpleMessage("Change File"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Change Language"),
    "changeName": MessageLookupByLibrary.simpleMessage("Change Name"),
    "changePass": MessageLookupByLibrary.simpleMessage("Change Password"),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "changePhone": MessageLookupByLibrary.simpleMessage("Change Phone Number"),
    "changePhoto": MessageLookupByLibrary.simpleMessage("Change profile photo"),
    "changeVote": MessageLookupByLibrary.simpleMessage("Change vote"),
    "checkIn": MessageLookupByLibrary.simpleMessage("Check in"),
    "checkInAlready": MessageLookupByLibrary.simpleMessage(
      "You were already checked in",
    ),
    "checkInAt": MessageLookupByLibrary.simpleMessage("at"),
    "checkInCardHint": MessageLookupByLibrary.simpleMessage(
      "Record your arrival with the QR code at the hall door.",
    ),
    "checkInCardTitle": MessageLookupByLibrary.simpleMessage("Hall check-in"),
    "checkInCodeHint": MessageLookupByLibrary.simpleMessage(
      "Attendees scan this code with the app to check in.",
    ),
    "checkInCodeNext": m15,
    "checkInCodeShow": MessageLookupByLibrary.simpleMessage("Show the hall QR"),
    "checkInCodeShowHint": MessageLookupByLibrary.simpleMessage(
      "Display it on a tablet at the door for check-in.",
    ),
    "checkInCodeTitle": MessageLookupByLibrary.simpleMessage("Hall QR"),
    "checkInCodeUnavailable": MessageLookupByLibrary.simpleMessage(
      "The code isn\'t available",
    ),
    "checkInDone": MessageLookupByLibrary.simpleMessage("You\'re checked in"),
    "checkInInHall": MessageLookupByLibrary.simpleMessage("in the hall"),
    "checkInOnline": MessageLookupByLibrary.simpleMessage("online"),
    "checkInOtherMeeting": MessageLookupByLibrary.simpleMessage(
      "This code is for another meeting.",
    ),
    "checkInScanButton": MessageLookupByLibrary.simpleMessage("Scan the code"),
    "checkInScanHint": MessageLookupByLibrary.simpleMessage(
      "Point the camera at the QR code at the hall door.",
    ),
    "checkInTypeCode": MessageLookupByLibrary.simpleMessage(
      "Type the six-digit code shown under the QR",
    ),
    "checkedInAt": MessageLookupByLibrary.simpleMessage("Checked in at"),
    "choosing": MessageLookupByLibrary.simpleMessage("Choosing"),
    "circulation": MessageLookupByLibrary.simpleMessage(
      "Decision by circulation",
    ),
    "circulationAbstain": MessageLookupByLibrary.simpleMessage("Abstain"),
    "circulationApprove": MessageLookupByLibrary.simpleMessage("Approve"),
    "circulationApproved": MessageLookupByLibrary.simpleMessage("Approved"),
    "circulationClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "circulationDraft": MessageLookupByLibrary.simpleMessage("Draft"),
    "circulationNotFound": MessageLookupByLibrary.simpleMessage(
      "This decision couldn\'t be loaded",
    ),
    "circulationOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "circulationReasonHint": MessageLookupByLibrary.simpleMessage(
      "Add a short reason for your vote",
    ),
    "circulationReject": MessageLookupByLibrary.simpleMessage("Reject"),
    "circulationRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "circulationResult": MessageLookupByLibrary.simpleMessage("Result"),
    "circulationVoteSaved": MessageLookupByLibrary.simpleMessage(
      "Your vote was saved",
    ),
    "circulationVotes": m16,
    "circulationVotingClosed": MessageLookupByLibrary.simpleMessage(
      "The deadline has passed; voting is closed.",
    ),
    "circulationWithdrawn": MessageLookupByLibrary.simpleMessage("Withdrawn"),
    "circulations": MessageLookupByLibrary.simpleMessage(
      "Decisions by circulation",
    ),
    "circulationsApprovedLabel": MessageLookupByLibrary.simpleMessage(
      "Circulations approved",
    ),
    "circulationsAwaiting": m17,
    "circulationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Vote on decisions without a meeting",
    ),
    "city": MessageLookupByLibrary.simpleMessage("City"),
    "clearAll": MessageLookupByLibrary.simpleMessage("Clear all"),
    "clickToUpdate": MessageLookupByLibrary.simpleMessage("Click To Update"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "closedAt": MessageLookupByLibrary.simpleMessage("Closed"),
    "closesInDaysHours": m18,
    "closesInHoursMinutes": m19,
    "closesInMinutes": m20,
    "cmAbout": MessageLookupByLibrary.simpleMessage("About the committee"),
    "cmAllMembers": MessageLookupByLibrary.simpleMessage("See all members"),
    "cmAnnual": MessageLookupByLibrary.simpleMessage("Annual report"),
    "cmAnnualSub": MessageLookupByLibrary.simpleMessage(
      "Meetings, decisions and tasks",
    ),
    "cmChairedBy": m21,
    "cmCirculation": MessageLookupByLibrary.simpleMessage(
      "Decisions by circulation",
    ),
    "cmCommittee": MessageLookupByLibrary.simpleMessage("Committee"),
    "cmCompliance": MessageLookupByLibrary.simpleMessage(
      "Attendance and compliance",
    ),
    "cmComplianceSub": MessageLookupByLibrary.simpleMessage(
      "Who attends and who misses meetings",
    ),
    "cmDateTime": m22,
    "cmDelegations": MessageLookupByLibrary.simpleMessage("Delegations"),
    "cmDelegationsActive": m23,
    "cmDelegationsSub": MessageLookupByLibrary.simpleMessage(
      "Let someone act for you",
    ),
    "cmDlgAdd": MessageLookupByLibrary.simpleMessage("Add delegation"),
    "cmDlgAreas": MessageLookupByLibrary.simpleMessage("What they can do"),
    "cmDlgBack": MessageLookupByLibrary.simpleMessage("Back to committee"),
    "cmDlgDone": m24,
    "cmDlgFrom": MessageLookupByLibrary.simpleMessage("From"),
    "cmDlgHead": MessageLookupByLibrary.simpleMessage("Add a delegation"),
    "cmDlgInfo": m25,
    "cmDlgInfoNone": MessageLookupByLibrary.simpleMessage(
      "The person you choose acts for you only between these dates.",
    ),
    "cmDlgNone": MessageLookupByLibrary.simpleMessage("No delegations yet"),
    "cmDlgNoneSub": MessageLookupByLibrary.simpleMessage(
      "Hand your role to another member for a period, for example before travelling.",
    ),
    "cmDlgRevoke": MessageLookupByLibrary.simpleMessage("Revoke"),
    "cmDlgSub": m26,
    "cmDlgTo": MessageLookupByLibrary.simpleMessage("To"),
    "cmDlgWho": MessageLookupByLibrary.simpleMessage("Who acts for you"),
    "cmDlgWhoHint": MessageLookupByLibrary.simpleMessage("Choose a member"),
    "cmDlgWhy": MessageLookupByLibrary.simpleMessage("Reason"),
    "cmDlgWhyHint": MessageLookupByLibrary.simpleMessage(
      "Travelling for a conference",
    ),
    "cmDocsN": m27,
    "cmFormed": m28,
    "cmGoalDates": m29,
    "cmGoalsDocs": MessageLookupByLibrary.simpleMessage("Goals and documents"),
    "cmGoalsN": m30,
    "cmLeadTools": MessageLookupByLibrary.simpleMessage("Lead tools"),
    "cmMeetings": MessageLookupByLibrary.simpleMessage("Meetings"),
    "cmMembers": m31,
    "cmMembersRow": MessageLookupByLibrary.simpleMessage("Members"),
    "cmMore": MessageLookupByLibrary.simpleMessage("More options"),
    "cmMyAttendanceSub": MessageLookupByLibrary.simpleMessage(
      "Your record against the attendance rules",
    ),
    "cmMyAttendanceTitle": MessageLookupByLibrary.simpleMessage(
      "My attendance",
    ),
    "cmMyReports": MessageLookupByLibrary.simpleMessage("My reports"),
    "cmNext": m32,
    "cmNextMeeting": MessageLookupByLibrary.simpleMessage("Next meeting"),
    "cmNoContact": MessageLookupByLibrary.simpleMessage(
      "No phone number or email is recorded for this member.",
    ),
    "cmNoNext": MessageLookupByLibrary.simpleMessage("No meeting planned"),
    "cmNoneSub": MessageLookupByLibrary.simpleMessage(
      "The secretary will send a date",
    ),
    "cmNoneTitle": MessageLookupByLibrary.simpleMessage("Not planned yet"),
    "cmOnN": m33,
    "cmOpenTasks": m34,
    "cmRecords": MessageLookupByLibrary.simpleMessage("Decisions and minutes"),
    "cmRecs": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "cmReports": MessageLookupByLibrary.simpleMessage("Reports"),
    "cmSearchHint": MessageLookupByLibrary.simpleMessage("Name or job"),
    "cmSearchMembers": MessageLookupByLibrary.simpleMessage("Search members"),
    "cmStatDecisions": MessageLookupByLibrary.simpleMessage("decisions"),
    "cmStatMeetings": MessageLookupByLibrary.simpleMessage("meetings"),
    "cmStatTasks": MessageLookupByLibrary.simpleMessage("open tasks"),
    "cmThisYear": MessageLookupByLibrary.simpleMessage("This year"),
    "cmTitle": MessageLookupByLibrary.simpleMessage("Committees"),
    "cmToday": m35,
    "cmTodayWord": MessageLookupByLibrary.simpleMessage("Today"),
    "cmWorkload": MessageLookupByLibrary.simpleMessage("Workload"),
    "cmWorkloadSub": MessageLookupByLibrary.simpleMessage(
      "Open tasks for each member",
    ),
    "cmYearAttendance": m36,
    "cmYearNone": MessageLookupByLibrary.simpleMessage(
      "No meetings held this year yet",
    ),
    "cmYou": MessageLookupByLibrary.simpleMessage("you"),
    "cmYouChair": MessageLookupByLibrary.simpleMessage(
      "You chair this committee",
    ),
    "cmYouGuest": MessageLookupByLibrary.simpleMessage("You are a guest"),
    "cmYouMember": MessageLookupByLibrary.simpleMessage("You are a member"),
    "cmYouSecretary": MessageLookupByLibrary.simpleMessage(
      "You are the secretary",
    ),
    "cmtAll": MessageLookupByLibrary.simpleMessage("All"),
    "cmtAttendance": MessageLookupByLibrary.simpleMessage("Attendance"),
    "cmtAttendedOf": m37,
    "cmtCall": MessageLookupByLibrary.simpleMessage("Call"),
    "cmtCirculations": MessageLookupByLibrary.simpleMessage("Circulations"),
    "cmtClearSearch": MessageLookupByLibrary.simpleMessage("Clear search"),
    "cmtCommitteeAvg": MessageLookupByLibrary.simpleMessage(
      "Committee average",
    ),
    "cmtDescription": MessageLookupByLibrary.simpleMessage("Description"),
    "cmtDocNotPublished": MessageLookupByLibrary.simpleMessage(
      "Not published yet",
    ),
    "cmtDocs": MessageLookupByLibrary.simpleMessage("Documents"),
    "cmtFormed": m38,
    "cmtGoalNoDate": MessageLookupByLibrary.simpleMessage("No date set"),
    "cmtGoalOverdue": MessageLookupByLibrary.simpleMessage("Past its date"),
    "cmtGoalRing": MessageLookupByLibrary.simpleMessage("Time used"),
    "cmtGoalTasks": m39,
    "cmtGoalTimeUsed": m40,
    "cmtGoals": MessageLookupByLibrary.simpleMessage("Goals"),
    "cmtLeadTools": MessageLookupByLibrary.simpleMessage("Lead Tools"),
    "cmtLeadership": MessageLookupByLibrary.simpleMessage("Leadership"),
    "cmtLeads": m41,
    "cmtLeadsAndMembers": m42,
    "cmtMail": MessageLookupByLibrary.simpleMessage("Email"),
    "cmtMeetingsIn": m43,
    "cmtMeetingsMonth": m44,
    "cmtNextOn": m45,
    "cmtNextToday": m46,
    "cmtNoMatch": m47,
    "cmtNoMembers": MessageLookupByLibrary.simpleMessage("No members yet"),
    "cmtNoNext": MessageLookupByLibrary.simpleMessage("Nothing scheduled"),
    "cmtNoneHeld": MessageLookupByLibrary.simpleMessage("None held yet"),
    "cmtNoneInFilter": MessageLookupByLibrary.simpleMessage(
      "No committees with this role.",
    ),
    "cmtNoneOpen": MessageLookupByLibrary.simpleMessage("None open"),
    "cmtOpenVotes": MessageLookupByLibrary.simpleMessage("Open for votes"),
    "cmtOverview": MessageLookupByLibrary.simpleMessage("Overview"),
    "cmtPullHint": MessageLookupByLibrary.simpleMessage(
      "Pull down to refresh the list.",
    ),
    "cmtSearchMembers": MessageLookupByLibrary.simpleMessage(
      "Search by name or job",
    ),
    "cmtSections": MessageLookupByLibrary.simpleMessage("Committee sections"),
    "cmtStatement": MessageLookupByLibrary.simpleMessage("Committee Statement"),
    "cmtTitle": MessageLookupByLibrary.simpleMessage("Committee"),
    "cmtToolCompliance": MessageLookupByLibrary.simpleMessage(
      "Attendance and Compliance",
    ),
    "cmtToolComplianceSub": MessageLookupByLibrary.simpleMessage(
      "Each member against the rules",
    ),
    "cmtToolMyAttendance": MessageLookupByLibrary.simpleMessage(
      "My Attendance",
    ),
    "cmtToolMyAttendanceSub": MessageLookupByLibrary.simpleMessage(
      "Your record against the rules",
    ),
    "cmtToolRecs": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "cmtToolRecsLeadSub": MessageLookupByLibrary.simpleMessage(
      "From sub-committees · you answer",
    ),
    "cmtToolRecsSub": MessageLookupByLibrary.simpleMessage(
      "From sub-committees · to read",
    ),
    "cmtToolReport": MessageLookupByLibrary.simpleMessage("Annual Report"),
    "cmtToolReportSub": MessageLookupByLibrary.simpleMessage(
      "Meetings, decisions and tasks",
    ),
    "cmtToolWorkload": MessageLookupByLibrary.simpleMessage("Workload"),
    "cmtToolWorkloadSub": MessageLookupByLibrary.simpleMessage(
      "Tasks per member",
    ),
    "cmtTools": MessageLookupByLibrary.simpleMessage("Tools"),
    "cmtWaitingVote": MessageLookupByLibrary.simpleMessage(
      "Waiting for your vote",
    ),
    "codeSentToEmail": MessageLookupByLibrary.simpleMessage(
      "Confirmation code sent to email: ",
    ),
    "code_invalid": MessageLookupByLibrary.simpleMessage(
      "This Code Is Invalid CODE",
    ),
    "collapse": MessageLookupByLibrary.simpleMessage("Collapse"),
    "color": MessageLookupByLibrary.simpleMessage("Color"),
    "colors": MessageLookupByLibrary.simpleMessage("Colors"),
    "commentHint": MessageLookupByLibrary.simpleMessage(
      "One comment per item, and it can\'t be edited after sending.",
    ),
    "committeeCalendar": MessageLookupByLibrary.simpleMessage(
      "Committee calendar",
    ),
    "committeeDescription": MessageLookupByLibrary.simpleMessage(
      "Committee description",
    ),
    "committeeMeetings": MessageLookupByLibrary.simpleMessage(
      "Committee meetings",
    ),
    "committeeReport": MessageLookupByLibrary.simpleMessage("Annual report"),
    "committeeReportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Meetings, decisions and tasks",
    ),
    "committeeStatement": MessageLookupByLibrary.simpleMessage(
      "Committee statement",
    ),
    "committeesCount": m48,
    "company": MessageLookupByLibrary.simpleMessage("Company"),
    "completed": MessageLookupByLibrary.simpleMessage("Completed"),
    "complianceOk": MessageLookupByLibrary.simpleMessage("OK"),
    "complianceReached": MessageLookupByLibrary.simpleMessage("Over the limit"),
    "complianceWarning": MessageLookupByLibrary.simpleMessage("Near the limit"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmAddress": MessageLookupByLibrary.simpleMessage("Confirm Address"),
    "confirmCode": MessageLookupByLibrary.simpleMessage(
      "Enter Confirmation Code",
    ),
    "confirmMethod": MessageLookupByLibrary.simpleMessage(
      "Please Choose How You Would Like To Send The Verification Code",
    ),
    "confirmNewPassword": MessageLookupByLibrary.simpleMessage(
      "confirm New Password",
    ),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("confirm password"),
    "confirmPayment": MessageLookupByLibrary.simpleMessage("Done Payment"),
    "confirmYourPhone": MessageLookupByLibrary.simpleMessage(
      "Confirm Your Phone",
    ),
    "confirm_address": MessageLookupByLibrary.simpleMessage("Confirm Address"),
    "confirmation": MessageLookupByLibrary.simpleMessage("Confirmation"),
    "connect": MessageLookupByLibrary.simpleMessage("Connect"),
    "connected": MessageLookupByLibrary.simpleMessage("Connected"),
    "connectionSuspendedTitle": MessageLookupByLibrary.simpleMessage(
      "Your connection is paused",
    ),
    "contact": MessageLookupByLibrary.simpleMessage("Contact Us"),
    "continueSignUp": MessageLookupByLibrary.simpleMessage("Continue Sign Up"),
    "continueTo": MessageLookupByLibrary.simpleMessage("Continue"),
    "country": MessageLookupByLibrary.simpleMessage("Country"),
    "coupon_code": MessageLookupByLibrary.simpleMessage("Coupon Code"),
    "courses": MessageLookupByLibrary.simpleMessage("Courses"),
    "crApproval": MessageLookupByLibrary.simpleMessage("Approval"),
    "crApproveOf": m49,
    "crAwaitingN": m50,
    "crClosedOn": m51,
    "crClosedT": MessageLookupByLibrary.simpleMessage("Voting closed"),
    "crClosesIn": MessageLookupByLibrary.simpleMessage("Closes in"),
    "crCountN": m52,
    "crDays": MessageLookupByLibrary.simpleMessage("Days"),
    "crDeadlineAt": m53,
    "crEmptyFilter": MessageLookupByLibrary.simpleMessage(
      "No decisions with this status",
    ),
    "crFilterBy": MessageLookupByLibrary.simpleMessage("Show decisions"),
    "crHours": MessageLookupByLibrary.simpleMessage("Hours"),
    "crLeftDH": m54,
    "crLeftHM": m55,
    "crLeftM": m56,
    "crMinutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "crMore": MessageLookupByLibrary.simpleMessage("More decisions"),
    "crNfS": MessageLookupByLibrary.simpleMessage(
      "Check your connection and try again.",
    ),
    "crNoReasons": MessageLookupByLibrary.simpleMessage("No votes yet"),
    "crNotVoterT": MessageLookupByLibrary.simpleMessage("Not a voter"),
    "crOpenFile": MessageLookupByLibrary.simpleMessage("Tap to open"),
    "crSub": MessageLookupByLibrary.simpleMessage(
      "Vote on decisions without a meeting",
    ),
    "crVoteNow": MessageLookupByLibrary.simpleMessage("Vote now"),
    "crYouNotVoted": MessageLookupByLibrary.simpleMessage(
      "You haven\'t voted yet",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "createNewAccount": MessageLookupByLibrary.simpleMessage(
      "Create New Account",
    ),
    "currency": MessageLookupByLibrary.simpleMessage("Currency"),
    "currentPassword": MessageLookupByLibrary.simpleMessage("Current Password"),
    "cvc": MessageLookupByLibrary.simpleMessage("Cvc"),
    "days": MessageLookupByLibrary.simpleMessage("Days"),
    "deadline": MessageLookupByLibrary.simpleMessage("Deadline"),
    "deadlinePassed": MessageLookupByLibrary.simpleMessage("Deadline passed"),
    "decidedByChair": MessageLookupByLibrary.simpleMessage(
      "decided by the chair",
    ),
    "decisionText": MessageLookupByLibrary.simpleMessage("Decision text"),
    "decisions": MessageLookupByLibrary.simpleMessage("Decisions"),
    "decisionsCount": m57,
    "decisionsOverdue": MessageLookupByLibrary.simpleMessage("Overdue"),
    "declare": MessageLookupByLibrary.simpleMessage("Declare"),
    "declareInterest": MessageLookupByLibrary.simpleMessage(
      "Declare an interest",
    ),
    "declareInterestHint": MessageLookupByLibrary.simpleMessage(
      "You will be left out of this item\'s quorum and majority, and you may not be able to vote on its polls.",
    ),
    "delegateAction": MessageLookupByLibrary.simpleMessage("Delegate"),
    "delegateTo": MessageLookupByLibrary.simpleMessage("Delegate to"),
    "delegatedBy": m58,
    "delegationActive": MessageLookupByLibrary.simpleMessage("Active"),
    "delegationAdded": MessageLookupByLibrary.simpleMessage(
      "The delegation was added",
    ),
    "delegationAllScopes": MessageLookupByLibrary.simpleMessage("All areas"),
    "delegationEnded": MessageLookupByLibrary.simpleMessage("Ended"),
    "delegationEnds": MessageLookupByLibrary.simpleMessage("Ends"),
    "delegationFromTo": m59,
    "delegationPeriod": MessageLookupByLibrary.simpleMessage("Period"),
    "delegationPeriodHint": MessageLookupByLibrary.simpleMessage(
      "Up to a year. It ends at the end of the last day.",
    ),
    "delegationReasonHint": MessageLookupByLibrary.simpleMessage(
      "For example: travelling for a conference",
    ),
    "delegationReasonOptional": MessageLookupByLibrary.simpleMessage(
      "Reason (optional)",
    ),
    "delegationRevoked": MessageLookupByLibrary.simpleMessage(
      "The delegation was revoked",
    ),
    "delegationRevokedState": MessageLookupByLibrary.simpleMessage("Revoked"),
    "delegationRole": MessageLookupByLibrary.simpleMessage("Role"),
    "delegationScopes": MessageLookupByLibrary.simpleMessage("Areas"),
    "delegationStarts": MessageLookupByLibrary.simpleMessage("Starts"),
    "delegationUpcoming": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "delegations": MessageLookupByLibrary.simpleMessage("Delegations"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
    "deliveryDate": MessageLookupByLibrary.simpleMessage("Delivery Date"),
    "description": MessageLookupByLibrary.simpleMessage("Description"),
    "devBy": MessageLookupByLibrary.simpleMessage("Power by "),
    "didNotReceiveOTP": MessageLookupByLibrary.simpleMessage(
      "Didn\'t Receive The OTP?",
    ),
    "dinar": MessageLookupByLibrary.simpleMessage("Dinar"),
    "discussion": MessageLookupByLibrary.simpleMessage("Discussion"),
    "discussions": MessageLookupByLibrary.simpleMessage("Discussions"),
    "discussionsCount": m60,
    "doNotHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t Have An Account?",
    ),
    "documents": MessageLookupByLibrary.simpleMessage("Documents"),
    "documentsCount": m61,
    "dollar": MessageLookupByLibrary.simpleMessage("Dollar"),
    "done": MessageLookupByLibrary.simpleMessage("Done"),
    "doneCanceled": MessageLookupByLibrary.simpleMessage("Order Canceled"),
    "doneCompleted": MessageLookupByLibrary.simpleMessage("Order Completed"),
    "donePaymentFailed": MessageLookupByLibrary.simpleMessage(" PaymentFailed"),
    "donePending": MessageLookupByLibrary.simpleMessage("Order Created"),
    "donePick": MessageLookupByLibrary.simpleMessage("Done Pick"),
    "doneProcessing": MessageLookupByLibrary.simpleMessage("Order Processed"),
    "doneReady": MessageLookupByLibrary.simpleMessage("Order Was Ready"),
    "doneReturned": MessageLookupByLibrary.simpleMessage("Order Returned"),
    "doneSendCode": MessageLookupByLibrary.simpleMessage(
      "The code has been sent! If necessary, we can resend the code up to two additional times.",
    ),
    "doneSendSms": MessageLookupByLibrary.simpleMessage(
      "We have sent a text message containing your verification code to the phone number: ",
    ),
    "doneShipping": MessageLookupByLibrary.simpleMessage("Order Shipped"),
    "done_resend_code": MessageLookupByLibrary.simpleMessage(
      "Done resend code",
    ),
    "download": MessageLookupByLibrary.simpleMessage("Download"),
    "downloadFile": MessageLookupByLibrary.simpleMessage("Download File"),
    "draft": MessageLookupByLibrary.simpleMessage("Draft"),
    "draftHiddenFromMembers": MessageLookupByLibrary.simpleMessage(
      "Members can\'t see this yet.",
    ),
    "dsGalButtons": MessageLookupByLibrary.simpleMessage("Buttons"),
    "dsGalCalendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "dsGalFeedback": MessageLookupByLibrary.simpleMessage("Feedback"),
    "dsGalInputs": MessageLookupByLibrary.simpleMessage("Inputs"),
    "dsGalLists": MessageLookupByLibrary.simpleMessage("Lists"),
    "dsGalNavigation": MessageLookupByLibrary.simpleMessage("Navigation"),
    "dsGalOpenSheet": MessageLookupByLibrary.simpleMessage("Open sheet"),
    "dsGalShowToast": MessageLookupByLibrary.simpleMessage("Show toast"),
    "dsGalStatus": MessageLookupByLibrary.simpleMessage("Status"),
    "dsGalleryTitle": MessageLookupByLibrary.simpleMessage("Widget gallery"),
    "dsSampleAbstain": MessageLookupByLibrary.simpleMessage("Abstain"),
    "dsSampleAgainst": MessageLookupByLibrary.simpleMessage("Against"),
    "dsSampleBoard": MessageLookupByLibrary.simpleMessage("Board of Directors"),
    "dsSampleBudget": MessageLookupByLibrary.simpleMessage(
      "Approve the 2027 budget",
    ),
    "dsSampleBudgetSub": MessageLookupByLibrary.simpleMessage(
      "By circulation · closes in 2 days",
    ),
    "dsSampleCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "dsSampleCaughtSub": MessageLookupByLibrary.simpleMessage(
      "No votes, minutes or tasks are waiting for you.",
    ),
    "dsSampleCaughtTitle": MessageLookupByLibrary.simpleMessage(
      "All caught up",
    ),
    "dsSampleCheckIn": MessageLookupByLibrary.simpleMessage("Check in"),
    "dsSampleCode": MessageLookupByLibrary.simpleMessage("Verification code"),
    "dsSampleFor": MessageLookupByLibrary.simpleMessage("For"),
    "dsSampleJob": MessageLookupByLibrary.simpleMessage("Head of Risk"),
    "dsSampleJoin": MessageLookupByLibrary.simpleMessage("Join online"),
    "dsSampleLangNote": MessageLookupByLibrary.simpleMessage(
      "Dates show in both Gregorian and Hijri in either language.",
    ),
    "dsSampleLiveFor": MessageLookupByLibrary.simpleMessage("Live · 38 min"),
    "dsSampleLogout": MessageLookupByLibrary.simpleMessage("Log out"),
    "dsSampleLogoutBody": MessageLookupByLibrary.simpleMessage(
      "You’ll need your email and password to sign in again.",
    ),
    "dsSampleLogoutTitle": MessageLookupByLibrary.simpleMessage(
      "Log out of MeetCore?",
    ),
    "dsSampleMeeting": MessageLookupByLibrary.simpleMessage(
      "Fourth Quarterly Meeting",
    ),
    "dsSampleMeetingSub": MessageLookupByLibrary.simpleMessage(
      "Audit Committee · Board Room, 3rd Floor",
    ),
    "dsSampleName": MessageLookupByLibrary.simpleMessage("Lina Hassan"),
    "dsSampleNeedsYou": MessageLookupByLibrary.simpleMessage("Needs you · 3"),
    "dsSampleNextMeeting": MessageLookupByLibrary.simpleMessage("Next meeting"),
    "dsSampleNote": MessageLookupByLibrary.simpleMessage("Add a short note"),
    "dsSampleNow": MessageLookupByLibrary.simpleMessage("now"),
    "dsSampleOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "dsSampleOverdue": MessageLookupByLibrary.simpleMessage("Overdue"),
    "dsSamplePassed": MessageLookupByLibrary.simpleMessage("Passed"),
    "dsSamplePassword": MessageLookupByLibrary.simpleMessage("Your password"),
    "dsSamplePush": MessageLookupByLibrary.simpleMessage("Push notifications"),
    "dsSamplePushBody": MessageLookupByLibrary.simpleMessage(
      "Approve the updated delegation of authority matrix.",
    ),
    "dsSamplePushTitle": MessageLookupByLibrary.simpleMessage(
      "Your vote is needed",
    ),
    "dsSampleRefresh": MessageLookupByLibrary.simpleMessage("Refresh"),
    "dsSampleSaved": MessageLookupByLibrary.simpleMessage("Profile saved"),
    "dsSampleSecret": MessageLookupByLibrary.simpleMessage("Secret"),
    "dsSampleSeeAll": MessageLookupByLibrary.simpleMessage("See all"),
    "dsSampleSendTo": MessageLookupByLibrary.simpleMessage("Send to"),
    "dsSampleShowPassword": MessageLookupByLibrary.simpleMessage(
      "Show password",
    ),
    "dsSampleSignInError": MessageLookupByLibrary.simpleMessage(
      "Wrong email or password. 2 tries left before the account locks for 15 minutes.",
    ),
    "dsSampleStartsIn": MessageLookupByLibrary.simpleMessage(
      "Starts in 25 min",
    ),
    "dsSampleSubmitVote": MessageLookupByLibrary.simpleMessage("Submit vote"),
    "dsSampleVotesOpen": MessageLookupByLibrary.simpleMessage(
      "2 votes are open",
    ),
    "dsSampleVotesOpenSub": MessageLookupByLibrary.simpleMessage(
      "Fourth Quarterly Meeting · closes 12:00",
    ),
    "dsSampleWorkEmail": MessageLookupByLibrary.simpleMessage("Work email"),
    "dueDate": MessageLookupByLibrary.simpleMessage("Due date"),
    "dueOn": m62,
    "ePayment": MessageLookupByLibrary.simpleMessage("E-Payment"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "editVote": MessageLookupByLibrary.simpleMessage("Edit Vote"),
    "educationalGrade": MessageLookupByLibrary.simpleMessage(
      "Educational Grade",
    ),
    "educationalProgress": MessageLookupByLibrary.simpleMessage(
      "Educational Progress",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailEmpty": MessageLookupByLibrary.simpleMessage(
      "Email field is required",
    ),
    "emptyCart": MessageLookupByLibrary.simpleMessage(
      "Sorry, There Are \nNo Requests",
    ),
    "emptyFav": MessageLookupByLibrary.simpleMessage(
      "Sorry, There Are \nNo Requests",
    ),
    "emptyNotifications": MessageLookupByLibrary.simpleMessage(
      "Sorry, There Are \nNo Notifications",
    ),
    "emptyOffers": MessageLookupByLibrary.simpleMessage(
      "Sorry, There Are \nNo Offers",
    ),
    "emptyOrders": MessageLookupByLibrary.simpleMessage(
      "Sorry, There Are \nNo Orders",
    ),
    "emptyReview": MessageLookupByLibrary.simpleMessage("No Reviews found"),
    "emptySearch": MessageLookupByLibrary.simpleMessage(
      "Sorry, Your Search Is \nNot Available",
    ),
    "en": MessageLookupByLibrary.simpleMessage("English"),
    "endCall": MessageLookupByLibrary.simpleMessage("End call"),
    "endCallConfirm": MessageLookupByLibrary.simpleMessage("End the call?"),
    "endCallConfirmDescription": MessageLookupByLibrary.simpleMessage(
      "You will leave the online meeting and stay on the meeting page.",
    ),
    "enterOTP": MessageLookupByLibrary.simpleMessage(
      "Enter Your OTP Code Here.",
    ),
    "enter_new_password_and_confirm": MessageLookupByLibrary.simpleMessage(
      "Enter New Password And Confirm.",
    ),
    "equipmentDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Notes (optional)",
    ),
    "equipmentQuantity": m63,
    "errAgendaRequestNotPending": MessageLookupByLibrary.simpleMessage(
      "This proposal has already been answered.",
    ),
    "errAgendaRequestTitleRequired": MessageLookupByLibrary.simpleMessage(
      "Enter a title for the proposal.",
    ),
    "errAgendaRequestsClosed": MessageLookupByLibrary.simpleMessage(
      "Proposals are closed: the agenda is published or the meeting has started.",
    ),
    "errAlreadyVoted": MessageLookupByLibrary.simpleMessage(
      "A vote has already been recorded for this person on this poll.",
    ),
    "errCheckInClosed": MessageLookupByLibrary.simpleMessage(
      "Check-in is open only while the meeting is scheduled or running.",
    ),
    "errCheckInCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "The code is wrong or has expired. Scan it again.",
    ),
    "errCheckInNotInvited": MessageLookupByLibrary.simpleMessage(
      "You aren\'t invited to this meeting.",
    ),
    "errCheckInTooManyTries": MessageLookupByLibrary.simpleMessage(
      "Too many wrong codes. Try again in a few minutes.",
    ),
    "errCirculationChoiceInvalid": MessageLookupByLibrary.simpleMessage(
      "Choose approve, reject or abstain.",
    ),
    "errCirculationDeadlinePast": MessageLookupByLibrary.simpleMessage(
      "The deadline must be in the future.",
    ),
    "errCirculationNoVoters": MessageLookupByLibrary.simpleMessage(
      "The committee has no members to vote.",
    ),
    "errCirculationNotDraft": MessageLookupByLibrary.simpleMessage(
      "Only a draft can be changed, deleted or sent for votes.",
    ),
    "errCirculationNotOpen": MessageLookupByLibrary.simpleMessage(
      "Voting on this decision is closed.",
    ),
    "errCirculationReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "The reason can be at most 500 characters.",
    ),
    "errCirculationStatementRequired": MessageLookupByLibrary.simpleMessage(
      "Enter the decision text.",
    ),
    "errCirculationTitleRequired": MessageLookupByLibrary.simpleMessage(
      "Enter a title.",
    ),
    "errCirculationTitleTooLong": MessageLookupByLibrary.simpleMessage(
      "The title can be at most 300 characters.",
    ),
    "errCommitteeAlreadyHasAChair": MessageLookupByLibrary.simpleMessage(
      "This committee already has a chair.",
    ),
    "errCommitteeAlreadyHasASecretary": MessageLookupByLibrary.simpleMessage(
      "This committee already has a secretary.",
    ),
    "errCommitteeIsInactive": MessageLookupByLibrary.simpleMessage(
      "The committee is inactive, so it takes no new meetings.",
    ),
    "errComplianceRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "Each limit must be a whole number from 1 (warning from 0).",
    ),
    "errDecisionLinkInvalid": MessageLookupByLibrary.simpleMessage(
      "The earlier decision must be a published decision of the same committee.",
    ),
    "errDelegationInvalid": MessageLookupByLibrary.simpleMessage(
      "This delegation isn\'t possible: check the role, the member, the dates (up to a year, ending in the future), the scopes, and that it doesn\'t overlap another.",
    ),
    "errHallCapacityExceeded": MessageLookupByLibrary.simpleMessage(
      "The hall can\'t seat all the committee\'s members.",
    ),
    "errHallIsBooked": MessageLookupByLibrary.simpleMessage(
      "The hall is booked for another meeting at that time.",
    ),
    "errHallServiceInvalid": MessageLookupByLibrary.simpleMessage(
      "The request can\'t be saved: the meeting has no hall or is over, the equipment or quantity is wrong, details are missing or too long, or the request is already closed.",
    ),
    "errInterestAlreadyDeclared": MessageLookupByLibrary.simpleMessage(
      "An interest in this item is already declared.",
    ),
    "errInterestDeclared": MessageLookupByLibrary.simpleMessage(
      "This voter declared an interest in the item and can\'t vote on it.",
    ),
    "errInterestNoteTooLong": MessageLookupByLibrary.simpleMessage(
      "The note is too long (500 characters at most).",
    ),
    "errLifecycleInvalid": MessageLookupByLibrary.simpleMessage(
      "Check the dates: a term can\'t end before it starts, and a temporary committee needs an end date.",
    ),
    "errLiveInvalid": MessageLookupByLibrary.simpleMessage(
      "This can\'t be done now: the meeting isn\'t in progress, the item belongs to another meeting, or the length is outside 1 second to 8 hours.",
    ),
    "errMeetingNotOnline": MessageLookupByLibrary.simpleMessage(
      "This meeting has no online room.",
    ),
    "errMeetingOnHoliday": MessageLookupByLibrary.simpleMessage(
      "A meeting can\'t be held during a holiday.",
    ),
    "errMeetingOnWeekend": MessageLookupByLibrary.simpleMessage(
      "A meeting can\'t be held on a weekend day.",
    ),
    "errMeetingStatusChangeNotAllowed": MessageLookupByLibrary.simpleMessage(
      "The meeting can\'t move from its current status to that one.",
    ),
    "errMinuteAlreadyFinal": MessageLookupByLibrary.simpleMessage(
      "The minutes are already confirmed.",
    ),
    "errMinuteApprovalClosed": MessageLookupByLibrary.simpleMessage(
      "The deadline for answering has passed.",
    ),
    "errMinuteApprovalsPending": MessageLookupByLibrary.simpleMessage(
      "The minutes can\'t be confirmed until the approval path is complete.",
    ),
    "errMinuteChairApprovesLast": MessageLookupByLibrary.simpleMessage(
      "The chair approves after the other members.",
    ),
    "errMinuteReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "The reason can be at most 500 characters.",
    ),
    "errMinuteRejectionReasonRequired": MessageLookupByLibrary.simpleMessage(
      "Give a reason for rejecting the minutes.",
    ),
    "errNotFound": MessageLookupByLibrary.simpleMessage(
      "The item wasn\'t found.",
    ),
    "errNoticeGroupUnknown": MessageLookupByLibrary.simpleMessage(
      "Unknown kind of notification.",
    ),
    "errNoticeLanguageNotSupported": MessageLookupByLibrary.simpleMessage(
      "Choose Arabic or English for your notifications.",
    ),
    "errOptionIsNotInPoll": MessageLookupByLibrary.simpleMessage(
      "This option doesn\'t belong to this poll.",
    ),
    "errPartySuspendInvalid": MessageLookupByLibrary.simpleMessage(
      "This person can\'t be deactivated or reactivated now (it may be your own account, or already in that state).",
    ),
    "errPeriodicTemplateInvalid": MessageLookupByLibrary.simpleMessage(
      "The template can\'t be saved: 1 to 12 meetings ahead, at most 30 items, each with a title up to 500 characters and up to 600 minutes.",
    ),
    "errPollIsNotOpen": MessageLookupByLibrary.simpleMessage(
      "Voting is only possible while the poll is open.",
    ),
    "errQuorumRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "Enter a number of at least 1 (a percentage up to 100).",
    ),
    "errReasonRequired": MessageLookupByLibrary.simpleMessage(
      "Enter a reason.",
    ),
    "errRecommendationInvalid": MessageLookupByLibrary.simpleMessage(
      "The recommendation can\'t be saved: the committee has no parent or is inactive, the text is missing or too long, or it was already answered.",
    ),
    "errReportYearInvalid": MessageLookupByLibrary.simpleMessage(
      "The year must be between 1900 and 3000.",
    ),
    "errReservationReasonRequired": MessageLookupByLibrary.simpleMessage(
      "Give a reason for the reservation.",
    ),
    "errReservationReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "The reason can be at most 500 characters.",
    ),
    "errSpeakerInvalid": MessageLookupByLibrary.simpleMessage(
      "This step on the speaker queue doesn\'t apply now (the meeting isn\'t in progress, you have already asked, nobody is waiting, or the limit is over an hour).",
    ),
    "errSubcommitteeInvalid": MessageLookupByLibrary.simpleMessage(
      "This committee can\'t be placed there: it would be under itself, or the structure would be deeper than 5 levels.",
    ),
    "errTaskDecisionInvalid": MessageLookupByLibrary.simpleMessage(
      "The decision must belong to the same committee as the task.",
    ),
    "errTaskReassignInvalid": MessageLookupByLibrary.simpleMessage(
      "Pick tasks assigned to this member, and another member of the committee to move them to.",
    ),
    "errUnauthorizedUser": MessageLookupByLibrary.simpleMessage(
      "You aren\'t authorized to do this.",
    ),
    "errUserSuspended": MessageLookupByLibrary.simpleMessage(
      "This account is deactivated. Contact the system administrator.",
    ),
    "errValidationError": MessageLookupByLibrary.simpleMessage(
      "Some of the data isn\'t valid.",
    ),
    "errVoteReasonRequired": MessageLookupByLibrary.simpleMessage(
      "Give a reason for objecting or abstaining.",
    ),
    "errVoteReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "The reason is too long (500 characters at most).",
    ),
    "errVotingRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "Choose a valid majority.",
    ),
    "errYouCanNotChangePollTypeAfterVoting":
        MessageLookupByLibrary.simpleMessage(
          "The vote type can\'t be changed once votes have been cast.",
        ),
    "errYouDoNotHavePermission": MessageLookupByLibrary.simpleMessage(
      "You don\'t have permission to do this.",
    ),
    "estimatedFor": MessageLookupByLibrary.simpleMessage("Estimated For"),
    "excusedCount": m64,
    "executionRate": MessageLookupByLibrary.simpleMessage("Carried out"),
    "expiration": MessageLookupByLibrary.simpleMessage("Expiration"),
    "faq": MessageLookupByLibrary.simpleMessage("F.A.q"),
    "fav": MessageLookupByLibrary.simpleMessage("Favorites"),
    "female": MessageLookupByLibrary.simpleMessage("Female"),
    "filters": MessageLookupByLibrary.simpleMessage("Filters"),
    "firstName": MessageLookupByLibrary.simpleMessage("first name"),
    "flash_deal": MessageLookupByLibrary.simpleMessage("Flash Deal"),
    "follow": MessageLookupByLibrary.simpleMessage("Follow"),
    "forgetPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgetPasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Enter the phone number registered to your account.",
    ),
    "forgetPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Recover your password",
    ),
    "formationDate": MessageLookupByLibrary.simpleMessage("Formation date"),
    "freeLesson": MessageLookupByLibrary.simpleMessage("Free lessons"),
    "freeSummary": MessageLookupByLibrary.simpleMessage("Free Summary"),
    "fromCommittee": m65,
    "fromLabel": MessageLookupByLibrary.simpleMessage("From"),
    "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
    "fullscreen": MessageLookupByLibrary.simpleMessage("Full screen"),
    "gender": MessageLookupByLibrary.simpleMessage("Gender"),
    "goals": MessageLookupByLibrary.simpleMessage("Goals"),
    "goalsCount": m66,
    "governor": MessageLookupByLibrary.simpleMessage("governor"),
    "guest": MessageLookupByLibrary.simpleMessage("Guest"),
    "guests": MessageLookupByLibrary.simpleMessage("Guests"),
    "hallServices": MessageLookupByLibrary.simpleMessage("Hall services"),
    "hallServicesHint": MessageLookupByLibrary.simpleMessage(
      "Ask facilities for hospitality or another service.",
    ),
    "haveBeenCreated": MessageLookupByLibrary.simpleMessage(
      "Your Account Had Been Created",
    ),
    "help": MessageLookupByLibrary.simpleMessage("Help"),
    "helperPhoneText": MessageLookupByLibrary.simpleMessage(
      "start with 07 and 11 digit",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Hide"),
    "hideSubItems": m67,
    "hijriDate": MessageLookupByLibrary.simpleMessage("Hijri"),
    "hmCaughtS": MessageLookupByLibrary.simpleMessage(
      "No votes, minutes or tasks are waiting for you.",
    ),
    "hmCaughtT": MessageLookupByLibrary.simpleMessage("All caught up"),
    "hmCheckIn": MessageLookupByLibrary.simpleMessage("Check in"),
    "hmEmptyS": MessageLookupByLibrary.simpleMessage(
      "When a committee secretary adds you, your meetings, votes and minutes show here.",
    ),
    "hmEmptyT": MessageLookupByLibrary.simpleMessage("No committees yet"),
    "hmGoodAfternoon": m68,
    "hmGoodEvening": m69,
    "hmGoodMorning": m70,
    "hmInvited": m71,
    "hmItems": m72,
    "hmJoin": MessageLookupByLibrary.simpleMessage("Join online"),
    "hmLiveFor": m73,
    "hmNeeds": MessageLookupByLibrary.simpleMessage("Needs you"),
    "hmNeedsCount": m74,
    "hmNextH": MessageLookupByLibrary.simpleMessage("Next meeting"),
    "hmNoDue": MessageLookupByLibrary.simpleMessage("No due date"),
    "hmNotifNew": m75,
    "hmNotifS": MessageLookupByLibrary.simpleMessage(
      "So you hear about your first invite right away.",
    ),
    "hmNotifT": MessageLookupByLibrary.simpleMessage("Turn on notifications"),
    "hmNowH": MessageLookupByLibrary.simpleMessage("Happening now"),
    "hmOpenCal": MessageLookupByLibrary.simpleMessage("Open calendar"),
    "hmOpenMeeting": MessageLookupByLibrary.simpleMessage("Open meeting"),
    "hmProfileS": MessageLookupByLibrary.simpleMessage(
      "The secretary uses your name and email to add you.",
    ),
    "hmProfileT": MessageLookupByLibrary.simpleMessage("Check your profile"),
    "hmRefresh": MessageLookupByLibrary.simpleMessage("Refresh"),
    "hmSeeAll": MessageLookupByLibrary.simpleMessage("See all"),
    "hmStartingNow": MessageLookupByLibrary.simpleMessage("Starting now"),
    "hmStartsInHours": m76,
    "hmStartsInMin": m77,
    "hmTaskBy": m78,
    "hmToday": MessageLookupByLibrary.simpleMessage("Today"),
    "hmVotesOpen": m79,
    "hmWaitH": MessageLookupByLibrary.simpleMessage("While you wait"),
    "hmWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "No meetings in the next seven days.",
    ),
    "hmWeekH": MessageLookupByLibrary.simpleMessage("This week"),
    "hmWelcome": m80,
    "hmYouChair": MessageLookupByLibrary.simpleMessage("you chair it"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homeAddress": MessageLookupByLibrary.simpleMessage("Home Address"),
    "homeAttention": MessageLookupByLibrary.simpleMessage(
      "Needs Your Attention",
    ),
    "homeCalendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "homeCaughtSub": MessageLookupByLibrary.simpleMessage(
      "No votes or tasks are waiting for you.",
    ),
    "homeCaughtTitle": MessageLookupByLibrary.simpleMessage("All Caught Up"),
    "homeDue": m81,
    "homeEMeet": MessageLookupByLibrary.simpleMessage("Meetings"),
    "homeEMin": MessageLookupByLibrary.simpleMessage("Minutes"),
    "homeEVote": MessageLookupByLibrary.simpleMessage("Votes"),
    "homeEmptyHero": MessageLookupByLibrary.simpleMessage(
      "Your account is ready.",
    ),
    "homeEmptySub": MessageLookupByLibrary.simpleMessage(
      "When a committee secretary adds you, your committee shows here with its:",
    ),
    "homeEmptyTitle": MessageLookupByLibrary.simpleMessage("No Committees Yet"),
    "homeGoodAfternoon": m82,
    "homeGoodEvening": m83,
    "homeGoodMorning": m84,
    "homeH1": MessageLookupByLibrary.simpleMessage("Check Your Profile"),
    "homeH1s": MessageLookupByLibrary.simpleMessage(
      "Your name, phone and email are what the secretary uses to add you.",
    ),
    "homeH2": MessageLookupByLibrary.simpleMessage("Turn On Notifications"),
    "homeH2s": MessageLookupByLibrary.simpleMessage(
      "So you hear about your first meeting invite right away.",
    ),
    "homeHeldIn": m85,
    "homeHeldOf": m86,
    "homeHelpTitle": MessageLookupByLibrary.simpleMessage("While You Wait"),
    "homeHijri": MessageLookupByLibrary.simpleMessage("Hijri Date"),
    "homeHour": MessageLookupByLibrary.simpleMessage("h"),
    "homeInDays": m87,
    "homeInvited": m88,
    "homeItems": m89,
    "homeLiveFor": m90,
    "homeLiveNow": MessageLookupByLibrary.simpleMessage("Live Now"),
    "homeMeetingVote": MessageLookupByLibrary.simpleMessage("Meeting Vote"),
    "homeMembers": m91,
    "homeMin": MessageLookupByLibrary.simpleMessage("min"),
    "homeMode": MessageLookupByLibrary.simpleMessage("Mode"),
    "homeMyCommittees": MessageLookupByLibrary.simpleMessage("My Committees"),
    "homeNext": MessageLookupByLibrary.simpleMessage("Next"),
    "homeNextMeeting": MessageLookupByLibrary.simpleMessage("Next meeting"),
    "homeNoDue": MessageLookupByLibrary.simpleMessage("No due date"),
    "homeNoMeetingsYear": MessageLookupByLibrary.simpleMessage(
      "No meetings this year yet",
    ),
    "homeNoNext": MessageLookupByLibrary.simpleMessage("None set"),
    "homeNow": MessageLookupByLibrary.simpleMessage("now"),
    "homeOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "homeOpenMeeting": MessageLookupByLibrary.simpleMessage("Open Meeting"),
    "homePlace": MessageLookupByLibrary.simpleMessage("Place"),
    "homeProduct": MessageLookupByLibrary.simpleMessage(
      "Meeting Management System",
    ),
    "homeRefresh": MessageLookupByLibrary.simpleMessage("Refresh"),
    "homeStartsIn": MessageLookupByLibrary.simpleMessage("Starts in"),
    "homeStatCommittees": MessageLookupByLibrary.simpleMessage("My Committees"),
    "homeStatToday": MessageLookupByLibrary.simpleMessage("Meetings Today"),
    "homeStatWaiting": MessageLookupByLibrary.simpleMessage("Waiting for You"),
    "homeTask": MessageLookupByLibrary.simpleMessage("Task"),
    "homeTime": MessageLookupByLibrary.simpleMessage("Time"),
    "homeToday": MessageLookupByLibrary.simpleMessage("Today"),
    "homeViewAgenda": MessageLookupByLibrary.simpleMessage("View Agenda"),
    "homeVote": MessageLookupByLibrary.simpleMessage("Vote"),
    "homeVotesOpen": m92,
    "homeWelcome": m93,
    "homeYourRole": m94,
    "homeYourSeat": MessageLookupByLibrary.simpleMessage("Your Seat"),
    "hospitalityDetailsHint": MessageLookupByLibrary.simpleMessage(
      "For example: coffee and water at 10:00",
    ),
    "hospitalityFor": m95,
    "host": MessageLookupByLibrary.simpleMessage("Host"),
    "hours": MessageLookupByLibrary.simpleMessage("Hours"),
    "hubAgendaUpdated": MessageLookupByLibrary.simpleMessage("Agenda updated"),
    "hubAgendaUpdatedBody": m96,
    "hubDecisionPublished": MessageLookupByLibrary.simpleMessage(
      "A decision was published",
    ),
    "hubDiscussionClosed": MessageLookupByLibrary.simpleMessage(
      "A discussion was closed",
    ),
    "hubDiscussionOpened": MessageLookupByLibrary.simpleMessage(
      "A discussion was opened",
    ),
    "hubDiscussionUpdated": MessageLookupByLibrary.simpleMessage(
      "A discussion was updated",
    ),
    "hubPollClosed": MessageLookupByLibrary.simpleMessage("A vote was closed"),
    "hubPollOpened": MessageLookupByLibrary.simpleMessage("A vote was opened"),
    "hubPollPublished": MessageLookupByLibrary.simpleMessage(
      "Vote results published",
    ),
    "hubPollUpdated": MessageLookupByLibrary.simpleMessage(
      "A vote was updated",
    ),
    "iAmNotCurrentlyAMemberOfAnyCommittees":
        MessageLookupByLibrary.simpleMessage(
          "I am not currently a member of any committees.",
        ),
    "identityImage": MessageLookupByLibrary.simpleMessage("Identity Image"),
    "inHall": m97,
    "interestDeclared": MessageLookupByLibrary.simpleMessage(
      "You declared an interest in this item",
    ),
    "interestNoteHint": MessageLookupByLibrary.simpleMessage(
      "Briefly describe the interest",
    ),
    "interestNoteOptional": MessageLookupByLibrary.simpleMessage(
      "Note (optional)",
    ),
    "isSuccess": MessageLookupByLibrary.simpleMessage("Success!"),
    "is_required": MessageLookupByLibrary.simpleMessage("Required"),
    "itemsCount": m98,
    "join": MessageLookupByLibrary.simpleMessage("Join"),
    "joinAsHost": MessageLookupByLibrary.simpleMessage("Join as host"),
    "joinOnlineHint": MessageLookupByLibrary.simpleMessage(
      "Join with audio and video here while the meeting page stays in front of you.",
    ),
    "ku": MessageLookupByLibrary.simpleMessage("Kurdish"),
    "langDatesNote": MessageLookupByLibrary.simpleMessage(
      "Dates show in both Gregorian and Hijri in either language.",
    ),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last name"),
    "lesson": MessageLookupByLibrary.simpleMessage("Lesson"),
    "listenOnly": MessageLookupByLibrary.simpleMessage("Listen only"),
    "liveAskToSpeak": MessageLookupByLibrary.simpleMessage("Ask to speak"),
    "liveChangeItem": MessageLookupByLibrary.simpleMessage("Change item"),
    "liveClearScreen": MessageLookupByLibrary.simpleMessage("Clear the screen"),
    "liveConnected": MessageLookupByLibrary.simpleMessage("Live"),
    "liveConnecting": MessageLookupByLibrary.simpleMessage("Connecting…"),
    "liveControls": MessageLookupByLibrary.simpleMessage("Controls"),
    "liveCurrentItem": MessageLookupByLibrary.simpleMessage("On screen"),
    "liveDisconnected": MessageLookupByLibrary.simpleMessage("Offline"),
    "liveEndSpeaker": MessageLookupByLibrary.simpleMessage("End turn"),
    "liveGiveFloor": MessageLookupByLibrary.simpleMessage("Give the floor"),
    "liveMinusMinute": MessageLookupByLibrary.simpleMessage(
      "Take off a minute",
    ),
    "liveMinutes": m99,
    "liveNextSpeaker": MessageLookupByLibrary.simpleMessage("Next speaker"),
    "liveNoItem": MessageLookupByLibrary.simpleMessage(
      "No agenda item on screen",
    ),
    "liveNoLimit": MessageLookupByLibrary.simpleMessage("No limit"),
    "liveNobodySpeaking": MessageLookupByLibrary.simpleMessage(
      "Nobody has the floor",
    ),
    "liveNow": MessageLookupByLibrary.simpleMessage("Live now"),
    "livePause": MessageLookupByLibrary.simpleMessage("Pause"),
    "livePaused": MessageLookupByLibrary.simpleMessage("Paused"),
    "livePickItem": MessageLookupByLibrary.simpleMessage(
      "Put an item on screen",
    ),
    "livePickItemTitle": MessageLookupByLibrary.simpleMessage("Item on screen"),
    "livePlusMinute": MessageLookupByLibrary.simpleMessage("Add a minute"),
    "liveQueue": m100,
    "liveReconnecting": MessageLookupByLibrary.simpleMessage("Reconnecting…"),
    "liveRemoveFromQueue": MessageLookupByLibrary.simpleMessage(
      "Remove from the queue",
    ),
    "liveRequestSent": MessageLookupByLibrary.simpleMessage(
      "Your request was sent",
    ),
    "liveReset": MessageLookupByLibrary.simpleMessage("Reset"),
    "liveResetDescription": MessageLookupByLibrary.simpleMessage(
      "The time spent so far will be cleared.",
    ),
    "liveResetTitle": MessageLookupByLibrary.simpleMessage(
      "Reset this item\'s timer?",
    ),
    "liveSkip": MessageLookupByLibrary.simpleMessage("Skip"),
    "liveSkipHint": MessageLookupByLibrary.simpleMessage(
      "Their turn is passed over and recorded as skipped.",
    ),
    "liveSpeakerLimit": m101,
    "liveSpeakerLimitHint": MessageLookupByLibrary.simpleMessage(
      "Applies to the next speakers.",
    ),
    "liveSpeakerLimitTitle": MessageLookupByLibrary.simpleMessage(
      "Time per speaker",
    ),
    "liveSpeaking": MessageLookupByLibrary.simpleMessage("Speaking"),
    "liveStart": MessageLookupByLibrary.simpleMessage("Start"),
    "liveTapToRetry": MessageLookupByLibrary.simpleMessage(
      "Live updates are off. Tap to reconnect.",
    ),
    "liveUpdates": MessageLookupByLibrary.simpleMessage("Live updates"),
    "liveWithdraw": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "liveWithdrawFor": MessageLookupByLibrary.simpleMessage(
      "Withdraw their request",
    ),
    "liveWithdrawForHint": MessageLookupByLibrary.simpleMessage(
      "As if they withdrew it themselves, for example when they leave.",
    ),
    "liveYourPlace": m102,
    "liveYourTurn": MessageLookupByLibrary.simpleMessage("You have the floor"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading"),
    "location": MessageLookupByLibrary.simpleMessage("Location"),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Enter your account details to access your committees and meetings.",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "logoutDescription": MessageLookupByLibrary.simpleMessage(
      "You will need to enter your details again to sign in.",
    ),
    "logoutQuestion": MessageLookupByLibrary.simpleMessage("Log out?"),
    "lvAsk": MessageLookupByLibrary.simpleMessage("Ask to Speak"),
    "lvCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "lvChairReq": MessageLookupByLibrary.simpleMessage(
      "The chair has to attend for the quorum to count.",
    ),
    "lvChairReqYou": MessageLookupByLibrary.simpleMessage(
      "Your presence is required for quorum.",
    ),
    "lvChange": MessageLookupByLibrary.simpleMessage("Change Item"),
    "lvClear": MessageLookupByLibrary.simpleMessage("Clear the Screen"),
    "lvCollapse": MessageLookupByLibrary.simpleMessage("Collapse"),
    "lvConnected": MessageLookupByLibrary.simpleMessage("Connected"),
    "lvDone": MessageLookupByLibrary.simpleMessage("Done"),
    "lvEach": m103,
    "lvElapsed": MessageLookupByLibrary.simpleMessage("elapsed"),
    "lvEndTurn": MessageLookupByLibrary.simpleMessage("End Turn"),
    "lvGiveFloor": MessageLookupByLibrary.simpleMessage("Give the floor"),
    "lvGiveFloorS": m104,
    "lvGiveFloorT": MessageLookupByLibrary.simpleMessage("Give the Floor"),
    "lvHost": MessageLookupByLibrary.simpleMessage("Host"),
    "lvInCall": m105,
    "lvInHall": MessageLookupByLibrary.simpleMessage("In the hall"),
    "lvInHallN": m106,
    "lvJoin": MessageLookupByLibrary.simpleMessage("Join"),
    "lvJoinHost": MessageLookupByLibrary.simpleMessage("Join as Host"),
    "lvLeft": MessageLookupByLibrary.simpleMessage("Left"),
    "lvLeftOf": m107,
    "lvLess": MessageLookupByLibrary.simpleMessage("1 Min Less"),
    "lvLimitHint": MessageLookupByLibrary.simpleMessage(
      "Applies to the next speakers.",
    ),
    "lvLimitSub": m108,
    "lvLimitTitle": MessageLookupByLibrary.simpleMessage("Time per Speaker"),
    "lvListenOnly": MessageLookupByLibrary.simpleMessage("Listen Only"),
    "lvLive": MessageLookupByLibrary.simpleMessage("Live"),
    "lvMember": MessageLookupByLibrary.simpleMessage("Member"),
    "lvMet": MessageLookupByLibrary.simpleMessage("Met"),
    "lvMinN": m109,
    "lvMore": MessageLookupByLibrary.simpleMessage("1 Min More"),
    "lvMoreActions": MessageLookupByLibrary.simpleMessage("More actions"),
    "lvNext": MessageLookupByLibrary.simpleMessage("Next:"),
    "lvNextSpk": MessageLookupByLibrary.simpleMessage("Next Speaker"),
    "lvNoItem": MessageLookupByLibrary.simpleMessage(
      "No agenda item on screen",
    ),
    "lvNoItemSub": MessageLookupByLibrary.simpleMessage(
      "The chair puts the first item on screen when the quorum is met.",
    ),
    "lvNoLimit": MessageLookupByLibrary.simpleMessage("No limit"),
    "lvNoLimitTurn": MessageLookupByLibrary.simpleMessage("No time limit"),
    "lvNoRule": MessageLookupByLibrary.simpleMessage(
      "The committee has no quorum rule.",
    ),
    "lvNobody": MessageLookupByLibrary.simpleMessage("Nobody has the floor"),
    "lvNobodySub": MessageLookupByLibrary.simpleMessage(
      "Ask to speak and the chair gives you the floor in turn.",
    ),
    "lvNotConnected": MessageLookupByLibrary.simpleMessage("Not connected"),
    "lvNotJoined": MessageLookupByLibrary.simpleMessage(
      "You have not joined yet",
    ),
    "lvNotMet": MessageLookupByLibrary.simpleMessage("Not Met"),
    "lvNowOn": MessageLookupByLibrary.simpleMessage("On screen now"),
    "lvOf": m110,
    "lvOfShort": MessageLookupByLibrary.simpleMessage("of"),
    "lvOff": MessageLookupByLibrary.simpleMessage(
      "Live updates are off. Tap to reconnect.",
    ),
    "lvOffline": MessageLookupByLibrary.simpleMessage("Offline"),
    "lvOnScreen": MessageLookupByLibrary.simpleMessage("On Screen"),
    "lvOnline": MessageLookupByLibrary.simpleMessage("Online Meeting"),
    "lvOnlineL": MessageLookupByLibrary.simpleMessage("Online"),
    "lvOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "lvOver": MessageLookupByLibrary.simpleMessage("Over time"),
    "lvPause": MessageLookupByLibrary.simpleMessage("Pause"),
    "lvPaused": MessageLookupByLibrary.simpleMessage("Paused"),
    "lvPerSpk": m111,
    "lvPickSub": MessageLookupByLibrary.simpleMessage(
      "Everyone in the hall and online sees it",
    ),
    "lvPickTitle": MessageLookupByLibrary.simpleMessage("Item on Screen"),
    "lvPoo": MessageLookupByLibrary.simpleMessage("Point of Order"),
    "lvPresentN": m112,
    "lvPutOn": MessageLookupByLibrary.simpleMessage("Put an Item on Screen"),
    "lvPutOnScreen": MessageLookupByLibrary.simpleMessage("Put on Screen"),
    "lvQuorumMet": m113,
    "lvQuorumNotMet": m114,
    "lvQuorumSub": m115,
    "lvReconnecting": MessageLookupByLibrary.simpleMessage("Reconnecting…"),
    "lvRemoteN": m116,
    "lvReset": MessageLookupByLibrary.simpleMessage("Reset"),
    "lvResetQ": MessageLookupByLibrary.simpleMessage(
      "Reset this item’s timer?",
    ),
    "lvResetSub": MessageLookupByLibrary.simpleMessage(
      "The time spent so far will be cleared.",
    ),
    "lvRetry": MessageLookupByLibrary.simpleMessage("Retry"),
    "lvRowSub": MessageLookupByLibrary.simpleMessage(
      "A point of order goes before the others",
    ),
    "lvRowTitle": MessageLookupByLibrary.simpleMessage("Request to Speak"),
    "lvRunning": MessageLookupByLibrary.simpleMessage("Running"),
    "lvSentWait": MessageLookupByLibrary.simpleMessage(
      "The chair gives the floor in turn.",
    ),
    "lvSet": MessageLookupByLibrary.simpleMessage("Set"),
    "lvSkip": MessageLookupByLibrary.simpleMessage("Skip"),
    "lvSkipS": MessageLookupByLibrary.simpleMessage(
      "Their turn is passed over and recorded as skipped.",
    ),
    "lvSpeaking": MessageLookupByLibrary.simpleMessage("Speaking"),
    "lvStart": MessageLookupByLibrary.simpleMessage("Start"),
    "lvSuspended": MessageLookupByLibrary.simpleMessage("Suspended"),
    "lvTitle": MessageLookupByLibrary.simpleMessage("Live Meeting"),
    "lvVote": MessageLookupByLibrary.simpleMessage("Vote"),
    "lvVoteOpened": MessageLookupByLibrary.simpleMessage("A vote was opened"),
    "lvWaiting": MessageLookupByLibrary.simpleMessage("Waiting"),
    "lvWithdraw": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "lvWithdrawFor": MessageLookupByLibrary.simpleMessage(
      "Withdraw Their Request",
    ),
    "lvWithdrawForS": MessageLookupByLibrary.simpleMessage(
      "As if they withdrew it themselves, for example when they leave.",
    ),
    "lvYou": MessageLookupByLibrary.simpleMessage("You"),
    "lvYourPlace": m117,
    "lvYourTurn": MessageLookupByLibrary.simpleMessage("You have the floor"),
    "lvYourTurnNext": m118,
    "lvYourTurnSub": MessageLookupByLibrary.simpleMessage(
      "Speak now. The chair sees your time.",
    ),
    "mail": MessageLookupByLibrary.simpleMessage("Mail"),
    "max": MessageLookupByLibrary.simpleMessage("Max"),
    "meeting": MessageLookupByLibrary.simpleMessage("Meeting"),
    "meetingModeHybrid": MessageLookupByLibrary.simpleMessage(
      "Hybrid (in person and online)",
    ),
    "meetingModeInPerson": MessageLookupByLibrary.simpleMessage("In person"),
    "meetingModeOnline": MessageLookupByLibrary.simpleMessage("Online"),
    "meetingRunningNow": MessageLookupByLibrary.simpleMessage(
      "The meeting is live now",
    ),
    "meetings": MessageLookupByLibrary.simpleMessage("Meetings"),
    "meetingsBehind": MessageLookupByLibrary.simpleMessage("Behind"),
    "meetingsCount": m119,
    "meetingsHeld": MessageLookupByLibrary.simpleMessage("Held"),
    "meetingsMinimum": MessageLookupByLibrary.simpleMessage("Yearly minimum"),
    "meetingsMissing": m120,
    "meetingsOnTrack": MessageLookupByLibrary.simpleMessage("On track"),
    "meetingsScheduledLabel": MessageLookupByLibrary.simpleMessage("Scheduled"),
    "meetingsShort": MessageLookupByLibrary.simpleMessage("Short"),
    "meetingsThisYear": MessageLookupByLibrary.simpleMessage(
      "Meetings this year",
    ),
    "member": MessageLookupByLibrary.simpleMessage("Member"),
    "members": MessageLookupByLibrary.simpleMessage("Members"),
    "membersAtLimit": m121,
    "membersAtRisk": MessageLookupByLibrary.simpleMessage("Members at risk"),
    "membersCount": m122,
    "middleName": MessageLookupByLibrary.simpleMessage("Middle Name"),
    "min": MessageLookupByLibrary.simpleMessage("Min"),
    "minutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "minutesAnswerBy": m123,
    "minutesAnswersClosed": MessageLookupByLibrary.simpleMessage(
      "The deadline for answering has passed.",
    ),
    "minutesApprovals": MessageLookupByLibrary.simpleMessage(
      "Members\' answers",
    ),
    "minutesApprovedDone": MessageLookupByLibrary.simpleMessage(
      "You approved the minutes",
    ),
    "minutesApprovedOf": m124,
    "minutesChairLast": MessageLookupByLibrary.simpleMessage(
      "The chair approves after the other members.",
    ),
    "minutesChairWaits": MessageLookupByLibrary.simpleMessage(
      "You can approve once the other members have answered. You can reject at any time.",
    ),
    "minutesConfirmed": MessageLookupByLibrary.simpleMessage("Confirmed"),
    "minutesRejectedCount": m125,
    "minutesRejectedDone": MessageLookupByLibrary.simpleMessage(
      "Your rejection was sent",
    ),
    "minutesUnderReview": MessageLookupByLibrary.simpleMessage("Under review"),
    "moreOptions": MessageLookupByLibrary.simpleMessage("More options"),
    "mtAbsent": MessageLookupByLibrary.simpleMessage("Absent"),
    "mtAgenda": MessageLookupByLibrary.simpleMessage("Agenda"),
    "mtAskExcused": MessageLookupByLibrary.simpleMessage("Ask to be excused"),
    "mtAttendance": MessageLookupByLibrary.simpleMessage("Attendance"),
    "mtAttended": MessageLookupByLibrary.simpleMessage("attended"),
    "mtAttendedL": MessageLookupByLibrary.simpleMessage("Attended"),
    "mtAttendees": MessageLookupByLibrary.simpleMessage("Attendees"),
    "mtCantAttend": MessageLookupByLibrary.simpleMessage("Can’t attend?"),
    "mtCheckIn": MessageLookupByLibrary.simpleMessage("Check In"),
    "mtCheckedIn": m126,
    "mtCheckedInL": MessageLookupByLibrary.simpleMessage("Checked in"),
    "mtComments": m127,
    "mtDecisions": MessageLookupByLibrary.simpleMessage("Decisions"),
    "mtDecisionsN": m128,
    "mtDiscussions": MessageLookupByLibrary.simpleMessage("Discussions"),
    "mtDownload": MessageLookupByLibrary.simpleMessage("Download"),
    "mtDurHm": m129,
    "mtEnds": MessageLookupByLibrary.simpleMessage("Ends"),
    "mtExcuseState": MessageLookupByLibrary.simpleMessage(
      "Your absence request",
    ),
    "mtExcused": MessageLookupByLibrary.simpleMessage("Excused"),
    "mtFiles": MessageLookupByLibrary.simpleMessage("Files"),
    "mtFirstUp": MessageLookupByLibrary.simpleMessage("First up"),
    "mtGuests": MessageLookupByLibrary.simpleMessage("Guests"),
    "mtHallQr": MessageLookupByLibrary.simpleMessage("Show Hall QR"),
    "mtHours": m130,
    "mtInHall": MessageLookupByLibrary.simpleMessage("In the hall"),
    "mtInvitedN": m131,
    "mtItems": m132,
    "mtJoinHost": MessageLookupByLibrary.simpleMessage("Join as Host"),
    "mtJoinOnline": MessageLookupByLibrary.simpleMessage("Join Online"),
    "mtLive": MessageLookupByLibrary.simpleMessage("Live now"),
    "mtLiveFor": MessageLookupByLibrary.simpleMessage("Running for"),
    "mtManage": MessageLookupByLibrary.simpleMessage("Manage"),
    "mtManageTab": MessageLookupByLibrary.simpleMessage("Manage"),
    "mtMembers": MessageLookupByLibrary.simpleMessage("Members"),
    "mtMins": m133,
    "mtMinutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "mtMode": MessageLookupByLibrary.simpleMessage("Mode"),
    "mtNeedsYou": MessageLookupByLibrary.simpleMessage("waiting for you"),
    "mtNoAgenda": MessageLookupByLibrary.simpleMessage("No agenda yet"),
    "mtNoAgendaSub": MessageLookupByLibrary.simpleMessage(
      "Items show here once the secretary adds them.",
    ),
    "mtNoDecisions": MessageLookupByLibrary.simpleMessage("No decisions yet"),
    "mtNoFiles": MessageLookupByLibrary.simpleMessage("No files yet"),
    "mtNoFilesSub": MessageLookupByLibrary.simpleMessage(
      "Meeting papers show here when they are shared.",
    ),
    "mtNoMinutes": MessageLookupByLibrary.simpleMessage(
      "The minutes are not ready yet",
    ),
    "mtNoPeople": MessageLookupByLibrary.simpleMessage("No attendees yet"),
    "mtNoPlace": MessageLookupByLibrary.simpleMessage("Not set yet"),
    "mtNoRequests": MessageLookupByLibrary.simpleMessage("Nothing needs you"),
    "mtNoRequestsSub": MessageLookupByLibrary.simpleMessage(
      "Requests for this meeting show here.",
    ),
    "mtNoVotes": MessageLookupByLibrary.simpleMessage(
      "No votes in this meeting",
    ),
    "mtNoVotesSub": MessageLookupByLibrary.simpleMessage(
      "Votes show here when the secretary adds them.",
    ),
    "mtNotPublished": MessageLookupByLibrary.simpleMessage("Not published"),
    "mtNotYet": MessageLookupByLibrary.simpleMessage("Not yet"),
    "mtNowOn": MessageLookupByLibrary.simpleMessage("Now"),
    "mtOnline": MessageLookupByLibrary.simpleMessage("Online"),
    "mtPeople": MessageLookupByLibrary.simpleMessage("People"),
    "mtPlace": MessageLookupByLibrary.simpleMessage("Place"),
    "mtPollClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "mtPollOpen": MessageLookupByLibrary.simpleMessage("Open now"),
    "mtPollPending": MessageLookupByLibrary.simpleMessage("Not open yet"),
    "mtPresent": MessageLookupByLibrary.simpleMessage("present"),
    "mtRequestsN": m134,
    "mtResults": MessageLookupByLibrary.simpleMessage("Results"),
    "mtReview": MessageLookupByLibrary.simpleMessage("Review"),
    "mtSections": MessageLookupByLibrary.simpleMessage("Meeting sections"),
    "mtSignMinutes": MessageLookupByLibrary.simpleMessage("Sign Minutes"),
    "mtStarts": MessageLookupByLibrary.simpleMessage("Starts"),
    "mtStartsIn": MessageLookupByLibrary.simpleMessage("Starts in"),
    "mtStatus": MessageLookupByLibrary.simpleMessage("Status"),
    "mtSuggested": MessageLookupByLibrary.simpleMessage("Suggested"),
    "mtToday": MessageLookupByLibrary.simpleMessage("Today"),
    "mtTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "mtUnitDay": m135,
    "mtUnitHour": m136,
    "mtUnitMin": m137,
    "mtView": MessageLookupByLibrary.simpleMessage("View"),
    "mtViewMinutes": MessageLookupByLibrary.simpleMessage("View Minutes"),
    "mtVoteNow": MessageLookupByLibrary.simpleMessage("Vote Now"),
    "mtVotes": MessageLookupByLibrary.simpleMessage("Votes"),
    "mtVotesNote": MessageLookupByLibrary.simpleMessage(
      "Each vote opens when the chair reaches its item. You will get a notice.",
    ),
    "mtYou": MessageLookupByLibrary.simpleMessage("You"),
    "mtYouVoted": m138,
    "muteMic": MessageLookupByLibrary.simpleMessage("Mute microphone"),
    "myAttendance": MessageLookupByLibrary.simpleMessage("My attendance"),
    "myComment": MessageLookupByLibrary.simpleMessage("My comment"),
    "myInfo": MessageLookupByLibrary.simpleMessage("My Info"),
    "myLocation": MessageLookupByLibrary.simpleMessage("My Location"),
    "myOrder": MessageLookupByLibrary.simpleMessage("My Orders"),
    "myOrders": MessageLookupByLibrary.simpleMessage("My Orders"),
    "myProposals": m139,
    "myTasks": MessageLookupByLibrary.simpleMessage("My tasks"),
    "name": MessageLookupByLibrary.simpleMessage("name"),
    "nameEmpty": MessageLookupByLibrary.simpleMessage("Name field is required"),
    "navCalendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "navCommittees": MessageLookupByLibrary.simpleMessage("My committees"),
    "navHome": MessageLookupByLibrary.simpleMessage("Home"),
    "navMain": MessageLookupByLibrary.simpleMessage("Main"),
    "navMyProfile": MessageLookupByLibrary.simpleMessage("My profile"),
    "navSettings": MessageLookupByLibrary.simpleMessage("Settings"),
    "need11": MessageLookupByLibrary.simpleMessage(
      "The Phone Number Is 11 Digits",
    ),
    "need8": MessageLookupByLibrary.simpleMessage(
      "The Password Is More Than 8 Letters And Numbers",
    ),
    "needLogin": MessageLookupByLibrary.simpleMessage(
      "Please Log In to continue ",
    ),
    "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
    "newPasswordTitle": MessageLookupByLibrary.simpleMessage("New password"),
    "new_arrival": MessageLookupByLibrary.simpleMessage("New Arrival"),
    "new_check_email": MessageLookupByLibrary.simpleMessage(
      "New Check Your Email For\nConfirmation Link",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "noAgendaYet": MessageLookupByLibrary.simpleMessage(
      "The agenda hasn\'t been added yet",
    ),
    "noAgendaYetDescription": MessageLookupByLibrary.simpleMessage(
      "Items will appear here once added, and you can comment on each one.",
    ),
    "noCirculations": MessageLookupByLibrary.simpleMessage(
      "No decisions by circulation",
    ),
    "noCirculationsDescription": MessageLookupByLibrary.simpleMessage(
      "Decisions the secretary sends for votes will appear here.",
    ),
    "noCommitteeDescription": MessageLookupByLibrary.simpleMessage(
      "No description is recorded for this committee.",
    ),
    "noCommitteeStatement": MessageLookupByLibrary.simpleMessage(
      "No statement is recorded for this committee.",
    ),
    "noCommitteesDescription": MessageLookupByLibrary.simpleMessage(
      "Your committees will appear here once you are added. Pull down to refresh.",
    ),
    "noComplianceRule": MessageLookupByLibrary.simpleMessage(
      "This committee has no attendance rule.",
    ),
    "noDeadline": MessageLookupByLibrary.simpleMessage("No deadline"),
    "noDelegationCandidates": MessageLookupByLibrary.simpleMessage(
      "There are no other members in this committee.",
    ),
    "noDelegations": MessageLookupByLibrary.simpleMessage("No delegations"),
    "noDelegationsDescription": MessageLookupByLibrary.simpleMessage(
      "Hand your role to another member for a period, for example before travelling.",
    ),
    "noDocumentsYet": MessageLookupByLibrary.simpleMessage("No documents yet"),
    "noDocumentsYetDescription": MessageLookupByLibrary.simpleMessage(
      "Committee documents will appear here once added.",
    ),
    "noGoalsYet": MessageLookupByLibrary.simpleMessage("No goals set yet"),
    "noGoalsYetDescription": MessageLookupByLibrary.simpleMessage(
      "Committee goals and tasks will appear here once added.",
    ),
    "noInternet": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection",
    ),
    "noMeetingsThisDay": MessageLookupByLibrary.simpleMessage(
      "No meetings on this day",
    ),
    "noMeetingsThisDayHint": MessageLookupByLibrary.simpleMessage(
      "Days with meetings are marked with a purple dot.",
    ),
    "noNotifications": MessageLookupByLibrary.simpleMessage("No notifications"),
    "noNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Notifications will appear here as they arrive. Pull down to refresh.",
    ),
    "noRecommendations": MessageLookupByLibrary.simpleMessage(
      "No recommendations",
    ),
    "noRecommendationsDescription": MessageLookupByLibrary.simpleMessage(
      "Recommendations raised to or from this committee will show here.",
    ),
    "noSubCommittees": MessageLookupByLibrary.simpleMessage(
      "This committee has no parent or sub-committees.",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("No tasks"),
    "noTasksForDecision": MessageLookupByLibrary.simpleMessage(
      "No tasks linked yet",
    ),
    "noVoters": MessageLookupByLibrary.simpleMessage("No one chose this"),
    "noVotesForMeeting": MessageLookupByLibrary.simpleMessage(
      "No votes for this meeting",
    ),
    "noVotesForMeetingDescription": MessageLookupByLibrary.simpleMessage(
      "Polls will appear here when opened, and their results once published.",
    ),
    "noVotesPending": MessageLookupByLibrary.simpleMessage(
      "No votes awaiting you",
    ),
    "noWorkload": MessageLookupByLibrary.simpleMessage("No tasks yet"),
    "noWorkloadDescription": MessageLookupByLibrary.simpleMessage(
      "Published tasks assigned in this committee will show here.",
    ),
    "notACirculationVoter": MessageLookupByLibrary.simpleMessage(
      "You are not a voter on this decision.",
    ),
    "notAnsweredYet": MessageLookupByLibrary.simpleMessage("No answer yet"),
    "notConnected": MessageLookupByLibrary.simpleMessage("Not connected"),
    "notLoggedIn": MessageLookupByLibrary.simpleMessage(
      "You are not signed in",
    ),
    "notVotedYet": MessageLookupByLibrary.simpleMessage("Not voted"),
    "notVotedYetCount": m140,
    "notYet": MessageLookupByLibrary.simpleMessage("Not Yet"),
    "noteCannotHear": MessageLookupByLibrary.simpleMessage("I can\'t hear"),
    "noteCannotSee": MessageLookupByLibrary.simpleMessage(
      "I can\'t see the screen",
    ),
    "noteNeedHelp": MessageLookupByLibrary.simpleMessage("I need help"),
    "notification": MessageLookupByLibrary.simpleMessage("Notifications"),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "ntAllSeen": MessageLookupByLibrary.simpleMessage("All marked as seen"),
    "ntCaughtUp": MessageLookupByLibrary.simpleMessage("All caught up"),
    "ntEmptyS": MessageLookupByLibrary.simpleMessage(
      "Notifications will appear here as they arrive.",
    ),
    "ntLoadT": MessageLookupByLibrary.simpleMessage(
      "Checking for new notifications",
    ),
    "ntNew": MessageLookupByLibrary.simpleMessage("New"),
    "ntNewN": m141,
    "ntNothingNew": MessageLookupByLibrary.simpleMessage("Nothing new yet"),
    "ntNow": MessageLookupByLibrary.simpleMessage("now"),
    "ntPull": MessageLookupByLibrary.simpleMessage("Pull down to refresh"),
    "ntUpdating": MessageLookupByLibrary.simpleMessage("Updating…"),
    "ntWeekN": m142,
    "numberOfPeople": MessageLookupByLibrary.simpleMessage("Number of people"),
    "numberPhone": MessageLookupByLibrary.simpleMessage("Number Phone"),
    "offer": MessageLookupByLibrary.simpleMessage("Offer"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "onlineMeeting": MessageLookupByLibrary.simpleMessage("Online meeting"),
    "oops": MessageLookupByLibrary.simpleMessage("Oops!"),
    "openMinutes": MessageLookupByLibrary.simpleMessage("Open the minutes"),
    "or": MessageLookupByLibrary.simpleMessage("or"),
    "order_summary": MessageLookupByLibrary.simpleMessage("Order summary"),
    "other": MessageLookupByLibrary.simpleMessage("Other"),
    "otpSentTo": MessageLookupByLibrary.simpleMessage(
      "We sent the code by SMS to",
    ),
    "parentCommittee": MessageLookupByLibrary.simpleMessage("Parent committee"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordEmpty": MessageLookupByLibrary.simpleMessage(
      "Password field is required",
    ),
    "passwordNotMatch": MessageLookupByLibrary.simpleMessage(
      "Password does not match",
    ),
    "passwordReset": MessageLookupByLibrary.simpleMessage(
      "Your Password Has\nBeen Reset!",
    ),
    "paymentFailed": MessageLookupByLibrary.simpleMessage("Payment Failed"),
    "paymentMethod": MessageLookupByLibrary.simpleMessage("Payment Method"),
    "payment_summary": MessageLookupByLibrary.simpleMessage("Payment Summary"),
    "pending": MessageLookupByLibrary.simpleMessage("Pending"),
    "pendingCount": m143,
    "phoneCall": MessageLookupByLibrary.simpleMessage("Phone call"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phoneNumberCanNotBeChange": MessageLookupByLibrary.simpleMessage(
      "Phone number cannot be changed",
    ),
    "phoneNumberEmpty": MessageLookupByLibrary.simpleMessage(
      "Phone number field is required",
    ),
    "phoneSms": MessageLookupByLibrary.simpleMessage("Phone SMS"),
    "planned": MessageLookupByLibrary.simpleMessage("Planned"),
    "pleasCreateAccount": MessageLookupByLibrary.simpleMessage(
      "Please create an account",
    ),
    "pleasSetYourAddress": MessageLookupByLibrary.simpleMessage(
      "Pleas Set Your Address",
    ),
    "pointOfOrder": MessageLookupByLibrary.simpleMessage("Point of order"),
    "policy": MessageLookupByLibrary.simpleMessage(
      "Terms of Use and Privacy Policy",
    ),
    "policyJust": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "pollNotOpenYet": MessageLookupByLibrary.simpleMessage("Not open yet"),
    "pollOutcomePassed": MessageLookupByLibrary.simpleMessage("Passed"),
    "pollOutcomeRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "pollOutcomeTied": MessageLookupByLibrary.simpleMessage("Tied"),
    "polls": MessageLookupByLibrary.simpleMessage("Polls"),
    "postponed": MessageLookupByLibrary.simpleMessage("Postponed"),
    "poweredByCoretech": MessageLookupByLibrary.simpleMessage(
      "Powered by CORETECH",
    ),
    "preferences": MessageLookupByLibrary.simpleMessage("Preferences"),
    "price": MessageLookupByLibrary.simpleMessage("Price"),
    "processing": MessageLookupByLibrary.simpleMessage("Processing"),
    "product": MessageLookupByLibrary.simpleMessage("Product"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileImage": MessageLookupByLibrary.simpleMessage("Profile Image"),
    "proposalAccepted": MessageLookupByLibrary.simpleMessage(
      "The proposal was accepted",
    ),
    "proposalNoteHint": MessageLookupByLibrary.simpleMessage(
      "Background, why it matters…",
    ),
    "proposalNoteOptional": MessageLookupByLibrary.simpleMessage(
      "Details (optional)",
    ),
    "proposalRejected": MessageLookupByLibrary.simpleMessage(
      "The proposal was rejected",
    ),
    "proposalSent": MessageLookupByLibrary.simpleMessage(
      "Your proposal was sent",
    ),
    "proposalTitle": MessageLookupByLibrary.simpleMessage("Item title"),
    "proposalTitleHint": MessageLookupByLibrary.simpleMessage(
      "What should be discussed?",
    ),
    "proposeItem": MessageLookupByLibrary.simpleMessage("Propose an item"),
    "proposeItemHint": MessageLookupByLibrary.simpleMessage(
      "The secretary reviews it and may add it to the agenda.",
    ),
    "published": MessageLookupByLibrary.simpleMessage("Published"),
    "publishedResults": MessageLookupByLibrary.simpleMessage(
      "Published results",
    ),
    "quantity": MessageLookupByLibrary.simpleMessage("Quantity"),
    "quickMessage": MessageLookupByLibrary.simpleMessage(
      "Quick message to the host",
    ),
    "quorumChairRequired": MessageLookupByLibrary.simpleMessage(
      "The chair has to attend for the quorum to count.",
    ),
    "quorumChairRequiredYou": MessageLookupByLibrary.simpleMessage(
      "Your presence is required for quorum.",
    ),
    "quorumMet": m144,
    "quorumNotMet": m145,
    "quorumPresentOfRequired": m146,
    "quorumProxies": m147,
    "quorumRecordedAt": m148,
    "quorumRuleCount": m149,
    "quorumRulePercent": m150,
    "quorumSplit": m151,
    "quorumStatusMet": MessageLookupByLibrary.simpleMessage("Met"),
    "quorumStatusNotMet": MessageLookupByLibrary.simpleMessage("Not met"),
    "quorumTitle": MessageLookupByLibrary.simpleMessage("Quorum"),
    "raise": MessageLookupByLibrary.simpleMessage("Raise"),
    "raiseRecommendation": MessageLookupByLibrary.simpleMessage(
      "Raise a recommendation",
    ),
    "raisedBy": m152,
    "rated": MessageLookupByLibrary.simpleMessage("Rated"),
    "rdAnswerBy": m153,
    "rdAnswerSent": MessageLookupByLibrary.simpleMessage(
      "Your answer was sent",
    ),
    "rdAnsweredBy": m154,
    "rdAnswers": MessageLookupByLibrary.simpleMessage("Members\' answers"),
    "rdApprove": MessageLookupByLibrary.simpleMessage("Approve"),
    "rdApproveRecQ": MessageLookupByLibrary.simpleMessage(
      "Approve This Recommendation?",
    ),
    "rdApprovedOf": m155,
    "rdApprovedRec": MessageLookupByLibrary.simpleMessage("Approved"),
    "rdApprovedState": MessageLookupByLibrary.simpleMessage("Approved"),
    "rdApprovedW": MessageLookupByLibrary.simpleMessage("approved"),
    "rdCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "rdChairLast": MessageLookupByLibrary.simpleMessage(
      "The chair approves after the other members.",
    ),
    "rdChairWaits": MessageLookupByLibrary.simpleMessage(
      "You can approve once the other members have answered. You can reject at any time.",
    ),
    "rdClosed": MessageLookupByLibrary.simpleMessage(
      "The deadline for answering has passed.",
    ),
    "rdConfirmed": MessageLookupByLibrary.simpleMessage("Confirmed"),
    "rdConfirmedClosed": MessageLookupByLibrary.simpleMessage(
      "Confirmed. Answers are closed.",
    ),
    "rdDetailsHint": MessageLookupByLibrary.simpleMessage(
      "The parent committee sees the title and the details.",
    ),
    "rdDetailsL": MessageLookupByLibrary.simpleMessage("Details (optional)"),
    "rdEmptyS": MessageLookupByLibrary.simpleMessage(
      "Recommendations raised to or from this committee will show here.",
    ),
    "rdEmptyT": MessageLookupByLibrary.simpleMessage("No recommendations"),
    "rdFixWhat": MessageLookupByLibrary.simpleMessage(
      "What should be corrected?",
    ),
    "rdFromName": m156,
    "rdLeadsSee": MessageLookupByLibrary.simpleMessage(
      "The chair and the secretary see your reason.",
    ),
    "rdMinApproved": MessageLookupByLibrary.simpleMessage(
      "You approved the minutes",
    ),
    "rdMinRejected": MessageLookupByLibrary.simpleMessage(
      "Your rejection was sent",
    ),
    "rdMinutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "rdNoAnswer": MessageLookupByLibrary.simpleMessage("No answer yet"),
    "rdNoAnswerOther": MessageLookupByLibrary.simpleMessage("No answer yet"),
    "rdNoDecisions": MessageLookupByLibrary.simpleMessage("No decisions yet"),
    "rdNoDecisionsSub": MessageLookupByLibrary.simpleMessage(
      "Decisions taken in this meeting will show here.",
    ),
    "rdNoRaised": MessageLookupByLibrary.simpleMessage("Nothing raised yet"),
    "rdNoReceived": MessageLookupByLibrary.simpleMessage(
      "Nothing received yet",
    ),
    "rdNoTree": MessageLookupByLibrary.simpleMessage(
      "This committee has no parent or sub-committees.",
    ),
    "rdNoneYet": MessageLookupByLibrary.simpleMessage("No recommendations yet"),
    "rdNoteHint": MessageLookupByLibrary.simpleMessage(
      "The sub-committee sees your answer and this note.",
    ),
    "rdNoteL": MessageLookupByLibrary.simpleMessage(
      "A note for the sub-committee (optional)",
    ),
    "rdOpenMin": MessageLookupByLibrary.simpleMessage("Open the minutes"),
    "rdParentL": MessageLookupByLibrary.simpleMessage("Parent committee"),
    "rdPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "rdPendingN": m157,
    "rdRaise": MessageLookupByLibrary.simpleMessage("Raise a Recommendation"),
    "rdRaiseGo": MessageLookupByLibrary.simpleMessage("Raise"),
    "rdRaisedBy": m158,
    "rdRaisedDone": MessageLookupByLibrary.simpleMessage(
      "The recommendation was raised",
    ),
    "rdRaisedTab": MessageLookupByLibrary.simpleMessage("Raised by Us"),
    "rdRecWithdrawn": MessageLookupByLibrary.simpleMessage(
      "The recommendation was withdrawn",
    ),
    "rdReceived": MessageLookupByLibrary.simpleMessage("Received"),
    "rdRecs": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "rdReject": MessageLookupByLibrary.simpleMessage("Reject"),
    "rdRejectMinQ": MessageLookupByLibrary.simpleMessage("Reject the Minutes?"),
    "rdRejectRecQ": MessageLookupByLibrary.simpleMessage(
      "Reject This Recommendation?",
    ),
    "rdRejectedN": m159,
    "rdRejectedRec": MessageLookupByLibrary.simpleMessage("Rejected"),
    "rdRejectedState": MessageLookupByLibrary.simpleMessage("Rejected"),
    "rdReservationsN": m160,
    "rdReserve": MessageLookupByLibrary.simpleMessage("Reserve"),
    "rdReserveQ": MessageLookupByLibrary.simpleMessage(
      "Reserve on This Decision?",
    ),
    "rdReserveWhy": MessageLookupByLibrary.simpleMessage("Why do you reserve?"),
    "rdReserved": MessageLookupByLibrary.simpleMessage(
      "Your reservation was recorded",
    ),
    "rdSubsL": m161,
    "rdThisOne": MessageLookupByLibrary.simpleMessage("This committee"),
    "rdTitleL": MessageLookupByLibrary.simpleMessage("Title"),
    "rdToAnswerN": m162,
    "rdToName": m163,
    "rdTotalN": m164,
    "rdUnderReview": MessageLookupByLibrary.simpleMessage("Under Review"),
    "rdUnpublished": MessageLookupByLibrary.simpleMessage("Unpublished"),
    "rdWaitParent": MessageLookupByLibrary.simpleMessage(
      "Waiting for the parent committee",
    ),
    "rdWhoRes": MessageLookupByLibrary.simpleMessage("Who reserved and why"),
    "rdWithdraw": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "rdWithdrawQ": MessageLookupByLibrary.simpleMessage(
      "Withdraw your reservation?",
    ),
    "rdWithdrawRecQ": MessageLookupByLibrary.simpleMessage(
      "Withdraw this recommendation?",
    ),
    "rdWithdrawRecS": MessageLookupByLibrary.simpleMessage(
      "The parent committee will no longer see it.",
    ),
    "rdWithdrawn": MessageLookupByLibrary.simpleMessage(
      "Your reservation was withdrawn",
    ),
    "rdWithdrawnRec": MessageLookupByLibrary.simpleMessage("Withdrawn"),
    "rdYouApproved": MessageLookupByLibrary.simpleMessage("You approved"),
    "rdYouRejected": MessageLookupByLibrary.simpleMessage("You rejected"),
    "rdYourAnswer": MessageLookupByLibrary.simpleMessage("Your answer"),
    "rdYourReason": m165,
    "rdYourRes": MessageLookupByLibrary.simpleMessage("Your reservation"),
    "rePassword": MessageLookupByLibrary.simpleMessage("Confirm Password"),
    "readOnly": MessageLookupByLibrary.simpleMessage("Read only"),
    "ready": MessageLookupByLibrary.simpleMessage("Ready"),
    "readyToDeliver": MessageLookupByLibrary.simpleMessage("Ready To Deliver"),
    "reasonOptional": MessageLookupByLibrary.simpleMessage("Reason (optional)"),
    "receiverPhone": MessageLookupByLibrary.simpleMessage("receiverPhone"),
    "recommendationApproved": MessageLookupByLibrary.simpleMessage("Approved"),
    "recommendationBodyHint": MessageLookupByLibrary.simpleMessage(
      "Details (optional)",
    ),
    "recommendationPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "recommendationRaised": MessageLookupByLibrary.simpleMessage(
      "The recommendation was raised",
    ),
    "recommendationRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "recommendationTitleHint": MessageLookupByLibrary.simpleMessage("Title"),
    "recommendationWithdrawn": MessageLookupByLibrary.simpleMessage(
      "Withdrawn",
    ),
    "recommendations": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "recommendationsReceived": MessageLookupByLibrary.simpleMessage(
      "From sub-committees",
    ),
    "recommendationsSent": MessageLookupByLibrary.simpleMessage(
      "Raised by this committee",
    ),
    "recommendationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sub-committees",
    ),
    "region": MessageLookupByLibrary.simpleMessage("Region"),
    "registeredBefore": MessageLookupByLibrary.simpleMessage(
      "Registered Before",
    ),
    "registered_before": MessageLookupByLibrary.simpleMessage(
      "Registered Before",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Reject"),
    "rejectAbsenceTitle": MessageLookupByLibrary.simpleMessage(
      "Reject this absence request?",
    ),
    "rejectMinutesHint": MessageLookupByLibrary.simpleMessage(
      "What should be corrected?",
    ),
    "rejectMinutesTitle": MessageLookupByLibrary.simpleMessage(
      "Reject the minutes?",
    ),
    "rejectProposalHint": MessageLookupByLibrary.simpleMessage(
      "Tell the member why",
    ),
    "rejectProposalTitle": MessageLookupByLibrary.simpleMessage(
      "Reject this proposal?",
    ),
    "rejectRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "Reject this recommendation?",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "rejectedState": MessageLookupByLibrary.simpleMessage("Rejected"),
    "rejectionReason": MessageLookupByLibrary.simpleMessage("Reason"),
    "related_products": MessageLookupByLibrary.simpleMessage(
      "Related Products",
    ),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Remember Me"),
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "Remember Password",
    ),
    "removeAttachment": MessageLookupByLibrary.simpleMessage("Remove the file"),
    "reportGeneratedAt": m166,
    "reportUnavailable": MessageLookupByLibrary.simpleMessage(
      "The report isn\'t available",
    ),
    "requestAbsence": MessageLookupByLibrary.simpleMessage(
      "Requests for absence",
    ),
    "requestAbsenceAction": MessageLookupByLibrary.simpleMessage(
      "Request absence",
    ),
    "requestAbsenceHint": MessageLookupByLibrary.simpleMessage(
      "Why can\'t you attend?",
    ),
    "requestAbsenceTitle": MessageLookupByLibrary.simpleMessage(
      "Request absence",
    ),
    "requestSent": MessageLookupByLibrary.simpleMessage(
      "Request sent to the host",
    ),
    "requestService": MessageLookupByLibrary.simpleMessage("Request a service"),
    "requestServiceHint": MessageLookupByLibrary.simpleMessage(
      "Facilities will confirm or reply here.",
    ),
    "requestToSpeak": MessageLookupByLibrary.simpleMessage("Request to speak"),
    "resend": MessageLookupByLibrary.simpleMessage("Resend"),
    "resendCode": MessageLookupByLibrary.simpleMessage("Resend code"),
    "reservationSent": MessageLookupByLibrary.simpleMessage(
      "Your reservation was recorded",
    ),
    "reservationWithdrawn": MessageLookupByLibrary.simpleMessage(
      "Your reservation was withdrawn",
    ),
    "reservationsCount": m167,
    "reserveHint": MessageLookupByLibrary.simpleMessage("Why do you reserve?"),
    "reserveOnDecision": MessageLookupByLibrary.simpleMessage("Reserve"),
    "reserveTitle": MessageLookupByLibrary.simpleMessage(
      "Reserve on this decision?",
    ),
    "reset_password": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "respondedBy": m168,
    "responseNoteHint": MessageLookupByLibrary.simpleMessage(
      "A note for the sub-committee (optional)",
    ),
    "responseSent": MessageLookupByLibrary.simpleMessage(
      "Your answer was sent",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Try again"),
    "returned": MessageLookupByLibrary.simpleMessage("Returned"),
    "reviewOrder": MessageLookupByLibrary.simpleMessage("Review Order"),
    "reviewProposals": MessageLookupByLibrary.simpleMessage(
      "Members\' proposals",
    ),
    "reviewProposalsHint": MessageLookupByLibrary.simpleMessage(
      "Reject with a reason, or accept once the item is on the agenda.",
    ),
    "reviews": MessageLookupByLibrary.simpleMessage("Reviews"),
    "revokeDelegation": MessageLookupByLibrary.simpleMessage("Revoke"),
    "revokeDelegationFromMe": m169,
    "revokeDelegationTitle": MessageLookupByLibrary.simpleMessage(
      "Revoke this delegation?",
    ),
    "revokeDelegationToMe": MessageLookupByLibrary.simpleMessage(
      "You will stop acting in this role right away.",
    ),
    "rpApprovedCirc": MessageLookupByLibrary.simpleMessage(
      "Approved by circulation",
    ),
    "rpAtRisk": MessageLookupByLibrary.simpleMessage("At risk"),
    "rpAtRiskN": m170,
    "rpAttendance": MessageLookupByLibrary.simpleMessage("Attendance"),
    "rpCarriedOut": MessageLookupByLibrary.simpleMessage("Carried out"),
    "rpCircsTab": MessageLookupByLibrary.simpleMessage("Circulations"),
    "rpDecisionsTab": MessageLookupByLibrary.simpleMessage("Decisions"),
    "rpDoneYear": MessageLookupByLibrary.simpleMessage("Done this year"),
    "rpDueWeek": MessageLookupByLibrary.simpleMessage("Due this week"),
    "rpHeldN": m171,
    "rpMeetingsHeld": MessageLookupByLibrary.simpleMessage("Meetings held"),
    "rpMeetingsInsights": MessageLookupByLibrary.simpleMessage(
      "Meetings, decisions and tasks",
    ),
    "rpMeetingsTab": MessageLookupByLibrary.simpleMessage("Meetings"),
    "rpNextYear": MessageLookupByLibrary.simpleMessage("Next year"),
    "rpNoCircs": MessageLookupByLibrary.simpleMessage(
      "No decisions by circulation this year",
    ),
    "rpNoDecisions": MessageLookupByLibrary.simpleMessage(
      "No decisions this year",
    ),
    "rpNoMeetings": MessageLookupByLibrary.simpleMessage(
      "No meetings this year",
    ),
    "rpNoTasksMember": MessageLookupByLibrary.simpleMessage("No open tasks"),
    "rpNoneAtRisk": MessageLookupByLibrary.simpleMessage(
      "No one is near the absence limit",
    ),
    "rpOpenTasks": MessageLookupByLibrary.simpleMessage("Open tasks"),
    "rpOpenTasksN": m172,
    "rpOverdueDecisions": MessageLookupByLibrary.simpleMessage(
      "Overdue decisions",
    ),
    "rpOverdueDue": m173,
    "rpOverdueTasks": MessageLookupByLibrary.simpleMessage("Overdue tasks"),
    "rpPerMember": MessageLookupByLibrary.simpleMessage("Tasks per member"),
    "rpPrevYear": MessageLookupByLibrary.simpleMessage("Previous year"),
    "rpSections": MessageLookupByLibrary.simpleMessage("Report sections"),
    "rpTasksOverdueTail": m174,
    "rpTasksSub": m175,
    "rpThisWeek": MessageLookupByLibrary.simpleMessage("This week"),
    "rpVsMinimum": m176,
    "rpYear": MessageLookupByLibrary.simpleMessage("Year"),
    "rpYourAttendance": MessageLookupByLibrary.simpleMessage(
      "Your attendance this year",
    ),
    "rpYourTasks": MessageLookupByLibrary.simpleMessage(
      "Your tasks in this committee",
    ),
    "running": MessageLookupByLibrary.simpleMessage("Running"),
    "saveChange": MessageLookupByLibrary.simpleMessage("save change"),
    "save_for_later": MessageLookupByLibrary.simpleMessage("Save For Later?"),
    "scheduled": MessageLookupByLibrary.simpleMessage("Scheduled"),
    "scopeDecisions": MessageLookupByLibrary.simpleMessage("Decisions"),
    "scopeMeetings": MessageLookupByLibrary.simpleMessage("Meetings"),
    "scopeMembers": MessageLookupByLibrary.simpleMessage("Members"),
    "scopeMinutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "scopeReports": MessageLookupByLibrary.simpleMessage("Reports"),
    "scopeRules": MessageLookupByLibrary.simpleMessage("Rules"),
    "scopeTasks": MessageLookupByLibrary.simpleMessage("Tasks"),
    "screenShareNotSupported": MessageLookupByLibrary.simpleMessage(
      "Screen sharing isn\'t supported on mobile web",
    ),
    "screenSharingText": MessageLookupByLibrary.simpleMessage(
      "MMS is sharing the screen.",
    ),
    "screenSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Screen sharing",
    ),
    "searchResult": MessageLookupByLibrary.simpleMessage("Search Result"),
    "search_In_All": MessageLookupByLibrary.simpleMessage("Search In All"),
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "secretary": MessageLookupByLibrary.simpleMessage("Secretary"),
    "see_all": MessageLookupByLibrary.simpleMessage("See All"),
    "selectAll": MessageLookupByLibrary.simpleMessage("Select all"),
    "selectFromMap": MessageLookupByLibrary.simpleMessage("From Map"),
    "selectGovernor": MessageLookupByLibrary.simpleMessage("Select Governor"),
    "sendProposal": MessageLookupByLibrary.simpleMessage("Send proposal"),
    "sendRequest": MessageLookupByLibrary.simpleMessage("Send request"),
    "sendSuggestion": MessageLookupByLibrary.simpleMessage("Send suggestion"),
    "serverError": MessageLookupByLibrary.simpleMessage("Server error"),
    "serviceCancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "serviceConfirmed": MessageLookupByLibrary.simpleMessage("Confirmed"),
    "serviceDelivered": MessageLookupByLibrary.simpleMessage("Delivered"),
    "serviceDetailsHint": MessageLookupByLibrary.simpleMessage(
      "What do you need?",
    ),
    "serviceEquipment": MessageLookupByLibrary.simpleMessage("Equipment"),
    "serviceHospitality": MessageLookupByLibrary.simpleMessage("Hospitality"),
    "serviceOther": MessageLookupByLibrary.simpleMessage("Other"),
    "serviceRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "serviceRequested": MessageLookupByLibrary.simpleMessage(
      "The request was sent",
    ),
    "serviceRequestedState": MessageLookupByLibrary.simpleMessage("Requested"),
    "setReview": MessageLookupByLibrary.simpleMessage(
      "Please Send Your Rating For The Product",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "sgnIn": MessageLookupByLibrary.simpleMessage("Sign In."),
    "share": MessageLookupByLibrary.simpleMessage("Share"),
    "shareScreen": MessageLookupByLibrary.simpleMessage("Share screen"),
    "shipping": MessageLookupByLibrary.simpleMessage("Shipping"),
    "showLess": MessageLookupByLibrary.simpleMessage("Show less"),
    "showMore": MessageLookupByLibrary.simpleMessage("Show more"),
    "showPassword": MessageLookupByLibrary.simpleMessage("Show"),
    "showSubItems": m177,
    "siCodeSub": MessageLookupByLibrary.simpleMessage(
      "We sent a 6-digit code by SMS to",
    ),
    "siCodeTitle": MessageLookupByLibrary.simpleMessage("Enter the code"),
    "siDoneSub": MessageLookupByLibrary.simpleMessage(
      "Sign in with your new password.",
    ),
    "siDoneTitle": MessageLookupByLibrary.simpleMessage("Password changed"),
    "siEmail": MessageLookupByLibrary.simpleMessage("Work email"),
    "siEmailHint": MessageLookupByLibrary.simpleMessage("name@company.com"),
    "siFailed": MessageLookupByLibrary.simpleMessage(
      "Wrong email or password.",
    ),
    "siForgot": MessageLookupByLibrary.simpleMessage("Forgot password?"),
    "siHelp": MessageLookupByLibrary.simpleMessage(
      "Trouble signing in? Ask your committee secretary.",
    ),
    "siHero": MessageLookupByLibrary.simpleMessage(
      "Every meeting, vote and decision in one place.",
    ),
    "siHidePassword": MessageLookupByLibrary.simpleMessage("Hide password"),
    "siNewAgain": MessageLookupByLibrary.simpleMessage("Type it again"),
    "siNewLabel": MessageLookupByLibrary.simpleMessage("New password"),
    "siNewSub": MessageLookupByLibrary.simpleMessage(
      "Pick a password you haven’t used here before.",
    ),
    "siNewTitle": MessageLookupByLibrary.simpleMessage("Set a new password"),
    "siPassword": MessageLookupByLibrary.simpleMessage("Password"),
    "siPasswordHint": MessageLookupByLibrary.simpleMessage("Your password"),
    "siPhone": MessageLookupByLibrary.simpleMessage("Phone number"),
    "siPointMeeting": MessageLookupByLibrary.simpleMessage(
      "See your next meeting and check in",
    ),
    "siPointMinutes": MessageLookupByLibrary.simpleMessage(
      "Approve minutes from anywhere",
    ),
    "siPointVote": MessageLookupByLibrary.simpleMessage(
      "Vote in the room or by circulation",
    ),
    "siProduct": MessageLookupByLibrary.simpleMessage(
      "Meeting Management System",
    ),
    "siResend": MessageLookupByLibrary.simpleMessage("Resend code"),
    "siResendIn": MessageLookupByLibrary.simpleMessage("Resend code in"),
    "siResetSub": MessageLookupByLibrary.simpleMessage(
      "Enter your phone number. We’ll send you a 6-digit code by SMS.",
    ),
    "siResetTitle": MessageLookupByLibrary.simpleMessage("Reset your password"),
    "siRuleLength": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters",
    ),
    "siRuleLower": MessageLookupByLibrary.simpleMessage("A small letter"),
    "siRuleNumber": MessageLookupByLibrary.simpleMessage("A number"),
    "siRuleSymbol": MessageLookupByLibrary.simpleMessage(
      "A symbol, like ! or #",
    ),
    "siRuleUpper": MessageLookupByLibrary.simpleMessage("A capital letter"),
    "siSave": MessageLookupByLibrary.simpleMessage("Save password"),
    "siSendCode": MessageLookupByLibrary.simpleMessage("Send code"),
    "siShowPassword": MessageLookupByLibrary.simpleMessage("Show password"),
    "siSub": MessageLookupByLibrary.simpleMessage(
      "Use your work email and password.",
    ),
    "siTitle": MessageLookupByLibrary.simpleMessage("Sign in"),
    "siToSignIn": MessageLookupByLibrary.simpleMessage("Go to sign in"),
    "siVerify": MessageLookupByLibrary.simpleMessage("Verify"),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "يجب عليك إضافة بياناتك الخاصة لتسهيل التواصل معك",
    ),
    "signInWithSocial": MessageLookupByLibrary.simpleMessage(
      "Sign In With Social Networks:",
    ),
    "signInWithSocialNetworks": MessageLookupByLibrary.simpleMessage(
      "Sign In With Social Networks",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "sizes": MessageLookupByLibrary.simpleMessage("Sizes"),
    "stCallSupport": MessageLookupByLibrary.simpleMessage("Call support"),
    "stDarkMode": MessageLookupByLibrary.simpleMessage("Dark mode"),
    "stDarkOff": MessageLookupByLibrary.simpleMessage("Light colours"),
    "stDarkOn": MessageLookupByLibrary.simpleMessage(
      "Dark colours, easier at night",
    ),
    "stLangArSub": MessageLookupByLibrary.simpleMessage(
      "Arabic · right to left",
    ),
    "stLangEnSub": MessageLookupByLibrary.simpleMessage("Left to right"),
    "stLangSub": MessageLookupByLibrary.simpleMessage(
      "Choose the app language",
    ),
    "stLightMode": MessageLookupByLibrary.simpleMessage("Light mode"),
    "stNotSaved": MessageLookupByLibrary.simpleMessage("Not saved"),
    "stOneChange": MessageLookupByLibrary.simpleMessage("1 change"),
    "stPhotoSaved": MessageLookupByLibrary.simpleMessage("Photo updated"),
    "stPoweredBy": MessageLookupByLibrary.simpleMessage("Powered by"),
    "stPushOff": MessageLookupByLibrary.simpleMessage(
      "Off · no push alerts on your phone",
    ),
    "stPushOn": MessageLookupByLibrary.simpleMessage(
      "Push alerts for every update",
    ),
    "stSave": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "stSaveFail": MessageLookupByLibrary.simpleMessage(
      "Could not save the change. Try again.",
    ),
    "stSaved": MessageLookupByLibrary.simpleMessage("Changes saved"),
    "stSavingPhoto": MessageLookupByLibrary.simpleMessage("Saving your photo…"),
    "stVersion": m178,
    "startDate": MessageLookupByLibrary.simpleMessage("Start date"),
    "startedAt": MessageLookupByLibrary.simpleMessage("Started at"),
    "statement": MessageLookupByLibrary.simpleMessage("Statement"),
    "statusClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "statusOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "statusPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "stopShare": MessageLookupByLibrary.simpleMessage("Stop sharing"),
    "subCategories": MessageLookupByLibrary.simpleMessage("Sub Categories"),
    "subCommitteesCount": m179,
    "subTitleDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Delete all your data ",
    ),
    "subTitleNotification": MessageLookupByLibrary.simpleMessage(
      "All Notifications",
    ),
    "subTitlePassword": MessageLookupByLibrary.simpleMessage(
      "To change password",
    ),
    "subTitlePolicy": MessageLookupByLibrary.simpleMessage(
      "Privacy policy and conditions ",
    ),
    "subTitleSupport": MessageLookupByLibrary.simpleMessage("Our support "),
    "submitVote": MessageLookupByLibrary.simpleMessage("Submit vote"),
    "subtotal": MessageLookupByLibrary.simpleMessage("Subtotal"),
    "successfully": MessageLookupByLibrary.simpleMessage("Successfully."),
    "suggested": MessageLookupByLibrary.simpleMessage("Suggested"),
    "suggestedFor": MessageLookupByLibrary.simpleMessage("Suggested guest for"),
    "suggestedGuest": MessageLookupByLibrary.simpleMessage("Suggested Guest"),
    "suggestedGuests": MessageLookupByLibrary.simpleMessage("Suggested Guests"),
    "suggestingGuest": MessageLookupByLibrary.simpleMessage("Suggesting Guest"),
    "summaries": MessageLookupByLibrary.simpleMessage("Summaries"),
    "support": MessageLookupByLibrary.simpleMessage("Support"),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspended"),
    "tallySoFar": MessageLookupByLibrary.simpleMessage("Tally so far"),
    "taskCancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "taskCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "taskInProgress": MessageLookupByLibrary.simpleMessage("In progress"),
    "taskOnHold": MessageLookupByLibrary.simpleMessage("On hold"),
    "tasks": MessageLookupByLibrary.simpleMessage("tasks"),
    "tasksCount": m180,
    "tasksDoneOf": m181,
    "tasksOf": m182,
    "tbAccount": MessageLookupByLibrary.simpleMessage("Account"),
    "tbCollapse": MessageLookupByLibrary.simpleMessage("Collapse menu"),
    "tbCommittees": MessageLookupByLibrary.simpleMessage("Committees"),
    "tbExpand": MessageLookupByLibrary.simpleMessage("Expand menu"),
    "tbMain": MessageLookupByLibrary.simpleMessage("Main"),
    "tbMyWork": MessageLookupByLibrary.simpleMessage("My Work"),
    "tbProduct": MessageLookupByLibrary.simpleMessage(
      "Meeting Management System",
    ),
    "teachingStaff": MessageLookupByLibrary.simpleMessage("Teaching staff"),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Terms And Conditions",
    ),
    "themeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "themeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("System"),
    "themeSystemNote": MessageLookupByLibrary.simpleMessage(
      "Matches your device setting.",
    ),
    "toCommittee": m183,
    "toLabel": MessageLookupByLibrary.simpleMessage("To"),
    "today": MessageLookupByLibrary.simpleMessage("Today"),
    "trackingOrder": MessageLookupByLibrary.simpleMessage("Tracking Order"),
    "unFollow": MessageLookupByLibrary.simpleMessage("Un Follow"),
    "unmuteMic": MessageLookupByLibrary.simpleMessage("Unmute microphone"),
    "unpublished": MessageLookupByLibrary.simpleMessage("UnPublished"),
    "update": MessageLookupByLibrary.simpleMessage("update"),
    "useCurrentLocation": MessageLookupByLibrary.simpleMessage(
      "Use Current Location",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("Username"),
    "verify": MessageLookupByLibrary.simpleMessage("verify"),
    "version": MessageLookupByLibrary.simpleMessage("Version"),
    "viewProfile": MessageLookupByLibrary.simpleMessage("View profile"),
    "vote": MessageLookupByLibrary.simpleMessage("Vote"),
    "voteReason": MessageLookupByLibrary.simpleMessage("Reason"),
    "voteReasonHint": MessageLookupByLibrary.simpleMessage(
      "Why do you object or abstain?",
    ),
    "voteRecorded": MessageLookupByLibrary.simpleMessage(
      "Your vote is recorded",
    ),
    "voteUnit": MessageLookupByLibrary.simpleMessage("votes"),
    "voters": MessageLookupByLibrary.simpleMessage("Voters"),
    "votes": MessageLookupByLibrary.simpleMessage("Votes"),
    "votesCount": m184,
    "votesPending": m185,
    "votesTitle": MessageLookupByLibrary.simpleMessage("Votes"),
    "votingEnded": MessageLookupByLibrary.simpleMessage("Voting ended"),
    "vtAwaiting": MessageLookupByLibrary.simpleMessage("Awaiting You"),
    "vtByChair": MessageLookupByLibrary.simpleMessage("Decided by the Chair"),
    "vtClosed": MessageLookupByLibrary.simpleMessage("Closed"),
    "vtDraft": MessageLookupByLibrary.simpleMessage("Draft"),
    "vtDraftNote": MessageLookupByLibrary.simpleMessage(
      "Members can\'t see this yet. It shows to them once it is opened.",
    ),
    "vtEditHint": MessageLookupByLibrary.simpleMessage(
      "Choose another option to change your vote while it is open.",
    ),
    "vtEditVote": MessageLookupByLibrary.simpleMessage("Edit Vote"),
    "vtEmptyS": MessageLookupByLibrary.simpleMessage(
      "Polls will appear here when opened, and their results once published.",
    ),
    "vtEmptyT": MessageLookupByLibrary.simpleMessage(
      "No votes for this meeting",
    ),
    "vtEnded": MessageLookupByLibrary.simpleMessage("Voting ended"),
    "vtLive": MessageLookupByLibrary.simpleMessage("Live"),
    "vtNoPolls": MessageLookupByLibrary.simpleMessage("No polls yet"),
    "vtNoPollsSub": MessageLookupByLibrary.simpleMessage(
      "Polls show here once the chair opens them.",
    ),
    "vtNoResults": MessageLookupByLibrary.simpleMessage("No results yet"),
    "vtNoResultsSub": MessageLookupByLibrary.simpleMessage(
      "Results show here once they are published.",
    ),
    "vtNoVoters": MessageLookupByLibrary.simpleMessage("No one chose this"),
    "vtNotYet": MessageLookupByLibrary.simpleMessage("Not open yet"),
    "vtOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "vtOpenedAt": m186,
    "vtPassed": MessageLookupByLibrary.simpleMessage("Passed"),
    "vtPolls": MessageLookupByLibrary.simpleMessage("Polls"),
    "vtPublished": MessageLookupByLibrary.simpleMessage("Published Results"),
    "vtPublishedKick": MessageLookupByLibrary.simpleMessage("Published result"),
    "vtReason": MessageLookupByLibrary.simpleMessage("Reason"),
    "vtReasonHint": MessageLookupByLibrary.simpleMessage(
      "Why do you object or abstain?",
    ),
    "vtRecorded": MessageLookupByLibrary.simpleMessage("Your vote is recorded"),
    "vtRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "vtResults": MessageLookupByLibrary.simpleMessage("Results"),
    "vtRetry": MessageLookupByLibrary.simpleMessage("Retry"),
    "vtSections": MessageLookupByLibrary.simpleMessage("Votes sections"),
    "vtTied": MessageLookupByLibrary.simpleMessage("Tied"),
    "vtTitle": MessageLookupByLibrary.simpleMessage("Votes and Polls"),
    "vtVote": MessageLookupByLibrary.simpleMessage("Vote"),
    "vtVoteUnit": MessageLookupByLibrary.simpleMessage("votes"),
    "vtVoted": MessageLookupByLibrary.simpleMessage("You Voted"),
    "vtVotedN": m187,
    "vtVotersLoadFail": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load the voters.",
    ),
    "vtWhoVoted": MessageLookupByLibrary.simpleMessage("Who Voted"),
    "vtYou": MessageLookupByLibrary.simpleMessage("You"),
    "vtYourVote": MessageLookupByLibrary.simpleMessage("Your Vote"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome Back!"),
    "whoVoted": MessageLookupByLibrary.simpleMessage("Who voted"),
    "wishList": MessageLookupByLibrary.simpleMessage("WishList"),
    "wishlist": MessageLookupByLibrary.simpleMessage("Wishlist"),
    "withdraw": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "withdrawInterest": MessageLookupByLibrary.simpleMessage(
      "Withdraw disclosure",
    ),
    "withdrawInterestDescription": MessageLookupByLibrary.simpleMessage(
      "You will count again in this item\'s quorum and voting.",
    ),
    "withdrawInterestTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw your disclosure?",
    ),
    "withdrawProposal": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "withdrawProposalTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw this proposal?",
    ),
    "withdrawRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw this recommendation?",
    ),
    "withdrawReservation": MessageLookupByLibrary.simpleMessage("Withdraw"),
    "withdrawReservationTitle": MessageLookupByLibrary.simpleMessage(
      "Withdraw your reservation?",
    ),
    "withdrawSuggestionConfirm": MessageLookupByLibrary.simpleMessage(
      "Withdraw this guest suggestion?",
    ),
    "workload": MessageLookupByLibrary.simpleMessage("Workload"),
    "workloadDoneCount": m188,
    "workloadDueSoonCount": m189,
    "workloadOpen": MessageLookupByLibrary.simpleMessage("Open"),
    "workloadOpenCount": m190,
    "workloadOverdue": MessageLookupByLibrary.simpleMessage("Overdue"),
    "workloadOverdueCount": m191,
    "workloadSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tasks per member",
    ),
    "workloadUnassigned": MessageLookupByLibrary.simpleMessage("Unassigned"),
    "workloadUnavailable": MessageLookupByLibrary.simpleMessage(
      "The workload isn\'t available",
    ),
    "writeYourComment": MessageLookupByLibrary.simpleMessage(
      "Write your comment here…",
    ),
    "wrongEmail": MessageLookupByLibrary.simpleMessage("Invalid email"),
    "wrongPhone": MessageLookupByLibrary.simpleMessage("Invalid phone number"),
    "yesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "you": MessageLookupByLibrary.simpleMessage("You"),
    "youApproved": MessageLookupByLibrary.simpleMessage("You approved"),
    "youRejected": MessageLookupByLibrary.simpleMessage("You rejected"),
    "youVotedCanChange": m192,
    "yourAbsenceRequest": MessageLookupByLibrary.simpleMessage(
      "Your absence request",
    ),
    "yourAddress": MessageLookupByLibrary.simpleMessage("Your Address"),
    "yourAnswer": MessageLookupByLibrary.simpleMessage("Your answer"),
    "yourComment": MessageLookupByLibrary.simpleMessage("Your comment"),
    "yourConnectionHasBeenSuspendedByTheAdminButYou":
        MessageLookupByLibrary.simpleMessage(
          "Your connection has been suspended by the admin, but you are still connected. Please wait until you are allowed to resume.",
        ),
    "yourEmail": MessageLookupByLibrary.simpleMessage("Your Email"),
    "yourLocation": MessageLookupByLibrary.simpleMessage("Your Location"),
    "yourMembership": MessageLookupByLibrary.simpleMessage("Your membership"),
    "yourName": MessageLookupByLibrary.simpleMessage("Your Name"),
    "yourOrder": MessageLookupByLibrary.simpleMessage("Your Order"),
    "yourPhone": MessageLookupByLibrary.simpleMessage("Your Phone"),
    "yourReservation": MessageLookupByLibrary.simpleMessage("Your reservation"),
    "yourVote": MessageLookupByLibrary.simpleMessage("Your vote"),
    "yourVoteIs": m193,
  };
}
