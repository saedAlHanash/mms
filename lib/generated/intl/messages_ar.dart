// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(count) => "${count} غياب";

  static String m1(count) => "${count} متتالية";

  static String m2(role) => "أنت تعمل بصفة ${role}";

  static String m3(role, date) => "أنت تعمل بصفة ${role} حتى ${date}";

  static String m4(attended, invited) => "حضر ${attended} من ${invited}";

  static String m5(n) => "${n} ث";

  static String m6(n) => "الخطوة ${n} من 3";

  static String m7(time) => "اليوم الساعة ${time}";

  static String m8(version) => "الإصدار ${version}";

  static String m9(day) => "${day} · اليوم";

  static String m10(day) => "لا اجتماعات يوم ${day}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'بعد دقيقة', two: 'بعد دقيقتين', few: 'بعد ${count} دقائق', other: 'بعد ${count} دقيقة')}";

  static String m12(date) => "الاجتماع القادم · ${date}";

  static String m13(month) => "فتح ${month}";

  static String m14(count) =>
      "${Intl.plural(count, zero: 'لا لجان بعد', one: 'اجتماعات لجنتك', two: 'الاجتماعات في لجنتيك', few: 'الاجتماعات في لجانك الـ${count}', other: 'الاجتماعات في لجانك الـ${count}')}";

  static String m15(seconds) => "رمز جديد خلال ${seconds} ث";

  static String m16(count) => "الأصوات (${count})";

  static String m17(count) => "${count} بانتظار صوتك";

  static String m18(name) => "${name} · الاجتماعات";

  static String m19(day) => "${day}، فيه اجتماعات";

  static String m20(count) =>
      "${Intl.plural(count, one: 'اجتماع واحد', two: 'اجتماعان', few: '${count} اجتماعات', other: '${count} اجتماعاً')}";

  static String m21(count) =>
      "${Intl.plural(count, zero: 'اختر لجنة', one: 'عرض لجنة واحدة', two: 'عرض لجنتين', few: 'عرض ${count} لجان', other: 'عرض ${count} لجنة')}";

  static String m22(days, hours) => "يُغلق خلال ${days} يوم و${hours} ساعة";

  static String m23(hours, minutes) =>
      "يُغلق خلال ${hours} ساعة و${minutes} دقيقة";

  static String m24(minutes) => "يُغلق خلال ${minutes} دقيقة";

  static String m25(name) => "برئاسة ${name}";

  static String m26(date, time) => "${date}، ${time}";

  static String m27(count) =>
      "${Intl.plural(count, one: 'تفويض نشط واحد', two: 'تفويضان نشطان', few: '${count} تفويضات نشطة', other: '${count} تفويضاً نشطاً')}";

  static String m28(name, role) => "سينوب ${name} عنك بصفة ${role}";

  static String m29(name) =>
      "يستطيع ${name} التصرف نيابة عنك في هذه المجالات خلال هذه الفترة.";

  static String m30(role) => "شخص ينوب عنك بصفة ${role} أثناء غيابك.";

  static String m31(count) => "المستندات · ${count}";

  static String m32(date) => "تأسست في ${date}";

  static String m33(from, to) => "${from} ← ${to}";

  static String m34(count) => "الأهداف · ${count}";

  static String m35(count) =>
      "${Intl.plural(count, zero: 'لا أعضاء', one: 'عضو واحد', two: 'عضوان', few: '${count} أعضاء', other: '${count} عضواً')}";

  static String m36(when) => "القادم: ${when}";

  static String m37(count) =>
      "${Intl.plural(count, one: 'أنت عضو في لجنة واحدة', two: 'أنت عضو في لجنتين', few: 'أنت عضو في ${count} لجان', other: 'أنت عضو في ${count} لجنة')}";

  static String m38(count) =>
      "${Intl.plural(count, zero: 'لا مهام مفتوحة', one: 'مهمة مفتوحة واحدة', two: 'مهمتان مفتوحتان', few: '${count} مهام مفتوحة', other: '${count} مهمة مفتوحة')}";

  static String m39(time) => "اليوم، ${time}";

  static String m40(came, count) =>
      "حضورك هذا العام: ${came} من ${count} اجتماعات";

  static String m41(attended, held) => "حضرت ${attended} من ${held}";

  static String m42(date) => "تأسست ${date}";

  static String m43(count) =>
      "${Intl.plural(count, zero: 'لا مهام بعد', one: 'مهمة واحدة', two: 'مهمتان', few: '${count} مهام', other: '${count} مهمة')}";

  static String m44(pct) => "مضى ${pct}% من المدة";

  static String m45(count) =>
      "${Intl.plural(count, zero: 'بلا قادة', one: 'قائد واحد', two: 'قائدان', few: '${count} قادة', other: '${count} قائداً')}";

  static String m46(leads, members) => "${leads} و${members}";

  static String m47(year) => "اجتماعات ${year}";

  static String m48(count) =>
      "${Intl.plural(count, zero: 'لا اجتماعات هذا الشهر', one: 'اجتماع واحد هذا الشهر', two: 'اجتماعان هذا الشهر', few: '${count} اجتماعات هذا الشهر', other: '${count} اجتماعاً هذا الشهر')}";

  static String m49(date) => "القادم ${date}";

  static String m50(time) => "القادم اليوم ${time}";

  static String m51(query) => "لا أحد يطابق «${query}».";

  static String m52(date) => "أُغلق ${date}";

  static String m53(date) => "يغلق ${date}";

  static String m54(left) => "يغلق بعد ${left}";

  static String m55(d, h) => "${d} ي ${h} س";

  static String m56(date, time) => "${date}، ${time}";

  static String m57(h, m) => "${h} س ${m} د";

  static String m58(left) => "بقي ${left}";

  static String m59(m) => "${m} د";

  static String m60(date) => "انتهى الموعد ${date}";

  static String m61(pct) => "تحمل الموافقات ${pct} من أوزان التصويت";

  static String m62(choice) =>
      "صوّتّ: ${choice}. يمكنك تغييره حتى يغلق التصويت.";

  static String m63(count) =>
      "${Intl.plural(count, zero: 'لا لجان', one: 'لجنة واحدة', two: 'لجنتان', few: '${count} لجان', many: '${count} لجنة', other: '${count} لجنة')}";

  static String m64(a, b) => "وافق ${a} من ${b}";

  static String m65(n) => "${n} بانتظار صوتك";

  static String m66(outcome) => "أُغلق · ${outcome}";

  static String m67(n) => "عدد القرارات: ${n}";

  static String m68(time) => "موعد الإغلاق · ${time}";

  static String m69(d, h) => "${d} يوم و${h} ساعة";

  static String m70(h, m) => "${h} ساعة و${m} دقيقة";

  static String m71(m) => "${m} دقيقة";

  static String m72(count) => "${count} قرارات";

  static String m73(name) => "بتفويض من ${name}";

  static String m74(from, to) => "من ${from} إلى ${to}";

  static String m75(count) =>
      "${Intl.plural(count, zero: 'لا نقاشات', one: 'نقاش واحد', two: 'نقاشان', few: '${count} نقاشات', many: '${count} نقاشاً', other: '${count} نقاش')}";

  static String m76(count) =>
      "${Intl.plural(count, zero: 'لا وثائق', one: 'وثيقة واحدة', two: 'وثيقتان', few: '${count} وثائق', many: '${count} وثيقة', other: '${count} وثيقة')}";

  static String m77(date) => "تستحق في ${date}";

  static String m78(name, count) => "${name} × ${count}";

  static String m79(count) => "${count} بعذر";

  static String m80(name) => "من ${name}";

  static String m81(count) =>
      "${Intl.plural(count, zero: 'لا أهداف', one: 'هدف واحد', two: 'هدفان', few: '${count} أهداف', many: '${count} هدفاً', other: '${count} هدف')}";

  static String m82(count) => "إخفاء البنود الفرعية (${count})";

  static String m83(name) => "مساء الخير، ${name}";

  static String m84(name) => "مساء الخير، ${name}";

  static String m85(name) => "صباح الخير، ${name}";

  static String m86(count) =>
      "${Intl.plural(count, zero: 'لم تتم دعوة أحد بعد', one: 'مدعو واحد', two: 'مدعوان', few: '${count} مدعوين', other: '${count} مدعواً')}";

  static String m87(count) =>
      "${Intl.plural(count, zero: 'لا جدول أعمال بعد', one: 'بند واحد', two: 'بندان', few: '${count} بنود', other: '${count} بنداً')}";

  static String m88(n) =>
      "${Intl.plural(n, one: 'مباشر · دقيقة', two: 'مباشر · دقيقتان', few: 'مباشر · ${n} دقائق', other: 'مباشر · ${n} دقيقة')}";

  static String m89(count) => "بانتظارك · ${count}";

  static String m90(count) =>
      "${Intl.plural(count, zero: 'الإشعارات', one: 'الإشعارات، إشعار جديد', two: 'الإشعارات، إشعاران جديدان', few: 'الإشعارات، ${count} جديدة', other: 'الإشعارات، ${count} جديدة')}";

  static String m91(n) =>
      "${Intl.plural(n, one: 'يبدأ بعد ساعة', two: 'يبدأ بعد ساعتين', few: 'يبدأ بعد ${n} ساعات', other: 'يبدأ بعد ${n} ساعة')}";

  static String m92(n) =>
      "${Intl.plural(n, one: 'يبدأ بعد دقيقة', two: 'يبدأ بعد دقيقتين', few: 'يبدأ بعد ${n} دقائق', other: 'يبدأ بعد ${n} دقيقة')}";

  static String m93(date) => "قبل ${date}";

  static String m94(count) =>
      "${Intl.plural(count, one: 'تصويت واحد مفتوح', two: 'تصويتان مفتوحان', few: '${count} تصويتات مفتوحة', other: '${count} تصويتاً مفتوحاً')}";

  static String m95(name) => "أهلاً بك، ${name}";

  static String m96(date) => "تستحق في ${date}";

  static String m97(name) => "مساء الخير، ${name}";

  static String m98(name) => "مساء الخير، ${name}";

  static String m99(name) => "صباح الخير، ${name}";

  static String m100(year) => "الاجتماعات المنعقدة في ${year}";

  static String m101(held, total) => "${held} من ${total}";

  static String m102(count) =>
      "${Intl.plural(count, zero: 'اليوم', one: 'غداً', two: 'بعد يومين', few: 'بعد ${count} أيام', many: 'بعد ${count} يوماً', other: 'بعد ${count} يوم')}";

  static String m103(count) =>
      "${Intl.plural(count, zero: 'لا مدعوين بعد', one: 'مدعو واحد', two: 'مدعوان', few: '${count} مدعوين', many: '${count} مدعواً', other: '${count} مدعو')}";

  static String m104(count) =>
      "${Intl.plural(count, zero: 'لا بنود بعد', one: 'بند واحد', two: 'بندان', few: '${count} بنود', many: '${count} بنداً', other: '${count} بند')}";

  static String m105(n) => "${n} دقيقة";

  static String m106(count) =>
      "${Intl.plural(count, one: 'عضو واحد', two: 'عضوان', few: '${count} أعضاء', many: '${count} عضواً', other: '${count} عضو')}";

  static String m107(count) =>
      "${Intl.plural(count, one: 'تصويت مفتوح', two: 'تصويتان مفتوحان', few: '${count} تصويتات مفتوحة', many: '${count} تصويتاً مفتوحاً', other: '${count} تصويت مفتوح')}";

  static String m108(name) => "أهلاً بك، ${name}";

  static String m109(role) => "دورك: ${role}";

  static String m110(count) => "ضيافة لـ ${count} أشخاص";

  static String m111(title, status) => "«${title}»: ${status}";

  static String m112(count) => "${count} في القاعة";

  static String m113(count) =>
      "${Intl.plural(count, zero: 'لا بنود', one: 'بند واحد', two: 'بندان', few: '${count} بنود', many: '${count} بنداً', other: '${count} بند')}";

  static String m114(count) => "${count} د";

  static String m115(count) => "قائمة الانتظار (${count})";

  static String m116(time) => "وقت كل متحدث: ${time}";

  static String m117(place) => "ترتيبك ${place} في قائمة الانتظار";

  static String m118(time) => "${time} لكل متحدث";

  static String m119(name) => "يتحدث ${name} الآن ويبدأ مؤقّته.";

  static String m120(n) => "${n} في الاتصال";

  static String m121(n) => "${n} في القاعة";

  static String m122(time) => "متبقٍ من ${time}";

  static String m123(time) => "الآن ${time}";

  static String m124(n) => "${n} د";

  static String m125(time) => "من ${time}";

  static String m126(time) => "لكل متحدث: ${time}";

  static String m127(n) => "${n} حاضرون";

  static String m128(present, required) =>
      "النصاب مكتمل: ${present} من ${required}";

  static String m129(present, required) =>
      "النصاب غير مكتمل: ${present} من ${required}";

  static String m130(present, required) =>
      "${present} حاضرون من ${required} مطلوبين";

  static String m131(n) => "${n} عن بعد";

  static String m132(n) => "ترتيبك ${n} في قائمة الانتظار";

  static String m133(name) =>
      "تحدّث الآن. يرى الرئيس وقتك، والمتحدث التالي ${name}.";

  static String m134(count) =>
      "${Intl.plural(count, one: 'أنت وحدك في المكالمة', two: '2 في المكالمة', few: '${count} في المكالمة', other: '${count} في المكالمة')}";

  static String m135(index, total) => "البند ${index} من ${total}";

  static String m136(duration) => "مباشر · ${duration}";

  static String m137(place) =>
      "${Intl.plural(place, one: 'دورك التالي', two: 'دورك الثاني', few: 'ترتيبك ${place} في الدور', other: 'ترتيبك ${place} في الدور')}";

  static String m138(present, total) => "${present} حاضرون من ${total}";

  static String m139(count) => "بانتظار الكلمة · ${count}";

  static String m140(topic) => "فُتح تصويت الآن: ${topic}";

  static String m141(count) =>
      "${Intl.plural(count, zero: 'لا اجتماعات', one: 'اجتماع واحد', two: 'اجتماعان', few: '${count} اجتماعات', many: '${count} اجتماعاً', other: '${count} اجتماع')}";

  static String m142(count) => "يلزم ${count} اجتماعات أخرى لبلوغ الحد الأدنى";

  static String m143(count) => "${count} أعضاء تجاوزوا حد الغياب";

  static String m144(count) =>
      "${Intl.plural(count, zero: 'لا أعضاء', one: 'عضو واحد', two: 'عضوان', few: '${count} أعضاء', many: '${count} عضواً', other: '${count} عضو')}";

  static String m145(status) => "اعتذارك: ${status}";

  static String m146(name) => "سيصل اعتذارك إلى ${name}، رئيس اللجنة.";

  static String m147(n) => "جدول الأعمال · ${n}";

  static String m148(n) => "الأعمال · ${n}";

  static String m149(n, total) => "حضر ${n} من ${total}";

  static String m150(time) => "سُجّل حضورك · ${time}";

  static String m151(n) =>
      "${Intl.plural(n, one: 'تعليق واحد', two: 'تعليقان', few: '${n} تعليقات', other: '${n} تعليقاً')}";

  static String m152(h) =>
      "${Intl.plural(h, one: 'ساعة', two: 'ساعتان', few: '${h} ساعات', other: '${h} ساعة')}";

  static String m153(h, m) => "${h} س و${m} دقيقة";

  static String m154(m) => "${m} دقيقة";

  static String m155(duration) => "انتهى · ${duration}";

  static String m156(n) => "الملفات · ${n}";

  static String m157(n) => "البند ${n}";

  static String m158(n) => "${n} د";

  static String m159(n) => "الأعضاء · ${n}";

  static String m160(n) =>
      "${Intl.plural(n, one: 'يبدأ غداً', two: 'يبدأ بعد يومين', few: 'يبدأ بعد ${n} أيام', other: 'يبدأ بعد ${n} يوماً')}";

  static String m161(n) =>
      "${Intl.plural(n, one: 'يبدأ بعد ساعة', two: 'يبدأ بعد ساعتين', few: 'يبدأ بعد ${n} ساعات', other: 'يبدأ بعد ${n} ساعة')}";

  static String m162(n) =>
      "${Intl.plural(n, one: 'يبدأ بعد دقيقة', two: 'يبدأ بعد دقيقتين', few: 'يبدأ بعد ${n} دقائق', other: 'يبدأ بعد ${n} دقيقة')}";

  static String m163(n) =>
      "${Intl.plural(n, one: 'بند فرعي', two: 'بندان فرعيان', few: '${n} بنود فرعية', other: '${n} بنداً فرعياً')}";

  static String m164(date) => "الرد قبل ${date}";

  static String m165(approved, total) => "اعتمده ${approved} من ${total}";

  static String m166(count) => "${count} رفض";

  static String m167(time) => "سُجّل حضورك ${time}";

  static String m168(n) =>
      "${Intl.plural(n, one: 'تعليق واحد', two: 'تعليقان', few: '${n} تعليقات', other: '${n} تعليقًا')}";

  static String m169(n) =>
      "${Intl.plural(n, one: 'قرار واحد', two: 'قراران', few: '${n} قرارات', other: '${n} قرارًا')}";

  static String m170(h, m) => "${h} س ${m} د";

  static String m171(n) =>
      "${Intl.plural(n, one: 'ساعة', two: 'ساعتان', few: '${n} ساعات', other: '${n} ساعة')}";

  static String m172(n) => "${n} مدعوًّا";

  static String m173(n) =>
      "${Intl.plural(n, one: 'بند واحد', two: 'بندان', few: '${n} بنود', other: '${n} بندًا')}";

  static String m174(n) => "${n} د";

  static String m175(n) =>
      "${Intl.plural(n, zero: 'لا طلبات', one: 'طلب واحد', two: 'طلبان', few: '${n} طلبات', other: '${n} طلبًا')}";

  static String m176(n) =>
      "${Intl.plural(n, one: 'يوم', two: 'يوم', few: 'أيام', other: 'يومًا')}";

  static String m177(n) =>
      "${Intl.plural(n, one: 'ساعة', two: 'ساعة', few: 'ساعات', other: 'ساعة')}";

  static String m178(n) => "${Intl.plural(n, few: 'دقائق', other: 'دقيقة')}";

  static String m179(option) => "صوّتَّ: ${option}";

  static String m180(count) => "اقتراحاتي (${count})";

  static String m181(count) => "لم يصوّتوا بعد (${count})";

  static String m182(n) => "تحديثات جديدة: ${n}";

  static String m183(n) => "${n} هذا الأسبوع";

  static String m184(count) => "${count} بانتظار الرد";

  static String m185(v) => "MeetCore · Version ${v}";

  static String m186(present, required) =>
      "النصاب مكتمل: ${present} من ${required}";

  static String m187(present, required) =>
      "النصاب غير مكتمل: ${present} من ${required}";

  static String m188(present, required) =>
      "${present} حاضر من ${required} مطلوب";

  static String m189(count) => "منهم ${count} بالإنابة";

  static String m190(time) => "سُجّل عند بدء الاجتماع الساعة ${time}";

  static String m191(value) => "يتطلّب ${value} أعضاء";

  static String m192(value, base) => "يتطلّب ${value}% من ${base} أعضاء";

  static String m193(hall, remote) => "${hall} في القاعة · ${remote} عن بُعد";

  static String m194(name) => "رفعها ${name}";

  static String m195(a, n) => "وافق ${a} من ${n}";

  static String m196(date) => "عُقد في ${date}";

  static String m197(a, n) => "${a} من ${n}";

  static String m198(n) =>
      "${Intl.plural(n, one: 'تحفّظ واحد', two: 'تحفّظان', few: '${n} تحفّظات', many: '${n} تحفّظاً', other: '${n} تحفّظ')}";

  static String m199(type) => "${type} · اضغط للقراءة";

  static String m200(date) => "الرد قبل ${date}";

  static String m201(name) => "ردّ عليها ${name}";

  static String m202(a, n) => "اعتمده ${a} من ${n}";

  static String m203(name) => "من ${name}";

  static String m204(n) => "${n} بانتظار الرد";

  static String m205(name) => "رفعها ${name}";

  static String m206(n) => "${n} رفض";

  static String m207(n) => "${n} تحفظات";

  static String m208(n) => "اللجان الفرعية (${n})";

  static String m209(n) => "${n} بانتظار ردك";

  static String m210(name) => "إلى ${name}";

  static String m211(n) => "${n} توصيات";

  static String m212(reason) => "سببك: ${reason}";

  static String m213(date) => "أُعدّ في ${date}";

  static String m214(count) => "${count} تحفظات";

  static String m215(name) => "ردّ عليها ${name}";

  static String m216(name) => "سيتوقف ${name} عن التصرّف عنك فوراً.";

  static String m217(n) => "معرّضون للتجاوز: ${n}";

  static String m218(n) => "اجتماعات منعقدة: ${n}";

  static String m219(n) => "مهام مفتوحة: ${n}";

  static String m220(date) => "متأخرة · كانت تستحق في ${date}";

  static String m221(done, total, overdue) =>
      "أُنجزت ${done} من ${total} مهام · ${overdue} متأخرة";

  static String m222(open, overdue, soon) =>
      "${open} مفتوحة · ${overdue} متأخرة · ${soon} تستحق هذا الأسبوع";

  static String m223(held, min) => "${held} من ${min}";

  static String m224(name) => "ملاحظة إلى ${name} (اختياري)";

  static String m225(n) =>
      "${Intl.plural(n, one: 'غياب واحد', two: 'غيابان', few: '${n} غيابات', many: '${n} غياباً', other: '${n} غياب')}";

  static String m226(year) => "اجتماعات حضرتها في ${year}";

  static String m227(n) => "نُفّذ ${n}";

  static String m228(n) => "منجزة هذا العام: ${n}";

  static String m229(date) => "يستحق في ${date}";

  static String m230(n) => "اعتُمد ${n}";

  static String m231(n) => "عُقد ${n}";

  static String m232(n) => "${n} متتالية";

  static String m233(limit) => "حد الغياب: ${limit}";

  static String m234(year) => "اجتماعات ${year}";

  static String m235(n) => "الحد الأدنى ${n}";

  static String m236(n) => "يلزم ${n} بعد";

  static String m237(n) => "مهام مفتوحة بلا مسؤول: ${n}";

  static String m238(n) => "${n} متأخرة";

  static String m239(n) => "${n} في السنة";

  static String m240(n) =>
      "${Intl.plural(n, one: 'عضو واحد عند حد الغياب أو قربه.', two: 'عضوان عند حد الغياب أو قربه.', few: '${n} أعضاء عند حد الغياب أو قربه.', many: '${n} عضواً عند حد الغياب أو قربه.', other: '${n} عضو عند حد الغياب أو قربه.')}";

  static String m241(name, a, n) => "${name}: غياب عن ${a} من ${n} اجتماعات.";

  static String m242(n) => "${n} مجدولة";

  static String m243(n) => "${n} تستحق هذا الأسبوع";

  static String m244(date) => "كان مستحقاً في ${date}";

  static String m245(count) => "عرض البنود الفرعية (${count})";

  static String m246(version) => "الإصدار ${version}";

  static String m247(count) => "اللجان الفرعية (${count})";

  static String m248(count) =>
      "${Intl.plural(count, zero: 'لا مهام', one: 'مهمة واحدة', two: 'مهمتان', few: '${count} مهام', many: '${count} مهمة', other: '${count} مهمة')}";

  static String m249(done, total) => "أُنجزت ${done} من ${total} مهام";

  static String m250(name) => "مهام ${name}";

  static String m251(name) => "إلى ${name}";

  static String m252(name) => "${name} (أنت)";

  static String m253(count) =>
      "${Intl.plural(count, zero: 'لم يصوّت أحد بعد', one: 'صوّت شخص واحد', two: 'صوّت شخصان', few: 'صوّت ${count} أشخاص', other: 'صوّت ${count} شخصاً')}";

  static String m254(option) => "صوتك: ${option}";

  static String m255(voted, total) => "صوّت ${voted} من ${total}";

  static String m256(count) => "${count} بانتظار تصويتك";

  static String m257(time) => "فُتح الساعة ${time}";

  static String m258(n) => "صوّت ${n}";

  static String m259(count) => "${count} منجزة هذا العام";

  static String m260(count) => "${count} تستحق هذا الأسبوع";

  static String m261(count) => "${count} مفتوحة";

  static String m262(count) => "${count} متأخرة";

  static String m263(choice) => "صوّتَّ «${choice}». يمكنك تغييره حتى الإغلاق.";

  static String m264(choice) => "صوتك: ${choice}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("من نحن"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("معلومات عنا"),
    "absenceAccepted": MessageLookupByLibrary.simpleMessage("تم قبول الاعتذار"),
    "absenceAcceptedState": MessageLookupByLibrary.simpleMessage("معتذر"),
    "absenceExcusedHint": MessageLookupByLibrary.simpleMessage(
      "أنت معتذر عن هذا الاجتماع.",
    ),
    "absencePending": MessageLookupByLibrary.simpleMessage("بانتظار الرد"),
    "absenceRejected": MessageLookupByLibrary.simpleMessage("تم رفض الاعتذار"),
    "absenceRejectedHint": MessageLookupByLibrary.simpleMessage(
      "لم يقبل الرئيس طلبك.",
    ),
    "absenceRejectedState": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "absenceRequestSent": MessageLookupByLibrary.simpleMessage(
      "تم إرسال طلبك إلى الرئيس",
    ),
    "absenceRequests": MessageLookupByLibrary.simpleMessage("طلبات الاعتذار"),
    "absenceRequestsHint": MessageLookupByLibrary.simpleMessage(
      "الأعضاء الذين طلبوا الاعتذار عن هذا الاجتماع.",
    ),
    "absenceWaitingChair": MessageLookupByLibrary.simpleMessage(
      "بانتظار رد الرئيس.",
    ),
    "absencesCount": m0,
    "absencesInRow": m1,
    "acceptAbsence": MessageLookupByLibrary.simpleMessage("قبول"),
    "acceptAbsenceTitle": MessageLookupByLibrary.simpleMessage(
      "قبول طلب الاعتذار؟",
    ),
    "acceptNeedsAgendaItem": MessageLookupByLibrary.simpleMessage(
      "أضف البند إلى جدول الأعمال من الويب أولاً، ثم اقبل الاقتراح من هنا.",
    ),
    "acceptProposal": MessageLookupByLibrary.simpleMessage("قبول"),
    "acceptProposalHint": MessageLookupByLibrary.simpleMessage(
      "اختر البند الذي أضفته لهذا الاقتراح.",
    ),
    "acceptProposalTitle": MessageLookupByLibrary.simpleMessage(
      "ما البند المقابل في جدول الأعمال؟",
    ),
    "accountCreated": MessageLookupByLibrary.simpleMessage("تم إنشاء الحساب!"),
    "actingAs": m2,
    "actingAsUntil": m3,
    "addComment": MessageLookupByLibrary.simpleMessage("إضافة تعليق"),
    "addCorectData": MessageLookupByLibrary.simpleMessage(
      "يجب عليك إدخال بياناتك الصحيحة لتجنب المشاكل والأخطاء",
    ),
    "addDelegation": MessageLookupByLibrary.simpleMessage("إضافة تفويض"),
    "addDelegationHint": MessageLookupByLibrary.simpleMessage(
      "تبقى صفتك لك خلال الفترة، ويتصرّف العضو عنك في المجالات التي تختارها فقط.",
    ),
    "addGuest": MessageLookupByLibrary.simpleMessage("إضافة ضيف"),
    "addGuestHint": MessageLookupByLibrary.simpleMessage(
      "كل الحقول مطلوبة. يظهر الضيف ضمن «ضيوف مقترحون» بعد الإرسال.",
    ),
    "addReview": MessageLookupByLibrary.simpleMessage("إضافة تقييم"),
    "add_to_cart": MessageLookupByLibrary.simpleMessage("أضف للسلة"),
    "additional_service": MessageLookupByLibrary.simpleMessage("خدمة إضافية"),
    "agendaItem": MessageLookupByLibrary.simpleMessage("بند جدول الأعمال"),
    "agendaProposals": MessageLookupByLibrary.simpleMessage("اقتراح بنود"),
    "agendaProposalsClosed": MessageLookupByLibrary.simpleMessage(
      "المقترحات مغلقة لهذا الاجتماع.",
    ),
    "agendaProposalsHint": MessageLookupByLibrary.simpleMessage(
      "اقترح بنداً قبل نشر جدول الأعمال.",
    ),
    "agendaRequestAccepted": MessageLookupByLibrary.simpleMessage("مقبول"),
    "agendaRequestClosed": MessageLookupByLibrary.simpleMessage("مغلق"),
    "agendaRequestPending": MessageLookupByLibrary.simpleMessage(
      "بانتظار الرد",
    ),
    "agendaRequestRejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "agendaStatusActive": MessageLookupByLibrary.simpleMessage("جارٍ الآن"),
    "agendaStatusConcluded": MessageLookupByLibrary.simpleMessage("منتهٍ"),
    "agendaStatusDelayed": MessageLookupByLibrary.simpleMessage("مؤجّل"),
    "agendaStatusPending": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "agendas": MessageLookupByLibrary.simpleMessage("جداول الأعمال"),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "allMembers": MessageLookupByLibrary.simpleMessage("كل الأعضاء"),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "هل لديك حساب بالفعل؟",
    ),
    "appearance": MessageLookupByLibrary.simpleMessage("المظهر"),
    "apply": MessageLookupByLibrary.simpleMessage("تطبيق"),
    "apply_filters": MessageLookupByLibrary.simpleMessage("تطبيق الفلاتر"),
    "approvalNeedsHalf": MessageLookupByLibrary.simpleMessage(
      "يُعتمد القرار عندما تتجاوز الموافقات نصف أوزان جميع المصوّتين. الامتناع وعدم التصويت يُحتسبان ضده.",
    ),
    "approvalWeight": MessageLookupByLibrary.simpleMessage("نسبة الموافقة"),
    "approve": MessageLookupByLibrary.simpleMessage("اعتماد"),
    "approveRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "اعتماد هذه التوصية؟",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("تمت الموافقة"),
    "approvedState": MessageLookupByLibrary.simpleMessage("معتمد"),
    "ar": MessageLookupByLibrary.simpleMessage("عربي"),
    "archived": MessageLookupByLibrary.simpleMessage("مؤرشف"),
    "at": MessageLookupByLibrary.simpleMessage("عند"),
    "attachFileOptional": MessageLookupByLibrary.simpleMessage(
      "إرفاق ملف (اختياري)",
    ),
    "attachment": MessageLookupByLibrary.simpleMessage("المرفق"),
    "attachmentLimit": MessageLookupByLibrary.simpleMessage("حتى 10 ميغابايت"),
    "attachmentTooLarge": MessageLookupByLibrary.simpleMessage(
      "حجم الملف أكبر من 10 ميغابايت.",
    ),
    "attendanceCompliance": MessageLookupByLibrary.simpleMessage(
      "الالتزام بالحضور",
    ),
    "attendanceNotRecorded": MessageLookupByLibrary.simpleMessage(
      "لم يُسجَّل الحضور",
    ),
    "attendanceRate": MessageLookupByLibrary.simpleMessage("نسبة الحضور"),
    "attendanceRecorded": MessageLookupByLibrary.simpleMessage("سُجّل الحضور"),
    "attendanceSubtitleLead": MessageLookupByLibrary.simpleMessage(
      "اجتماعات هذا العام والأعضاء المعرّضون للتجاوز",
    ),
    "attendanceSubtitleMember": MessageLookupByLibrary.simpleMessage(
      "حضورك هذا العام",
    ),
    "attendanceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الالتزام بالحضور غير متاح",
    ),
    "attendedOf": m4,
    "attendees": MessageLookupByLibrary.simpleMessage("الحضور"),
    "attendeesAndGuests": MessageLookupByLibrary.simpleMessage(
      "الحضور والضيوف",
    ),
    "auFeatLang": MessageLookupByLibrary.simpleMessage("عربي وإنجليزي"),
    "auFeatLive": MessageLookupByLibrary.simpleMessage("اجتماعات مباشرة"),
    "auFeatSecure": MessageLookupByLibrary.simpleMessage("آمن من الأساس"),
    "auHeadSub": MessageLookupByLibrary.simpleMessage(
      "سجّل حضورك، وتابع جدول الأعمال مباشرة، وصوّت، ووقّع المحضر من جهازك اللوحي أو هاتفك.",
    ),
    "auHeadline": MessageLookupByLibrary.simpleMessage(
      "كل لجنة واجتماع وتصويت في مكان واحد",
    ),
    "auKicker": MessageLookupByLibrary.simpleMessage("اجتماعات مباشرة وآمنة"),
    "auLive": MessageLookupByLibrary.simpleMessage("الاجتماع المباشر"),
    "auReports": MessageLookupByLibrary.simpleMessage("التقارير"),
    "auSecureSignIn": MessageLookupByLibrary.simpleMessage("دخول آمن"),
    "authAlmost": MessageLookupByLibrary.simpleMessage("اقتربت"),
    "authBackToSignIn": MessageLookupByLibrary.simpleMessage(
      "العودة لتسجيل الدخول",
    ),
    "authChange": MessageLookupByLibrary.simpleMessage("تغيير"),
    "authChangeLanguage": MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
    "authChangePassword": MessageLookupByLibrary.simpleMessage(
      "تغيير كلمة المرور",
    ),
    "authCodeLabel": MessageLookupByLibrary.simpleMessage(
      "الرمز المكوّن من 6 أرقام",
    ),
    "authCodeResent": MessageLookupByLibrary.simpleMessage("أُعيد إرسال الرمز"),
    "authConfirmBar": MessageLookupByLibrary.simpleMessage("تأكيد الحساب"),
    "authConfirmPass": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "authDoneBody": MessageLookupByLibrary.simpleMessage(
      "كل شيء جاهز، وحسابك آمن.",
    ),
    "authDoneConfirmed": MessageLookupByLibrary.simpleMessage(
      "تم تأكيد الحساب",
    ),
    "authDoneSaved": MessageLookupByLibrary.simpleMessage(
      "حُفظت كلمة المرور الجديدة",
    ),
    "authDoneTitle": MessageLookupByLibrary.simpleMessage(
      "تم تغيير كلمة المرور",
    ),
    "authEnterCode": MessageLookupByLibrary.simpleMessage("أدخل الرمز"),
    "authEnterCodeBody": MessageLookupByLibrary.simpleMessage(
      "أرسلنا رمزاً من 6 أرقام برسالة نصية إلى هذا الرقم.",
    ),
    "authErrBody": MessageLookupByLibrary.simpleMessage(
      "اسم المستخدم أو كلمة المرور غير صحيحة.",
    ),
    "authErrTitle": MessageLookupByLibrary.simpleMessage("تعذّر تسجيل الدخول"),
    "authFair": MessageLookupByLibrary.simpleMessage("متوسطة"),
    "authForgotBar": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور"),
    "authHidePassword": MessageLookupByLibrary.simpleMessage(
      "إخفاء كلمة المرور",
    ),
    "authHow1": MessageLookupByLibrary.simpleMessage("أدخل رقم هاتفك"),
    "authHow1Sub": MessageLookupByLibrary.simpleMessage(
      "الرقم المسجّل في حسابك",
    ),
    "authHow2": MessageLookupByLibrary.simpleMessage("اكتب الرمز الذي نرسله"),
    "authHow2Sub": MessageLookupByLibrary.simpleMessage(
      "6 أرقام تصلك برسالة نصية",
    ),
    "authHow3": MessageLookupByLibrary.simpleMessage("اختر كلمة مرور جديدة"),
    "authHow3Sub": MessageLookupByLibrary.simpleMessage("ثم سجّل الدخول بها"),
    "authHowTitle": MessageLookupByLibrary.simpleMessage("كيف تعمل الاستعادة"),
    "authMatch": MessageLookupByLibrary.simpleMessage("كلمتا المرور متطابقتان"),
    "authNewPass": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "authNewPassBody": MessageLookupByLibrary.simpleMessage(
      "يجب أن تحقق كل الشروط أدناه.",
    ),
    "authNewPassTitle": MessageLookupByLibrary.simpleMessage(
      "أنشئ كلمة مرور جديدة",
    ),
    "authNoCode": MessageLookupByLibrary.simpleMessage("لم يصلك الرمز؟"),
    "authNotYou": MessageLookupByLibrary.simpleMessage(
      "لم تقم بهذا التغيير؟ تواصل مع أمين سر لجنتك.",
    ),
    "authNothingToPaste": MessageLookupByLibrary.simpleMessage(
      "لا يوجد رمز للصق",
    ),
    "authOtherLanguage": MessageLookupByLibrary.simpleMessage("English"),
    "authPassHint": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور تميّز بين الأحرف الكبيرة والصغيرة.",
    ),
    "authPaste": MessageLookupByLibrary.simpleMessage("لصق"),
    "authPhoneHint": MessageLookupByLibrary.simpleMessage(
      "الرقم المسجّل في حسابك.",
    ),
    "authRecoverBody": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم هاتفك المسجّل، وسنرسل لك رمزاً من 6 أرقام.",
    ),
    "authRecoverTitle": MessageLookupByLibrary.simpleMessage(
      "استعادة كلمة المرور",
    ),
    "authResendIn": MessageLookupByLibrary.simpleMessage("إعادة الإرسال بعد"),
    "authResetBar": MessageLookupByLibrary.simpleMessage(
      "إعادة تعيين كلمة المرور",
    ),
    "authRule8": MessageLookupByLibrary.simpleMessage("8 أحرف أو أكثر"),
    "authRuleDigit": MessageLookupByLibrary.simpleMessage("رقم 0–9"),
    "authRuleLower": MessageLookupByLibrary.simpleMessage("حرف صغير a–z"),
    "authRuleSymbol": MessageLookupByLibrary.simpleMessage("رمز مثل ! @ #"),
    "authRuleUpper": MessageLookupByLibrary.simpleMessage("حرف كبير A–Z"),
    "authSecondsShort": m5,
    "authSecure": MessageLookupByLibrary.simpleMessage("دخول آمن"),
    "authSecureLine": MessageLookupByLibrary.simpleMessage(
      "دخول آمن من CoreTech-MENA",
    ),
    "authSendCode": MessageLookupByLibrary.simpleMessage("إرسال الرمز"),
    "authShowPassword": MessageLookupByLibrary.simpleMessage(
      "إظهار كلمة المرور",
    ),
    "authSignIn": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "authSignInNow": MessageLookupByLibrary.simpleMessage("تسجيل الدخول الآن"),
    "authSignInSub": MessageLookupByLibrary.simpleMessage(
      "أدخل بيانات حسابك للمتابعة.",
    ),
    "authStepCode": MessageLookupByLibrary.simpleMessage("الرمز"),
    "authStepOf": m6,
    "authStepPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "authStepPhone": MessageLookupByLibrary.simpleMessage("الهاتف"),
    "authStrength": MessageLookupByLibrary.simpleMessage("قوة كلمة المرور"),
    "authStrong": MessageLookupByLibrary.simpleMessage("قوية"),
    "authTagline": MessageLookupByLibrary.simpleMessage(
      "اللجان والاجتماعات والقرارات في مكان واحد",
    ),
    "authTakingYou": MessageLookupByLibrary.simpleMessage(
      "سننقلك إلى تسجيل الدخول",
    ),
    "authTip1": MessageLookupByLibrary.simpleMessage(
      "تأكد أن الرقم أعلاه هو رقمك.",
    ),
    "authTip2": MessageLookupByLibrary.simpleMessage(
      "قد يستغرق وصول الرسالة حتى دقيقة.",
    ),
    "authTip3": MessageLookupByLibrary.simpleMessage(
      "إن لم يصل، اطلب من أمين السر تحديث رقمك.",
    ),
    "authTodayAt": m7,
    "authVerifiedBody": MessageLookupByLibrary.simpleMessage(
      "حسابك جاهز. سجّل الدخول للمتابعة.",
    ),
    "authVerifiedTitle": MessageLookupByLibrary.simpleMessage(
      "تم تأكيد الحساب",
    ),
    "authVerify": MessageLookupByLibrary.simpleMessage("تحقق"),
    "authVersion": m8,
    "authWeak": MessageLookupByLibrary.simpleMessage("ضعيفة"),
    "authWelcome": MessageLookupByLibrary.simpleMessage("أهلاً بعودتك"),
    "authWelcomeSub": MessageLookupByLibrary.simpleMessage(
      "لجانك واجتماعاتك وتصويتاتك جاهزة متى شئت.",
    ),
    "authYourAccount": MessageLookupByLibrary.simpleMessage("حسابك"),
    "awaitingYourVote": MessageLookupByLibrary.simpleMessage("بانتظار صوتك"),
    "back": MessageLookupByLibrary.simpleMessage("عودة"),
    "backToLogin": MessageLookupByLibrary.simpleMessage("العودة لتسجيل الدخول"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("البيانات الأساسية"),
    "birthday": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "build": MessageLookupByLibrary.simpleMessage("رقم الإصدار"),
    "buildNumber": MessageLookupByLibrary.simpleMessage("رقم الإصدار"),
    "calChooseMonth": MessageLookupByLibrary.simpleMessage("اختر شهراً"),
    "calChooseMonthSub": MessageLookupByLibrary.simpleMessage(
      "اختر شهراً أو غيّر السنة",
    ),
    "calCommitteeTitle": MessageLookupByLibrary.simpleMessage(
      "اجتماعات اللجنة",
    ),
    "calDayToday": m9,
    "calEmptyDay": m10,
    "calEmptyHint": MessageLookupByLibrary.simpleMessage(
      "الأيام التي تحتها نقطة فيها اجتماعات، اختر أحدها لعرضها.",
    ),
    "calFilterBy": MessageLookupByLibrary.simpleMessage("عرض اجتماعات"),
    "calGoTo": MessageLookupByLibrary.simpleMessage("الانتقال إلى تاريخ"),
    "calInMinutes": m11,
    "calLegendMeeting": MessageLookupByLibrary.simpleMessage("اجتماع"),
    "calLegendWeekend": MessageLookupByLibrary.simpleMessage("عطلة"),
    "calLiveNow": MessageLookupByLibrary.simpleMessage("مباشر الآن"),
    "calMinutesPublished": MessageLookupByLibrary.simpleMessage("المحضر منشور"),
    "calNextMeeting": MessageLookupByLibrary.simpleMessage("الاجتماع القادم"),
    "calNextMonth": MessageLookupByLibrary.simpleMessage("الشهر التالي"),
    "calNextOn": m12,
    "calNoUpcoming": MessageLookupByLibrary.simpleMessage(
      "لا توجد اجتماعات قادمة.",
    ),
    "calOpenMonth": m13,
    "calPrevMonth": MessageLookupByLibrary.simpleMessage("الشهر السابق"),
    "calShowDay": MessageLookupByLibrary.simpleMessage("عرض اليوم"),
    "calSub": m14,
    "calTomorrow": MessageLookupByLibrary.simpleMessage("غداً"),
    "cameraOff": MessageLookupByLibrary.simpleMessage("إيقاف الكاميرا"),
    "cameraOn": MessageLookupByLibrary.simpleMessage("تشغيل الكاميرا"),
    "cameraPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "اسمح بالوصول إلى الكاميرا من الإعدادات للمسح، أو أدخل الرمز في الأسفل.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "الكاميرا غير متاحة. أدخل الرمز في الأسفل.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "cancelRequest": MessageLookupByLibrary.simpleMessage("إلغاء الطلب"),
    "cancelServiceTitle": MessageLookupByLibrary.simpleMessage(
      "إلغاء هذا الطلب؟",
    ),
    "canceled": MessageLookupByLibrary.simpleMessage("ملغي"),
    "cantAttend": MessageLookupByLibrary.simpleMessage("لن تتمكن من الحضور؟"),
    "cantAttendHint": MessageLookupByLibrary.simpleMessage(
      "اطلب من الرئيس إعفاءك من هذا الاجتماع.",
    ),
    "card_name": MessageLookupByLibrary.simpleMessage("اسم البطاقة"),
    "card_number": MessageLookupByLibrary.simpleMessage("رقم البطاقة"),
    "cart": MessageLookupByLibrary.simpleMessage("السلة"),
    "cashPayment": MessageLookupByLibrary.simpleMessage("دفع نقدي"),
    "categories": MessageLookupByLibrary.simpleMessage("تصنيفات"),
    "chair": MessageLookupByLibrary.simpleMessage("رئيس"),
    "changeAddress": MessageLookupByLibrary.simpleMessage("تغيير العنوان"),
    "changeEmail": MessageLookupByLibrary.simpleMessage(
      "تغيير البريد الإلكتروني",
    ),
    "changeFile": MessageLookupByLibrary.simpleMessage("تعديل الملف"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
    "changeName": MessageLookupByLibrary.simpleMessage("تغيير الاسم"),
    "changePass": MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
    "changePassword": MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
    "changePhone": MessageLookupByLibrary.simpleMessage("تغيير رقم الهاتف"),
    "changePhoto": MessageLookupByLibrary.simpleMessage("تغيير الصورة الشخصية"),
    "changeVote": MessageLookupByLibrary.simpleMessage("تغيير الصوت"),
    "checkIn": MessageLookupByLibrary.simpleMessage("تسجيل الحضور"),
    "checkInAlready": MessageLookupByLibrary.simpleMessage(
      "حضورك مسجّل مسبقاً",
    ),
    "checkInAt": MessageLookupByLibrary.simpleMessage("الساعة"),
    "checkInCardHint": MessageLookupByLibrary.simpleMessage(
      "سجّل وصولك برمز QR الموجود عند باب القاعة.",
    ),
    "checkInCardTitle": MessageLookupByLibrary.simpleMessage(
      "تسجيل الحضور في القاعة",
    ),
    "checkInCodeHint": MessageLookupByLibrary.simpleMessage(
      "يمسح الحضور هذا الرمز من التطبيق لتسجيل حضورهم.",
    ),
    "checkInCodeNext": m15,
    "checkInCodeShow": MessageLookupByLibrary.simpleMessage(
      "عرض رمز QR للقاعة",
    ),
    "checkInCodeShowHint": MessageLookupByLibrary.simpleMessage(
      "اعرضه على تابلت عند الباب لتسجيل الحضور.",
    ),
    "checkInCodeTitle": MessageLookupByLibrary.simpleMessage("رمز QR للقاعة"),
    "checkInCodeUnavailable": MessageLookupByLibrary.simpleMessage(
      "الرمز غير متاح",
    ),
    "checkInDone": MessageLookupByLibrary.simpleMessage("سُجّل حضورك"),
    "checkInInHall": MessageLookupByLibrary.simpleMessage("في القاعة"),
    "checkInOnline": MessageLookupByLibrary.simpleMessage("عن بُعد"),
    "checkInOtherMeeting": MessageLookupByLibrary.simpleMessage(
      "هذا الرمز لاجتماع آخر.",
    ),
    "checkInScanButton": MessageLookupByLibrary.simpleMessage("امسح الرمز"),
    "checkInScanHint": MessageLookupByLibrary.simpleMessage(
      "وجّه الكاميرا نحو رمز QR عند باب القاعة.",
    ),
    "checkInTypeCode": MessageLookupByLibrary.simpleMessage(
      "اكتب الرمز المكوّن من ستة أرقام الظاهر أسفل رمز QR",
    ),
    "checkedInAt": MessageLookupByLibrary.simpleMessage("سُجّل حضورك الساعة"),
    "choosing": MessageLookupByLibrary.simpleMessage("اختر"),
    "ciAlreadyTitle": MessageLookupByLibrary.simpleMessage(
      "سبق أن سجّلت حضورك",
    ),
    "ciCamera": MessageLookupByLibrary.simpleMessage("عرض الكاميرا"),
    "ciCodeSub": MessageLookupByLibrary.simpleMessage(
      "يعرض أمين السر رمزاً من 6 أرقام على الشاشة.",
    ),
    "ciCodeTitle": MessageLookupByLibrary.simpleMessage("أدخل رمز القاعة"),
    "ciCodeTitleQr": MessageLookupByLibrary.simpleMessage("رمز القاعة"),
    "ciDoneTitle": MessageLookupByLibrary.simpleMessage("تم تسجيل حضورك"),
    "ciOpen": MessageLookupByLibrary.simpleMessage("فتح الاجتماع"),
    "ciScanSub": MessageLookupByLibrary.simpleMessage(
      "وجّه الكاميرا نحو رمز QR المعروض على شاشة القاعة.",
    ),
    "ciScanTitle": MessageLookupByLibrary.simpleMessage("امسح رمز القاعة"),
    "ciUseCode": MessageLookupByLibrary.simpleMessage(
      "إدخال الرمز بدلاً من ذلك",
    ),
    "ciUseScan": MessageLookupByLibrary.simpleMessage(
      "مسح رمز QR بدلاً من ذلك",
    ),
    "circulation": MessageLookupByLibrary.simpleMessage("قرار بالتمرير"),
    "circulationAbstain": MessageLookupByLibrary.simpleMessage("ممتنع"),
    "circulationApprove": MessageLookupByLibrary.simpleMessage("موافق"),
    "circulationApproved": MessageLookupByLibrary.simpleMessage("معتمد"),
    "circulationClosed": MessageLookupByLibrary.simpleMessage("مغلق"),
    "circulationDraft": MessageLookupByLibrary.simpleMessage("مسودة"),
    "circulationNotFound": MessageLookupByLibrary.simpleMessage(
      "تعذّر تحميل هذا القرار",
    ),
    "circulationOpen": MessageLookupByLibrary.simpleMessage("مفتوح"),
    "circulationReasonHint": MessageLookupByLibrary.simpleMessage(
      "أضف سبباً مختصراً لصوتك",
    ),
    "circulationReject": MessageLookupByLibrary.simpleMessage("غير موافق"),
    "circulationRejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "circulationResult": MessageLookupByLibrary.simpleMessage("النتيجة"),
    "circulationVoteSaved": MessageLookupByLibrary.simpleMessage("حُفظ صوتك"),
    "circulationVotes": m16,
    "circulationVotingClosed": MessageLookupByLibrary.simpleMessage(
      "انتهى الموعد وأُغلق التصويت.",
    ),
    "circulationWithdrawn": MessageLookupByLibrary.simpleMessage("مسحوب"),
    "circulations": MessageLookupByLibrary.simpleMessage("القرارات بالتمرير"),
    "circulationsApprovedLabel": MessageLookupByLibrary.simpleMessage(
      "تعاميم معتمدة",
    ),
    "circulationsAwaiting": m17,
    "circulationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "التصويت على القرارات دون اجتماع",
    ),
    "city": MessageLookupByLibrary.simpleMessage("المدينة"),
    "clCommitteeSub": m18,
    "clFilter": MessageLookupByLibrary.simpleMessage("تصفية اللجان"),
    "clFilterTitle": MessageLookupByLibrary.simpleMessage("عرض اجتماعات"),
    "clFreeSub": MessageLookupByLibrary.simpleMessage(
      "لا توجد اجتماعات في هذا اليوم. الأيام التي تحتها نقطة فيها اجتماعات.",
    ),
    "clFreeSubTablet": MessageLookupByLibrary.simpleMessage(
      "لا توجد اجتماعات في هذا اليوم.",
    ),
    "clFreeTitle": MessageLookupByLibrary.simpleMessage("يوم بلا اجتماعات"),
    "clHasMeetings": m19,
    "clMeetingsN": m20,
    "clNext": MessageLookupByLibrary.simpleMessage("الشهر التالي"),
    "clNextYear": MessageLookupByLibrary.simpleMessage("السنة التالية"),
    "clPickMonth": MessageLookupByLibrary.simpleMessage("اختر شهراً"),
    "clPrev": MessageLookupByLibrary.simpleMessage("الشهر السابق"),
    "clPrevYear": MessageLookupByLibrary.simpleMessage("السنة السابقة"),
    "clShowN": m21,
    "clTitle": MessageLookupByLibrary.simpleMessage("التقويم"),
    "clToday": MessageLookupByLibrary.simpleMessage("اليوم"),
    "clWd0": MessageLookupByLibrary.simpleMessage("أحد"),
    "clWd1": MessageLookupByLibrary.simpleMessage("اثنين"),
    "clWd2": MessageLookupByLibrary.simpleMessage("ثلاثاء"),
    "clWd3": MessageLookupByLibrary.simpleMessage("أربعاء"),
    "clWd4": MessageLookupByLibrary.simpleMessage("خميس"),
    "clWd5": MessageLookupByLibrary.simpleMessage("جمعة"),
    "clWd6": MessageLookupByLibrary.simpleMessage("سبت"),
    "clearAll": MessageLookupByLibrary.simpleMessage("إلغاء الكل"),
    "clickToUpdate": MessageLookupByLibrary.simpleMessage("انقر للتعديل"),
    "close": MessageLookupByLibrary.simpleMessage("إغلاق"),
    "closedAt": MessageLookupByLibrary.simpleMessage("أُغلق"),
    "closesInDaysHours": m22,
    "closesInHoursMinutes": m23,
    "closesInMinutes": m24,
    "cmAbout": MessageLookupByLibrary.simpleMessage("عن اللجنة"),
    "cmAllMembers": MessageLookupByLibrary.simpleMessage("عرض كل الأعضاء"),
    "cmAnnual": MessageLookupByLibrary.simpleMessage("التقرير السنوي"),
    "cmAnnualSub": MessageLookupByLibrary.simpleMessage(
      "الاجتماعات والقرارات والمهام",
    ),
    "cmChairedBy": m25,
    "cmCirculation": MessageLookupByLibrary.simpleMessage("القرارات بالتمرير"),
    "cmCommittee": MessageLookupByLibrary.simpleMessage("اللجنة"),
    "cmCompliance": MessageLookupByLibrary.simpleMessage("الحضور والالتزام"),
    "cmComplianceSub": MessageLookupByLibrary.simpleMessage(
      "من يحضر ومن يتغيّب عن الاجتماعات",
    ),
    "cmDateTime": m26,
    "cmDelegations": MessageLookupByLibrary.simpleMessage("التفويضات"),
    "cmDelegationsActive": m27,
    "cmDelegationsSub": MessageLookupByLibrary.simpleMessage(
      "فوّض من ينوب عنك",
    ),
    "cmDlgAdd": MessageLookupByLibrary.simpleMessage("إضافة التفويض"),
    "cmDlgAreas": MessageLookupByLibrary.simpleMessage("ما يمكنه فعله"),
    "cmDlgBack": MessageLookupByLibrary.simpleMessage("العودة للجنة"),
    "cmDlgDone": m28,
    "cmDlgFrom": MessageLookupByLibrary.simpleMessage("من"),
    "cmDlgHead": MessageLookupByLibrary.simpleMessage("إضافة تفويض"),
    "cmDlgInfo": m29,
    "cmDlgInfoNone": MessageLookupByLibrary.simpleMessage(
      "ينوب عنك من تختاره خلال هذه الفترة فقط.",
    ),
    "cmDlgNone": MessageLookupByLibrary.simpleMessage("لا توجد تفويضات بعد"),
    "cmDlgNoneSub": MessageLookupByLibrary.simpleMessage(
      "سلّم دورك لعضو آخر لفترة محددة، قبل السفر مثلاً.",
    ),
    "cmDlgRevoke": MessageLookupByLibrary.simpleMessage("إلغاء التفويض"),
    "cmDlgSub": m30,
    "cmDlgTo": MessageLookupByLibrary.simpleMessage("إلى"),
    "cmDlgWho": MessageLookupByLibrary.simpleMessage("من ينوب عنك"),
    "cmDlgWhoHint": MessageLookupByLibrary.simpleMessage("اختر عضواً"),
    "cmDlgWhy": MessageLookupByLibrary.simpleMessage("السبب"),
    "cmDlgWhyHint": MessageLookupByLibrary.simpleMessage("سفر لحضور مؤتمر"),
    "cmDocsN": m31,
    "cmFormed": m32,
    "cmGoalDates": m33,
    "cmGoalsDocs": MessageLookupByLibrary.simpleMessage("الأهداف والمستندات"),
    "cmGoalsN": m34,
    "cmLeadTools": MessageLookupByLibrary.simpleMessage("أدوات القيادة"),
    "cmMeetings": MessageLookupByLibrary.simpleMessage("الاجتماعات"),
    "cmMembers": m35,
    "cmMembersRow": MessageLookupByLibrary.simpleMessage("الأعضاء"),
    "cmMore": MessageLookupByLibrary.simpleMessage("خيارات أخرى"),
    "cmMyAttendanceSub": MessageLookupByLibrary.simpleMessage(
      "سجلّك مقارنة بقواعد الحضور",
    ),
    "cmMyAttendanceTitle": MessageLookupByLibrary.simpleMessage("حضوري"),
    "cmMyReports": MessageLookupByLibrary.simpleMessage("تقاريري"),
    "cmNext": m36,
    "cmNextMeeting": MessageLookupByLibrary.simpleMessage("الاجتماع القادم"),
    "cmNoContact": MessageLookupByLibrary.simpleMessage(
      "لا يوجد رقم هاتف أو بريد إلكتروني مسجّل لهذا العضو.",
    ),
    "cmNoNext": MessageLookupByLibrary.simpleMessage("لا يوجد اجتماع مجدول"),
    "cmNoneSub": MessageLookupByLibrary.simpleMessage("سيرسل أمين السر الموعد"),
    "cmNoneTitle": MessageLookupByLibrary.simpleMessage("لم يُحدَّد بعد"),
    "cmOnN": m37,
    "cmOpenTasks": m38,
    "cmRecords": MessageLookupByLibrary.simpleMessage("القرارات والمحاضر"),
    "cmRecs": MessageLookupByLibrary.simpleMessage("التوصيات"),
    "cmReports": MessageLookupByLibrary.simpleMessage("التقارير"),
    "cmSearchHint": MessageLookupByLibrary.simpleMessage("الاسم أو الوظيفة"),
    "cmSearchMembers": MessageLookupByLibrary.simpleMessage("البحث في الأعضاء"),
    "cmStatDecisions": MessageLookupByLibrary.simpleMessage("قرارات"),
    "cmStatMeetings": MessageLookupByLibrary.simpleMessage("اجتماعات"),
    "cmStatTasks": MessageLookupByLibrary.simpleMessage("مهام مفتوحة"),
    "cmThisYear": MessageLookupByLibrary.simpleMessage("هذا العام"),
    "cmTitle": MessageLookupByLibrary.simpleMessage("اللجان"),
    "cmToday": m39,
    "cmTodayWord": MessageLookupByLibrary.simpleMessage("اليوم"),
    "cmWorkload": MessageLookupByLibrary.simpleMessage("عبء العمل"),
    "cmWorkloadSub": MessageLookupByLibrary.simpleMessage(
      "المهام المفتوحة لكل عضو",
    ),
    "cmYearAttendance": m40,
    "cmYearNone": MessageLookupByLibrary.simpleMessage(
      "لم تُعقد اجتماعات هذا العام بعد",
    ),
    "cmYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "cmYouChair": MessageLookupByLibrary.simpleMessage("أنت رئيس هذه اللجنة"),
    "cmYouGuest": MessageLookupByLibrary.simpleMessage("أنت ضيف"),
    "cmYouMember": MessageLookupByLibrary.simpleMessage("أنت عضو"),
    "cmYouSecretary": MessageLookupByLibrary.simpleMessage("أنت أمين السر"),
    "cmtAll": MessageLookupByLibrary.simpleMessage("الكل"),
    "cmtAttendance": MessageLookupByLibrary.simpleMessage("الحضور"),
    "cmtAttendedOf": m41,
    "cmtCall": MessageLookupByLibrary.simpleMessage("اتصال"),
    "cmtCirculations": MessageLookupByLibrary.simpleMessage("التمرير"),
    "cmtClearSearch": MessageLookupByLibrary.simpleMessage("مسح البحث"),
    "cmtCommitteeAvg": MessageLookupByLibrary.simpleMessage("معدل اللجنة"),
    "cmtDescription": MessageLookupByLibrary.simpleMessage("الوصف"),
    "cmtDocNotPublished": MessageLookupByLibrary.simpleMessage("لم يُنشر بعد"),
    "cmtDocs": MessageLookupByLibrary.simpleMessage("المستندات"),
    "cmtFormed": m42,
    "cmtGoalNoDate": MessageLookupByLibrary.simpleMessage("بلا موعد"),
    "cmtGoalOverdue": MessageLookupByLibrary.simpleMessage("تجاوز موعده"),
    "cmtGoalRing": MessageLookupByLibrary.simpleMessage("المدة المنقضية"),
    "cmtGoalTasks": m43,
    "cmtGoalTimeUsed": m44,
    "cmtGoals": MessageLookupByLibrary.simpleMessage("الأهداف"),
    "cmtLeadTools": MessageLookupByLibrary.simpleMessage("أدوات القيادة"),
    "cmtLeadership": MessageLookupByLibrary.simpleMessage("القيادة"),
    "cmtLeads": m45,
    "cmtLeadsAndMembers": m46,
    "cmtMail": MessageLookupByLibrary.simpleMessage("بريد"),
    "cmtMeetingsIn": m47,
    "cmtMeetingsMonth": m48,
    "cmtNextOn": m49,
    "cmtNextToday": m50,
    "cmtNoMatch": m51,
    "cmtNoMembers": MessageLookupByLibrary.simpleMessage("لا يوجد أعضاء بعد"),
    "cmtNoNext": MessageLookupByLibrary.simpleMessage("لا شيء مجدول"),
    "cmtNoneHeld": MessageLookupByLibrary.simpleMessage("لم يُعقد أي اجتماع"),
    "cmtNoneInFilter": MessageLookupByLibrary.simpleMessage(
      "لا توجد لجان بهذا الدور.",
    ),
    "cmtNoneOpen": MessageLookupByLibrary.simpleMessage("لا شيء مفتوح"),
    "cmtOpenVotes": MessageLookupByLibrary.simpleMessage("مفتوحة للتصويت"),
    "cmtOverview": MessageLookupByLibrary.simpleMessage("نظرة عامة"),
    "cmtPullHint": MessageLookupByLibrary.simpleMessage(
      "اسحب للأسفل لتحديث القائمة.",
    ),
    "cmtSearchMembers": MessageLookupByLibrary.simpleMessage(
      "ابحث بالاسم أو الوظيفة",
    ),
    "cmtSections": MessageLookupByLibrary.simpleMessage("أقسام اللجنة"),
    "cmtStatement": MessageLookupByLibrary.simpleMessage("بيان اللجنة"),
    "cmtTitle": MessageLookupByLibrary.simpleMessage("اللجنة"),
    "cmtToolCompliance": MessageLookupByLibrary.simpleMessage(
      "الحضور والالتزام",
    ),
    "cmtToolComplianceSub": MessageLookupByLibrary.simpleMessage(
      "كل عضو مقابل قواعد الحضور",
    ),
    "cmtToolMyAttendance": MessageLookupByLibrary.simpleMessage("حضوري"),
    "cmtToolMyAttendanceSub": MessageLookupByLibrary.simpleMessage(
      "سجلّك مقابل قواعد الحضور",
    ),
    "cmtToolRecs": MessageLookupByLibrary.simpleMessage("التوصيات"),
    "cmtToolRecsLeadSub": MessageLookupByLibrary.simpleMessage(
      "من اللجان الفرعية · بانتظار ردك",
    ),
    "cmtToolRecsSub": MessageLookupByLibrary.simpleMessage(
      "من اللجان الفرعية · للاطلاع",
    ),
    "cmtToolReport": MessageLookupByLibrary.simpleMessage("التقرير السنوي"),
    "cmtToolReportSub": MessageLookupByLibrary.simpleMessage(
      "الاجتماعات والقرارات والمهام",
    ),
    "cmtToolWorkload": MessageLookupByLibrary.simpleMessage("الأعباء"),
    "cmtToolWorkloadSub": MessageLookupByLibrary.simpleMessage(
      "المهام لكل عضو",
    ),
    "cmtTools": MessageLookupByLibrary.simpleMessage("الأدوات"),
    "cmtWaitingVote": MessageLookupByLibrary.simpleMessage("بانتظار تصويتك"),
    "cnAll": MessageLookupByLibrary.simpleMessage("جميع القرارات"),
    "cnChange": MessageLookupByLibrary.simpleMessage("تغيير صوتي"),
    "cnClosed": m52,
    "cnCloses": m53,
    "cnClosesIn": m54,
    "cnComment": MessageLookupByLibrary.simpleMessage("ملاحظة (اختياري)"),
    "cnDH": m55,
    "cnDateTime": m56,
    "cnDraft": MessageLookupByLibrary.simpleMessage("لم يُفتح التصويت بعد."),
    "cnEmptyS": MessageLookupByLibrary.simpleMessage(
      "عندما يرسل أمين السر قراراً للتصويت خارج الاجتماع سيظهر هنا.",
    ),
    "cnErrT": MessageLookupByLibrary.simpleMessage("تعذّر تحميل القرارات"),
    "cnHM": m57,
    "cnHome": MessageLookupByLibrary.simpleMessage("العودة للرئيسية"),
    "cnLeft": m58,
    "cnM": m59,
    "cnNeeds": MessageLookupByLibrary.simpleMessage("بانتظار صوتك"),
    "cnNoVoter": MessageLookupByLibrary.simpleMessage(
      "يمكنك متابعة هذا القرار، لكن التصويت متاح للأعضاء المصوّتين فقط.",
    ),
    "cnOpen": MessageLookupByLibrary.simpleMessage("مفتوحة"),
    "cnOutside": MessageLookupByLibrary.simpleMessage(
      "يُصوَّت عليها خارج الاجتماعات",
    ),
    "cnPassedOn": m60,
    "cnSaved": MessageLookupByLibrary.simpleMessage("تم حفظ صوتك"),
    "cnWeight": m61,
    "cnWithdrawn": MessageLookupByLibrary.simpleMessage(
      "سُحب هذا القرار، ولا يمكن التصويت عليه.",
    ),
    "cnYouVoted": m62,
    "codeSentToEmail": MessageLookupByLibrary.simpleMessage(
      "تم إرسال رمز التأكيد إلى البريد الإلكتروني: ",
    ),
    "code_invalid": MessageLookupByLibrary.simpleMessage("هذا الكود غير صالح"),
    "collapse": MessageLookupByLibrary.simpleMessage("طيّ اللوحة"),
    "color": MessageLookupByLibrary.simpleMessage("اللون"),
    "colors": MessageLookupByLibrary.simpleMessage("الألوان"),
    "commentHint": MessageLookupByLibrary.simpleMessage(
      "تعليق واحد لكل بند، ولا يمكن تعديله بعد الإرسال.",
    ),
    "committeeCalendar": MessageLookupByLibrary.simpleMessage("تقويم اللجنة"),
    "committeeDescription": MessageLookupByLibrary.simpleMessage("وصف اللجنة"),
    "committeeMeetings": MessageLookupByLibrary.simpleMessage(
      "اجتماعات اللجنة",
    ),
    "committeeReport": MessageLookupByLibrary.simpleMessage("التقرير السنوي"),
    "committeeReportSubtitle": MessageLookupByLibrary.simpleMessage(
      "الاجتماعات والقرارات والمهام",
    ),
    "committeeStatement": MessageLookupByLibrary.simpleMessage("بيان اللجنة"),
    "committeesCount": m63,
    "company": MessageLookupByLibrary.simpleMessage("جهة العمل"),
    "completed": MessageLookupByLibrary.simpleMessage("منتهي"),
    "complianceOk": MessageLookupByLibrary.simpleMessage("ضمن الحد"),
    "complianceReached": MessageLookupByLibrary.simpleMessage("تجاوز الحد"),
    "complianceWarning": MessageLookupByLibrary.simpleMessage("قريب من الحد"),
    "confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "confirmAddress": MessageLookupByLibrary.simpleMessage("تأكيد العنوان"),
    "confirmCode": MessageLookupByLibrary.simpleMessage("أدخل رمز التأكيد"),
    "confirmMethod": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار كيفية إرسال رمز التحقق",
    ),
    "confirmNewPassword": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "confirmPayment": MessageLookupByLibrary.simpleMessage("تم الشراء بنجاح"),
    "confirmYourPhone": MessageLookupByLibrary.simpleMessage(
      "اكد على رقم هاتفك او جوالك",
    ),
    "confirm_address": MessageLookupByLibrary.simpleMessage("تأكيد العنوان"),
    "confirmation": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "connect": MessageLookupByLibrary.simpleMessage("الاتصال"),
    "connected": MessageLookupByLibrary.simpleMessage("متصل"),
    "connectionSuspendedTitle": MessageLookupByLibrary.simpleMessage(
      "اتصالك معلّق مؤقتاً",
    ),
    "contact": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
    "continueSignUp": MessageLookupByLibrary.simpleMessage("استكمال التسجيل"),
    "continueTo": MessageLookupByLibrary.simpleMessage("متابعة"),
    "country": MessageLookupByLibrary.simpleMessage("البلد"),
    "coupon_code": MessageLookupByLibrary.simpleMessage("كود الخصم"),
    "courses": MessageLookupByLibrary.simpleMessage("الكورسات"),
    "crApproval": MessageLookupByLibrary.simpleMessage("نسبة الموافقة"),
    "crApproveOf": m64,
    "crAwaitingN": m65,
    "crClosedOn": m66,
    "crClosedT": MessageLookupByLibrary.simpleMessage("أُغلق التصويت"),
    "crClosesIn": MessageLookupByLibrary.simpleMessage("يُغلق خلال"),
    "crCountN": m67,
    "crDays": MessageLookupByLibrary.simpleMessage("يوم"),
    "crDeadlineAt": m68,
    "crEmptyFilter": MessageLookupByLibrary.simpleMessage(
      "لا توجد قرارات بهذه الحالة",
    ),
    "crFilterBy": MessageLookupByLibrary.simpleMessage("عرض القرارات"),
    "crHours": MessageLookupByLibrary.simpleMessage("ساعة"),
    "crLeftDH": m69,
    "crLeftHM": m70,
    "crLeftM": m71,
    "crMinutes": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "crMore": MessageLookupByLibrary.simpleMessage("قرارات أخرى"),
    "crNfS": MessageLookupByLibrary.simpleMessage(
      "تحقق من الاتصال وحاول مرة أخرى.",
    ),
    "crNoReasons": MessageLookupByLibrary.simpleMessage("لا أصوات بعد"),
    "crNotVoterT": MessageLookupByLibrary.simpleMessage("لست من المصوّتين"),
    "crOpenFile": MessageLookupByLibrary.simpleMessage("اضغط للفتح"),
    "crSub": MessageLookupByLibrary.simpleMessage(
      "التصويت على القرارات دون اجتماع",
    ),
    "crVoteNow": MessageLookupByLibrary.simpleMessage("صوّت الآن"),
    "crYouNotVoted": MessageLookupByLibrary.simpleMessage("لم تصوّت بعد"),
    "createAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "createNewAccount": MessageLookupByLibrary.simpleMessage("انشاء حساب جديد"),
    "currency": MessageLookupByLibrary.simpleMessage("العملة"),
    "currentPassword": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور الحالية",
    ),
    "cvc": MessageLookupByLibrary.simpleMessage("الرقم السري"),
    "days": MessageLookupByLibrary.simpleMessage("أيام"),
    "deadline": MessageLookupByLibrary.simpleMessage("موعد الإغلاق"),
    "deadlinePassed": MessageLookupByLibrary.simpleMessage("انتهى الموعد"),
    "decidedByChair": MessageLookupByLibrary.simpleMessage("بصوت الرئيس"),
    "decisionText": MessageLookupByLibrary.simpleMessage("نص القرار"),
    "decisions": MessageLookupByLibrary.simpleMessage("القرارات"),
    "decisionsCount": m72,
    "decisionsOverdue": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "declare": MessageLookupByLibrary.simpleMessage("إفصاح"),
    "declareInterest": MessageLookupByLibrary.simpleMessage(
      "الإفصاح عن تعارض مصالح",
    ),
    "declareInterestHint": MessageLookupByLibrary.simpleMessage(
      "لن تُحتسب في نصاب هذا البند ولا في أغلبيته، وقد لا يمكنك التصويت على تصويتاته.",
    ),
    "delegateAction": MessageLookupByLibrary.simpleMessage("تفويض"),
    "delegateTo": MessageLookupByLibrary.simpleMessage("التفويض إلى"),
    "delegatedBy": m73,
    "delegationActive": MessageLookupByLibrary.simpleMessage("ساري"),
    "delegationAdded": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة التفويض",
    ),
    "delegationAllScopes": MessageLookupByLibrary.simpleMessage("كل المجالات"),
    "delegationEnded": MessageLookupByLibrary.simpleMessage("منتهٍ"),
    "delegationEnds": MessageLookupByLibrary.simpleMessage("إلى"),
    "delegationFromTo": m74,
    "delegationPeriod": MessageLookupByLibrary.simpleMessage("الفترة"),
    "delegationPeriodHint": MessageLookupByLibrary.simpleMessage(
      "حتى سنة كحد أقصى، وينتهي بنهاية اليوم الأخير.",
    ),
    "delegationReasonHint": MessageLookupByLibrary.simpleMessage(
      "مثلاً: سفر لحضور مؤتمر",
    ),
    "delegationReasonOptional": MessageLookupByLibrary.simpleMessage(
      "السبب (اختياري)",
    ),
    "delegationRevoked": MessageLookupByLibrary.simpleMessage("تم سحب التفويض"),
    "delegationRevokedState": MessageLookupByLibrary.simpleMessage("مسحوب"),
    "delegationRole": MessageLookupByLibrary.simpleMessage("الصفة"),
    "delegationScopes": MessageLookupByLibrary.simpleMessage("المجالات"),
    "delegationStarts": MessageLookupByLibrary.simpleMessage("من"),
    "delegationUpcoming": MessageLookupByLibrary.simpleMessage("قادم"),
    "delegations": MessageLookupByLibrary.simpleMessage("التفويضات"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "deliveryDate": MessageLookupByLibrary.simpleMessage("تاريخ التسليم "),
    "description": MessageLookupByLibrary.simpleMessage("الوصف"),
    "devBy": MessageLookupByLibrary.simpleMessage("تم التطوير بواسطة"),
    "didNotReceiveOTP": MessageLookupByLibrary.simpleMessage("لم تتلقَ الرمز؟"),
    "dinar": MessageLookupByLibrary.simpleMessage("دينار"),
    "discussion": MessageLookupByLibrary.simpleMessage("نقاش"),
    "discussions": MessageLookupByLibrary.simpleMessage("نقاشات"),
    "discussionsCount": m75,
    "doNotHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "لا تمتلك حساب؟",
    ),
    "documents": MessageLookupByLibrary.simpleMessage("المستندات"),
    "documentsCount": m76,
    "dollar": MessageLookupByLibrary.simpleMessage("دولار"),
    "done": MessageLookupByLibrary.simpleMessage("تم"),
    "doneCanceled": MessageLookupByLibrary.simpleMessage("تم إلغاؤه"),
    "doneCompleted": MessageLookupByLibrary.simpleMessage("تم إكماله"),
    "donePaymentFailed": MessageLookupByLibrary.simpleMessage(
      "فشل عملية الدفع",
    ),
    "donePending": MessageLookupByLibrary.simpleMessage("تم إنشاءه"),
    "donePick": MessageLookupByLibrary.simpleMessage("تم الاختيار"),
    "doneProcessing": MessageLookupByLibrary.simpleMessage("تمت معالجته"),
    "doneReady": MessageLookupByLibrary.simpleMessage("تم تحضيره"),
    "doneReturned": MessageLookupByLibrary.simpleMessage("تم الإرجاع"),
    "doneSendCode": MessageLookupByLibrary.simpleMessage(
      "تم ارسال الكود! إذا لزم الأمر، يمكننا إعادة إرسال الرمز حتى مرتين إضافيتين.",
    ),
    "doneSendSms": MessageLookupByLibrary.simpleMessage(
      "لقد أرسلنا رسالة نصية تحتوي على رمز التحقق الخاص بك إلى رقم الهاتف ",
    ),
    "doneShipping": MessageLookupByLibrary.simpleMessage("تم شحنه"),
    "done_resend_code": MessageLookupByLibrary.simpleMessage(
      "تم إعادة الإرسال",
    ),
    "download": MessageLookupByLibrary.simpleMessage("تنزيل"),
    "downloadFile": MessageLookupByLibrary.simpleMessage("تحميل الملف"),
    "draft": MessageLookupByLibrary.simpleMessage("مسودة"),
    "draftHiddenFromMembers": MessageLookupByLibrary.simpleMessage(
      "لا يراه الأعضاء بعد.",
    ),
    "dsGalButtons": MessageLookupByLibrary.simpleMessage("الأزرار"),
    "dsGalCalendar": MessageLookupByLibrary.simpleMessage("التقويم"),
    "dsGalFeedback": MessageLookupByLibrary.simpleMessage("الرسائل والحالات"),
    "dsGalInputs": MessageLookupByLibrary.simpleMessage("الحقول"),
    "dsGalLists": MessageLookupByLibrary.simpleMessage("القوائم"),
    "dsGalNavigation": MessageLookupByLibrary.simpleMessage("التنقل"),
    "dsGalOpenSheet": MessageLookupByLibrary.simpleMessage(
      "فتح النافذة السفلية",
    ),
    "dsGalShowToast": MessageLookupByLibrary.simpleMessage("إظهار تنبيه"),
    "dsGalStatus": MessageLookupByLibrary.simpleMessage("الحالات"),
    "dsGalleryTitle": MessageLookupByLibrary.simpleMessage("معرض المكونات"),
    "dsSampleAbstain": MessageLookupByLibrary.simpleMessage("ممتنع"),
    "dsSampleAgainst": MessageLookupByLibrary.simpleMessage("غير موافق"),
    "dsSampleBoard": MessageLookupByLibrary.simpleMessage("مجلس الإدارة"),
    "dsSampleBudget": MessageLookupByLibrary.simpleMessage(
      "اعتماد موازنة 2027",
    ),
    "dsSampleBudgetSub": MessageLookupByLibrary.simpleMessage(
      "قرار بالتمرير · يغلق بعد يومين",
    ),
    "dsSampleCancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "dsSampleCaughtSub": MessageLookupByLibrary.simpleMessage(
      "لا تصويت ولا محاضر ولا مهام بانتظار إجرائك.",
    ),
    "dsSampleCaughtTitle": MessageLookupByLibrary.simpleMessage(
      "لا شيء بانتظارك",
    ),
    "dsSampleCheckIn": MessageLookupByLibrary.simpleMessage("تسجيل الحضور"),
    "dsSampleCode": MessageLookupByLibrary.simpleMessage("رمز التحقق"),
    "dsSampleFor": MessageLookupByLibrary.simpleMessage("موافق"),
    "dsSampleJob": MessageLookupByLibrary.simpleMessage("رئيسة المخاطر"),
    "dsSampleJoin": MessageLookupByLibrary.simpleMessage("انضمام عن بعد"),
    "dsSampleLangNote": MessageLookupByLibrary.simpleMessage(
      "تظهر التواريخ بالميلادي والهجري في اللغتين.",
    ),
    "dsSampleLiveFor": MessageLookupByLibrary.simpleMessage("مباشر · 38 دقيقة"),
    "dsSampleLogout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "dsSampleLogoutBody": MessageLookupByLibrary.simpleMessage(
      "ستحتاج بريدك وكلمة المرور للدخول مجدداً.",
    ),
    "dsSampleLogoutTitle": MessageLookupByLibrary.simpleMessage(
      "هل تريد تسجيل الخروج؟",
    ),
    "dsSampleMeeting": MessageLookupByLibrary.simpleMessage(
      "الاجتماع الربعي الرابع",
    ),
    "dsSampleMeetingSub": MessageLookupByLibrary.simpleMessage(
      "لجنة التدقيق · قاعة الاجتماعات، الطابق 3",
    ),
    "dsSampleName": MessageLookupByLibrary.simpleMessage("لينا حسن"),
    "dsSampleNeedsYou": MessageLookupByLibrary.simpleMessage("بانتظارك · 3"),
    "dsSampleNextMeeting": MessageLookupByLibrary.simpleMessage(
      "الاجتماع القادم",
    ),
    "dsSampleNote": MessageLookupByLibrary.simpleMessage("أضف ملاحظة قصيرة"),
    "dsSampleNow": MessageLookupByLibrary.simpleMessage("الآن"),
    "dsSampleOpen": MessageLookupByLibrary.simpleMessage("علني"),
    "dsSampleOverdue": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "dsSamplePassed": MessageLookupByLibrary.simpleMessage("أُقرّ"),
    "dsSamplePassword": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "dsSamplePush": MessageLookupByLibrary.simpleMessage("إشعارات الهاتف"),
    "dsSamplePushBody": MessageLookupByLibrary.simpleMessage(
      "اعتماد مصفوفة الصلاحيات المحدّثة.",
    ),
    "dsSamplePushTitle": MessageLookupByLibrary.simpleMessage("مطلوب صوتك"),
    "dsSampleRefresh": MessageLookupByLibrary.simpleMessage("تحديث"),
    "dsSampleSaved": MessageLookupByLibrary.simpleMessage(
      "تم حفظ الملف الشخصي",
    ),
    "dsSampleSecret": MessageLookupByLibrary.simpleMessage("سري"),
    "dsSampleSeeAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "dsSampleSendTo": MessageLookupByLibrary.simpleMessage("إرسال إلى"),
    "dsSampleShowPassword": MessageLookupByLibrary.simpleMessage(
      "إظهار كلمة المرور",
    ),
    "dsSampleSignInError": MessageLookupByLibrary.simpleMessage(
      "البريد أو كلمة المرور غير صحيحة. بقيت محاولتان قبل قفل الحساب 15 دقيقة.",
    ),
    "dsSampleStartsIn": MessageLookupByLibrary.simpleMessage(
      "يبدأ بعد 25 دقيقة",
    ),
    "dsSampleSubmitVote": MessageLookupByLibrary.simpleMessage("إرسال الصوت"),
    "dsSampleVotesOpen": MessageLookupByLibrary.simpleMessage(
      "تصويتان مفتوحان",
    ),
    "dsSampleVotesOpenSub": MessageLookupByLibrary.simpleMessage(
      "الاجتماع الربعي الرابع · يغلق 12:00",
    ),
    "dsSampleWorkEmail": MessageLookupByLibrary.simpleMessage("بريد العمل"),
    "dueDate": MessageLookupByLibrary.simpleMessage("تاريخ الاستحقاق"),
    "dueOn": m77,
    "ePayment": MessageLookupByLibrary.simpleMessage("دفع إلكتروني"),
    "editProfile": MessageLookupByLibrary.simpleMessage("تعديل الصفحة الشخصية"),
    "editVote": MessageLookupByLibrary.simpleMessage("تعديل التصويت"),
    "educationalGrade": MessageLookupByLibrary.simpleMessage(
      "المرحلة الدراسية",
    ),
    "educationalProgress": MessageLookupByLibrary.simpleMessage(
      "مساري التعليمي",
    ),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "emailEmpty": MessageLookupByLibrary.simpleMessage(
      "حقل البريد الإلكتروني مطلوب",
    ),
    "emptyCart": MessageLookupByLibrary.simpleMessage("السلة فارغة"),
    "emptyFav": MessageLookupByLibrary.simpleMessage("المفضلة فارغة"),
    "emptyNotifications": MessageLookupByLibrary.simpleMessage(
      "لا يوجد إشعارات",
    ),
    "emptyOffers": MessageLookupByLibrary.simpleMessage("لا يوجد عروض"),
    "emptyOrders": MessageLookupByLibrary.simpleMessage("لا يوجد طلبات"),
    "emptyReview": MessageLookupByLibrary.simpleMessage("لا يوجد مراجعات "),
    "emptySearch": MessageLookupByLibrary.simpleMessage("لا يوجد نتائج بحث"),
    "en": MessageLookupByLibrary.simpleMessage("إنكليزي"),
    "endCall": MessageLookupByLibrary.simpleMessage("إنهاء الاتصال"),
    "endCallConfirm": MessageLookupByLibrary.simpleMessage("إنهاء الاتصال؟"),
    "endCallConfirmDescription": MessageLookupByLibrary.simpleMessage(
      "ستغادر الاجتماع الأونلاين وتبقى في صفحة الاجتماع.",
    ),
    "enterOTP": MessageLookupByLibrary.simpleMessage(
      "أدخل رمز التفعيل الخاص بك هنا.",
    ),
    "enter_new_password_and_confirm": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة السر مع التأكيد",
    ),
    "equipmentDetailsHint": MessageLookupByLibrary.simpleMessage(
      "ملاحظات (اختياري)",
    ),
    "equipmentQuantity": m78,
    "errAgendaRequestNotPending": MessageLookupByLibrary.simpleMessage(
      "تمت الإجابة على هذا الاقتراح بالفعل.",
    ),
    "errAgendaRequestTitleRequired": MessageLookupByLibrary.simpleMessage(
      "أدخل عنوانًا للاقتراح.",
    ),
    "errAgendaRequestsClosed": MessageLookupByLibrary.simpleMessage(
      "المقترحات مغلقة: نُشر جدول الأعمال أو بدأ الاجتماع.",
    ),
    "errAlreadyVoted": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل صوت لهذا الشخص في هذا التصويت بالفعل.",
    ),
    "errCheckInClosed": MessageLookupByLibrary.simpleMessage(
      "تسجيل الحضور متاح فقط والاجتماع مجدول أو جارٍ.",
    ),
    "errCheckInCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "الرمز غير صحيح أو منتهي الصلاحية. امسحه مرة أخرى.",
    ),
    "errCheckInNotInvited": MessageLookupByLibrary.simpleMessage(
      "لست مدعوًا إلى هذا الاجتماع.",
    ),
    "errCheckInTooManyTries": MessageLookupByLibrary.simpleMessage(
      "محاولات خاطئة كثيرة. حاول مرة أخرى بعد دقائق.",
    ),
    "errCirculationChoiceInvalid": MessageLookupByLibrary.simpleMessage(
      "اختر موافق أو غير موافق أو ممتنع.",
    ),
    "errCirculationDeadlinePast": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون موعد الإغلاق في المستقبل.",
    ),
    "errCirculationNoVoters": MessageLookupByLibrary.simpleMessage(
      "لا يوجد في اللجنة أعضاء للتصويت.",
    ),
    "errCirculationNotDraft": MessageLookupByLibrary.simpleMessage(
      "لا يمكن تعديل القرار أو حذفه أو طرحه إلا وهو مسودة.",
    ),
    "errCirculationNotOpen": MessageLookupByLibrary.simpleMessage(
      "التصويت على هذا القرار مغلق.",
    ),
    "errCirculationReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "يجب ألا يتجاوز السبب 500 حرف.",
    ),
    "errCirculationStatementRequired": MessageLookupByLibrary.simpleMessage(
      "أدخل نص القرار.",
    ),
    "errCirculationTitleRequired": MessageLookupByLibrary.simpleMessage(
      "أدخل العنوان.",
    ),
    "errCirculationTitleTooLong": MessageLookupByLibrary.simpleMessage(
      "يجب ألا يتجاوز العنوان 300 حرف.",
    ),
    "errCommitteeAlreadyHasAChair": MessageLookupByLibrary.simpleMessage(
      "يوجد رئيس لهذه اللجنة بالفعل.",
    ),
    "errCommitteeAlreadyHasASecretary": MessageLookupByLibrary.simpleMessage(
      "يوجد أمين سر لهذه اللجنة بالفعل.",
    ),
    "errCommitteeIsInactive": MessageLookupByLibrary.simpleMessage(
      "اللجنة غير مفعلة، لذلك لا يمكن إضافة اجتماعات جديدة لها.",
    ),
    "errComplianceRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون كل حد عددًا صحيحًا من 1 (والتنبيه من 0).",
    ),
    "errDecisionLinkInvalid": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون القرار السابق قرارًا منشورًا للجنة نفسها.",
    ),
    "errDelegationInvalid": MessageLookupByLibrary.simpleMessage(
      "لا يمكن إنشاء هذا التفويض: تحقق من الصفة والعضو والتواريخ (حتى سنة وتنتهي في المستقبل) والصلاحيات، وألا يتداخل مع تفويض آخر.",
    ),
    "errHallCapacityExceeded": MessageLookupByLibrary.simpleMessage(
      "القاعة لا تتسع لجميع أعضاء اللجنة.",
    ),
    "errHallIsBooked": MessageLookupByLibrary.simpleMessage(
      "القاعة محجوزة لاجتماع آخر في هذا الوقت.",
    ),
    "errHallServiceInvalid": MessageLookupByLibrary.simpleMessage(
      "تعذّر حفظ الطلب: ليس للاجتماع قاعة أو انتهى، أو التجهيز أو الكمية غير صحيحة، أو التفاصيل مفقودة أو طويلة، أو الطلب مغلق.",
    ),
    "errInterestAlreadyDeclared": MessageLookupByLibrary.simpleMessage(
      "سبق الإفصاح عن تعارض مصالح في هذا البند.",
    ),
    "errInterestDeclared": MessageLookupByLibrary.simpleMessage(
      "أفصح هذا المصوّت عن تعارض مصالح في البند، فلا يمكنه التصويت عليه.",
    ),
    "errInterestNoteTooLong": MessageLookupByLibrary.simpleMessage(
      "الملاحظة طويلة جدًا (500 حرف كحد أقصى).",
    ),
    "errLifecycleInvalid": MessageLookupByLibrary.simpleMessage(
      "تحقق من التواريخ: لا يمكن أن تنتهي المدة قبل بدايتها، واللجنة المؤقتة تحتاج إلى تاريخ انتهاء.",
    ),
    "errLiveInvalid": MessageLookupByLibrary.simpleMessage(
      "لا يمكن تنفيذ ذلك الآن: الاجتماع غير منعقد، أو البند يتبع اجتماعاً آخر، أو المدة خارج النطاق من ثانية واحدة إلى 8 ساعات.",
    ),
    "errMeetingNotOnline": MessageLookupByLibrary.simpleMessage(
      "لا توجد غرفة افتراضية لهذا الاجتماع.",
    ),
    "errMeetingOnHoliday": MessageLookupByLibrary.simpleMessage(
      "لا يمكن عقد الاجتماع خلال عطلة رسمية.",
    ),
    "errMeetingOnWeekend": MessageLookupByLibrary.simpleMessage(
      "لا يمكن عقد الاجتماع في يوم عطلة نهاية الأسبوع.",
    ),
    "errMeetingStatusChangeNotAllowed": MessageLookupByLibrary.simpleMessage(
      "لا يمكن نقل الاجتماع من حالته الحالية إلى هذه الحالة.",
    ),
    "errMinuteAlreadyFinal": MessageLookupByLibrary.simpleMessage(
      "المحضر معتمد بالفعل.",
    ),
    "errMinuteApprovalClosed": MessageLookupByLibrary.simpleMessage(
      "انتهى موعد الرد على المحضر.",
    ),
    "errMinuteApprovalsPending": MessageLookupByLibrary.simpleMessage(
      "لا يمكن اعتماد المحضر نهائيًا قبل اكتمال مسار الاعتماد.",
    ),
    "errMinuteChairApprovesLast": MessageLookupByLibrary.simpleMessage(
      "يعتمد الرئيس المحضر بعد بقية الأعضاء.",
    ),
    "errMinuteReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "يجب ألا يتجاوز السبب 500 حرف.",
    ),
    "errMinuteRejectionReasonRequired": MessageLookupByLibrary.simpleMessage(
      "اذكر سبب رفض المحضر.",
    ),
    "errNotFound": MessageLookupByLibrary.simpleMessage("العنصر غير موجود."),
    "errNoticeGroupUnknown": MessageLookupByLibrary.simpleMessage(
      "نوع إشعار غير معروف.",
    ),
    "errNoticeLanguageNotSupported": MessageLookupByLibrary.simpleMessage(
      "اختر العربية أو الإنجليزية لإشعاراتك.",
    ),
    "errOptionIsNotInPoll": MessageLookupByLibrary.simpleMessage(
      "هذا الخيار لا ينتمي إلى هذا التصويت.",
    ),
    "errPartySuspendInvalid": MessageLookupByLibrary.simpleMessage(
      "لا يمكن إلغاء تفعيل هذا الشخص أو إعادة تفعيله الآن (قد يكون حسابك أنت، أو في هذه الحالة مسبقًا).",
    ),
    "errPeriodicTemplateInvalid": MessageLookupByLibrary.simpleMessage(
      "تعذّر حفظ القالب: من 1 إلى 12 اجتماعًا مسبقًا، و30 بندًا على الأكثر، لكل بند عنوان حتى 500 حرف ومدة حتى 600 دقيقة.",
    ),
    "errPollIsNotOpen": MessageLookupByLibrary.simpleMessage(
      "التصويت متاح فقط أثناء فتح التصويت.",
    ),
    "errQuorumRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "أدخل رقمًا لا يقل عن 1 (والنسبة لا تتجاوز 100).",
    ),
    "errReasonRequired": MessageLookupByLibrary.simpleMessage("أدخل السبب."),
    "errRecommendationInvalid": MessageLookupByLibrary.simpleMessage(
      "تعذّر حفظ التوصية: ليس للجنة لجنة أم أو أنها غير نشطة، أو النص مفقود أو طويل جدًا، أو سبق الرد عليها.",
    ),
    "errReportYearInvalid": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون السنة بين 1900 و3000.",
    ),
    "errReservationReasonRequired": MessageLookupByLibrary.simpleMessage(
      "اذكر سبب التحفظ.",
    ),
    "errReservationReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "يجب ألا يتجاوز السبب 500 حرف.",
    ),
    "errSpeakerInvalid": MessageLookupByLibrary.simpleMessage(
      "لا تنطبق هذه الخطوة على قائمة المتحدثين الآن (الاجتماع غير منعقد، أو سبق أن طلبت الكلمة، أو لا أحد في الانتظار، أو الحد يتجاوز ساعة).",
    ),
    "errSubcommitteeInvalid": MessageLookupByLibrary.simpleMessage(
      "لا يمكن وضع اللجنة هنا: ستكون تحت نفسها، أو سيتجاوز الهيكل 5 مستويات.",
    ),
    "errTaskDecisionInvalid": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون القرار من اللجنة نفسها التي تتبعها المهمة.",
    ),
    "errTaskReassignInvalid": MessageLookupByLibrary.simpleMessage(
      "اختر مهام مسندة إلى هذا العضو، وعضوًا آخر في اللجنة لنقلها إليه.",
    ),
    "errUnauthorizedUser": MessageLookupByLibrary.simpleMessage(
      "غير مصرّح لك بتنفيذ هذا الإجراء.",
    ),
    "errUserSuspended": MessageLookupByLibrary.simpleMessage(
      "هذا الحساب غير مفعّل. تواصل مع مسؤول النظام.",
    ),
    "errValidationError": MessageLookupByLibrary.simpleMessage(
      "بعض البيانات غير صحيحة.",
    ),
    "errVoteReasonRequired": MessageLookupByLibrary.simpleMessage(
      "اذكر سبب الرفض أو الامتناع.",
    ),
    "errVoteReasonTooLong": MessageLookupByLibrary.simpleMessage(
      "السبب طويل جدًا (500 حرف كحد أقصى).",
    ),
    "errVotingRuleInvalid": MessageLookupByLibrary.simpleMessage(
      "اختر أغلبية صحيحة.",
    ),
    "errYouCanNotChangePollTypeAfterVoting":
        MessageLookupByLibrary.simpleMessage(
          "لا يمكن تغيير نوع التصويت بعد الإدلاء بالأصوات.",
        ),
    "errYouDoNotHavePermission": MessageLookupByLibrary.simpleMessage(
      "ليس لديك صلاحية لتنفيذ هذا الإجراء.",
    ),
    "estimatedFor": MessageLookupByLibrary.simpleMessage("الوقت المتوقع"),
    "excusedCount": m79,
    "executionRate": MessageLookupByLibrary.simpleMessage("نسبة التنفيذ"),
    "expiration": MessageLookupByLibrary.simpleMessage("انتهاء الصلاحية"),
    "faq": MessageLookupByLibrary.simpleMessage("الأسئلة الشائعة"),
    "fav": MessageLookupByLibrary.simpleMessage("المفضلة"),
    "female": MessageLookupByLibrary.simpleMessage("أنثى"),
    "filters": MessageLookupByLibrary.simpleMessage("الفلاتر"),
    "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
    "flash_deal": MessageLookupByLibrary.simpleMessage("العروض السريعة"),
    "follow": MessageLookupByLibrary.simpleMessage("متابعة"),
    "forgetPassword": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
    "forgetPasswordSubtitle": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم الجوال المسجّل بحسابك.",
    ),
    "forgetPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "استعادة كلمة المرور",
    ),
    "formationDate": MessageLookupByLibrary.simpleMessage("تاريخ التشكيل"),
    "freeLesson": MessageLookupByLibrary.simpleMessage("دروس مقترحة"),
    "freeSummary": MessageLookupByLibrary.simpleMessage(
      "الملازم والكتب المجانية",
    ),
    "fromCommittee": m80,
    "fromLabel": MessageLookupByLibrary.simpleMessage("من"),
    "fullName": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "fullscreen": MessageLookupByLibrary.simpleMessage("ملء الشاشة"),
    "gender": MessageLookupByLibrary.simpleMessage("الجنس"),
    "goals": MessageLookupByLibrary.simpleMessage("الأهداف"),
    "goalsCount": m81,
    "governor": MessageLookupByLibrary.simpleMessage("المحافظة"),
    "guest": MessageLookupByLibrary.simpleMessage("ضيف"),
    "guests": MessageLookupByLibrary.simpleMessage("الضيوف"),
    "hallServices": MessageLookupByLibrary.simpleMessage("خدمات القاعة"),
    "hallServicesHint": MessageLookupByLibrary.simpleMessage(
      "اطلب من الخدمات المساندة ضيافة أو خدمة أخرى.",
    ),
    "haveBeenCreated": MessageLookupByLibrary.simpleMessage("تم إنشاء حسابك"),
    "help": MessageLookupByLibrary.simpleMessage("المساعدة"),
    "helperPhoneText": MessageLookupByLibrary.simpleMessage(
      "يبدأ ب 07 ويحتوي 11 رَقَم",
    ),
    "hidePassword": MessageLookupByLibrary.simpleMessage("إخفاء"),
    "hideSubItems": m82,
    "hijriDate": MessageLookupByLibrary.simpleMessage("هجري"),
    "hmCaughtS": MessageLookupByLibrary.simpleMessage(
      "لا تصويت ولا محاضر ولا مهام بانتظار إجرائك.",
    ),
    "hmCaughtT": MessageLookupByLibrary.simpleMessage("لا شيء بانتظارك"),
    "hmCheckIn": MessageLookupByLibrary.simpleMessage("تسجيل الحضور"),
    "hmEmptyS": MessageLookupByLibrary.simpleMessage(
      "عندما يضيفك أمين سر لجنة، ستظهر هنا اجتماعاتك وتصويتاتك ومحاضرك.",
    ),
    "hmEmptyT": MessageLookupByLibrary.simpleMessage("لا توجد لجان بعد"),
    "hmGoodAfternoon": m83,
    "hmGoodEvening": m84,
    "hmGoodMorning": m85,
    "hmInvited": m86,
    "hmItems": m87,
    "hmJoin": MessageLookupByLibrary.simpleMessage("انضمام عن بعد"),
    "hmLiveFor": m88,
    "hmNeeds": MessageLookupByLibrary.simpleMessage("بانتظارك"),
    "hmNeedsCount": m89,
    "hmNextH": MessageLookupByLibrary.simpleMessage("الاجتماع القادم"),
    "hmNoDue": MessageLookupByLibrary.simpleMessage("بلا موعد نهائي"),
    "hmNotifNew": m90,
    "hmNotifS": MessageLookupByLibrary.simpleMessage("لتصلك أول دعوة فوراً."),
    "hmNotifT": MessageLookupByLibrary.simpleMessage("فعّل الإشعارات"),
    "hmNowH": MessageLookupByLibrary.simpleMessage("يجري الآن"),
    "hmOpenCal": MessageLookupByLibrary.simpleMessage("فتح التقويم"),
    "hmOpenMeeting": MessageLookupByLibrary.simpleMessage("فتح الاجتماع"),
    "hmProfileS": MessageLookupByLibrary.simpleMessage(
      "يستخدم أمين السر اسمك وبريدك لإضافتك.",
    ),
    "hmProfileT": MessageLookupByLibrary.simpleMessage("راجع ملفك الشخصي"),
    "hmRefresh": MessageLookupByLibrary.simpleMessage("تحديث"),
    "hmSeeAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "hmStartingNow": MessageLookupByLibrary.simpleMessage("يبدأ الآن"),
    "hmStartsInHours": m91,
    "hmStartsInMin": m92,
    "hmTaskBy": m93,
    "hmToday": MessageLookupByLibrary.simpleMessage("اليوم"),
    "hmVotesOpen": m94,
    "hmWaitH": MessageLookupByLibrary.simpleMessage("ريثما يتم ذلك"),
    "hmWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "لا اجتماعات في الأيام السبعة القادمة.",
    ),
    "hmWeekH": MessageLookupByLibrary.simpleMessage("هذا الأسبوع"),
    "hmWelcome": m95,
    "hmYouChair": MessageLookupByLibrary.simpleMessage("أنت الرئيس"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "homeAddress": MessageLookupByLibrary.simpleMessage("عنوان المنزل"),
    "homeAttention": MessageLookupByLibrary.simpleMessage("بانتظار إجرائك"),
    "homeCalendar": MessageLookupByLibrary.simpleMessage("التقويم"),
    "homeCaughtSub": MessageLookupByLibrary.simpleMessage(
      "لا تصويت ولا مهام بانتظار إجرائك.",
    ),
    "homeCaughtTitle": MessageLookupByLibrary.simpleMessage("لا شيء بانتظارك"),
    "homeDue": m96,
    "homeEMeet": MessageLookupByLibrary.simpleMessage("الاجتماعات"),
    "homeEMin": MessageLookupByLibrary.simpleMessage("المحاضر"),
    "homeEVote": MessageLookupByLibrary.simpleMessage("التصويت"),
    "homeEmptyHero": MessageLookupByLibrary.simpleMessage("حسابك جاهز."),
    "homeEmptySub": MessageLookupByLibrary.simpleMessage(
      "عندما يضيفك أمين سر لجنة، ستظهر لجنتك هنا مع:",
    ),
    "homeEmptyTitle": MessageLookupByLibrary.simpleMessage("لا توجد لجان بعد"),
    "homeGoodAfternoon": m97,
    "homeGoodEvening": m98,
    "homeGoodMorning": m99,
    "homeH1": MessageLookupByLibrary.simpleMessage("راجع ملفك الشخصي"),
    "homeH1s": MessageLookupByLibrary.simpleMessage(
      "يستخدم أمين السر اسمك وهاتفك وبريدك لإضافتك.",
    ),
    "homeH2": MessageLookupByLibrary.simpleMessage("فعّل الإشعارات"),
    "homeH2s": MessageLookupByLibrary.simpleMessage(
      "لتصلك أول دعوة اجتماع فوراً.",
    ),
    "homeHeldIn": m100,
    "homeHeldOf": m101,
    "homeHelpTitle": MessageLookupByLibrary.simpleMessage("ريثما يتم ذلك"),
    "homeHijri": MessageLookupByLibrary.simpleMessage("التاريخ الهجري"),
    "homeHour": MessageLookupByLibrary.simpleMessage("ساعة"),
    "homeInDays": m102,
    "homeInvited": m103,
    "homeItems": m104,
    "homeLiveFor": m105,
    "homeLiveNow": MessageLookupByLibrary.simpleMessage("مباشر الآن"),
    "homeMeetingVote": MessageLookupByLibrary.simpleMessage("تصويت"),
    "homeMembers": m106,
    "homeMin": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "homeMode": MessageLookupByLibrary.simpleMessage("النوع"),
    "homeMyCommittees": MessageLookupByLibrary.simpleMessage("لجاني"),
    "homeNext": MessageLookupByLibrary.simpleMessage("القادم"),
    "homeNextMeeting": MessageLookupByLibrary.simpleMessage("الاجتماع القادم"),
    "homeNoDue": MessageLookupByLibrary.simpleMessage("بلا موعد"),
    "homeNoMeetingsYear": MessageLookupByLibrary.simpleMessage(
      "لا اجتماعات هذا العام بعد",
    ),
    "homeNoNext": MessageLookupByLibrary.simpleMessage("لا يوجد"),
    "homeNow": MessageLookupByLibrary.simpleMessage("الآن"),
    "homeOpen": MessageLookupByLibrary.simpleMessage("فتح"),
    "homeOpenMeeting": MessageLookupByLibrary.simpleMessage("فتح الاجتماع"),
    "homePlace": MessageLookupByLibrary.simpleMessage("المكان"),
    "homeProduct": MessageLookupByLibrary.simpleMessage(
      "نظام إدارة الاجتماعات",
    ),
    "homeRefresh": MessageLookupByLibrary.simpleMessage("تحديث"),
    "homeStartsIn": MessageLookupByLibrary.simpleMessage("يبدأ بعد"),
    "homeStatCommittees": MessageLookupByLibrary.simpleMessage("لجاني"),
    "homeStatToday": MessageLookupByLibrary.simpleMessage("اجتماعات اليوم"),
    "homeStatWaiting": MessageLookupByLibrary.simpleMessage("بانتظارك"),
    "homeTask": MessageLookupByLibrary.simpleMessage("مهمة"),
    "homeTime": MessageLookupByLibrary.simpleMessage("الوقت"),
    "homeToday": MessageLookupByLibrary.simpleMessage("اليوم"),
    "homeViewAgenda": MessageLookupByLibrary.simpleMessage("جدول الأعمال"),
    "homeVote": MessageLookupByLibrary.simpleMessage("صوّت"),
    "homeVotesOpen": m107,
    "homeWelcome": m108,
    "homeYourRole": m109,
    "homeYourSeat": MessageLookupByLibrary.simpleMessage("مقعدك"),
    "hospitalityDetailsHint": MessageLookupByLibrary.simpleMessage(
      "مثلاً: قهوة وماء الساعة 10:00",
    ),
    "hospitalityFor": m110,
    "host": MessageLookupByLibrary.simpleMessage("مضيف"),
    "hours": MessageLookupByLibrary.simpleMessage("ساعات"),
    "hubAgendaUpdated": MessageLookupByLibrary.simpleMessage(
      "تحديث على جدول الأعمال",
    ),
    "hubAgendaUpdatedBody": m111,
    "hubDecisionPublished": MessageLookupByLibrary.simpleMessage("نُشر قرار"),
    "hubDiscussionClosed": MessageLookupByLibrary.simpleMessage("أُغلق نقاش"),
    "hubDiscussionOpened": MessageLookupByLibrary.simpleMessage("فُتح نقاش"),
    "hubDiscussionUpdated": MessageLookupByLibrary.simpleMessage(
      "تحديث على نقاش",
    ),
    "hubPollClosed": MessageLookupByLibrary.simpleMessage("أُغلق تصويت"),
    "hubPollOpened": MessageLookupByLibrary.simpleMessage("فُتح تصويت"),
    "hubPollPublished": MessageLookupByLibrary.simpleMessage(
      "نُشرت نتيجة تصويت",
    ),
    "hubPollUpdated": MessageLookupByLibrary.simpleMessage("تحديث على تصويت"),
    "iAmNotCurrentlyAMemberOfAnyCommittees":
        MessageLookupByLibrary.simpleMessage("لا توجد لجان منضم لها حالياً"),
    "identityImage": MessageLookupByLibrary.simpleMessage("صورة الهوية"),
    "inHall": m112,
    "interestDeclared": MessageLookupByLibrary.simpleMessage(
      "أفصحت عن تعارض مصالح في هذا البند",
    ),
    "interestNoteHint": MessageLookupByLibrary.simpleMessage(
      "صف التعارض باختصار",
    ),
    "interestNoteOptional": MessageLookupByLibrary.simpleMessage(
      "ملاحظة (اختيارية)",
    ),
    "isSuccess": MessageLookupByLibrary.simpleMessage("نجح!"),
    "is_required": MessageLookupByLibrary.simpleMessage("مطلوب"),
    "itemsCount": m113,
    "join": MessageLookupByLibrary.simpleMessage("انضمام"),
    "joinAsHost": MessageLookupByLibrary.simpleMessage("انضم كمضيف"),
    "joinOnlineHint": MessageLookupByLibrary.simpleMessage(
      "انضم بالصوت والصورة من هنا، وتبقى صفحة الاجتماع أمامك.",
    ),
    "ku": MessageLookupByLibrary.simpleMessage("كردي"),
    "langDatesNote": MessageLookupByLibrary.simpleMessage(
      "تظهر التواريخ بالميلادي والهجري في اللغتين.",
    ),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "lastName": MessageLookupByLibrary.simpleMessage("الاسم الأخير"),
    "lesson": MessageLookupByLibrary.simpleMessage("درس"),
    "listenOnly": MessageLookupByLibrary.simpleMessage("استماع فقط"),
    "liveAskToSpeak": MessageLookupByLibrary.simpleMessage("طلب الكلمة"),
    "liveChangeItem": MessageLookupByLibrary.simpleMessage("تغيير البند"),
    "liveClearScreen": MessageLookupByLibrary.simpleMessage("إخلاء الشاشة"),
    "liveConnected": MessageLookupByLibrary.simpleMessage("مباشر"),
    "liveConnecting": MessageLookupByLibrary.simpleMessage("جارٍ الاتصال…"),
    "liveControls": MessageLookupByLibrary.simpleMessage("التحكم"),
    "liveCurrentItem": MessageLookupByLibrary.simpleMessage("البند المعروض"),
    "liveDisconnected": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "liveEndSpeaker": MessageLookupByLibrary.simpleMessage("إنهاء الكلمة"),
    "liveGiveFloor": MessageLookupByLibrary.simpleMessage("منح الكلمة"),
    "liveMinusMinute": MessageLookupByLibrary.simpleMessage("إنقاص دقيقة"),
    "liveMinutes": m114,
    "liveNextSpeaker": MessageLookupByLibrary.simpleMessage("المتحدث التالي"),
    "liveNoItem": MessageLookupByLibrary.simpleMessage("لا يوجد بند معروض"),
    "liveNoLimit": MessageLookupByLibrary.simpleMessage("بلا حد"),
    "liveNobodySpeaking": MessageLookupByLibrary.simpleMessage(
      "لا أحد يتحدث الآن",
    ),
    "liveNow": MessageLookupByLibrary.simpleMessage("مباشر الآن"),
    "livePause": MessageLookupByLibrary.simpleMessage("إيقاف مؤقت"),
    "livePaused": MessageLookupByLibrary.simpleMessage("متوقف"),
    "livePickItem": MessageLookupByLibrary.simpleMessage("عرض بند على الشاشة"),
    "livePickItemTitle": MessageLookupByLibrary.simpleMessage("البند المعروض"),
    "livePlusMinute": MessageLookupByLibrary.simpleMessage("إضافة دقيقة"),
    "liveQueue": m115,
    "liveReconnecting": MessageLookupByLibrary.simpleMessage(
      "جارٍ إعادة الاتصال…",
    ),
    "liveRemoveFromQueue": MessageLookupByLibrary.simpleMessage(
      "إزالة من قائمة الانتظار",
    ),
    "liveRequestSent": MessageLookupByLibrary.simpleMessage("أُرسل طلبك"),
    "liveReset": MessageLookupByLibrary.simpleMessage("إعادة ضبط"),
    "liveResetDescription": MessageLookupByLibrary.simpleMessage(
      "سيُمسح الوقت المستغرق حتى الآن.",
    ),
    "liveResetTitle": MessageLookupByLibrary.simpleMessage(
      "إعادة ضبط مؤقّت هذا البند؟",
    ),
    "liveSkip": MessageLookupByLibrary.simpleMessage("تخطّي"),
    "liveSkipHint": MessageLookupByLibrary.simpleMessage(
      "يُتجاوز دوره ويُسجَّل الطلب كمتخطّى.",
    ),
    "liveSpeakerLimit": m116,
    "liveSpeakerLimitHint": MessageLookupByLibrary.simpleMessage(
      "يُطبّق على المتحدثين القادمين.",
    ),
    "liveSpeakerLimitTitle": MessageLookupByLibrary.simpleMessage(
      "وقت كل متحدث",
    ),
    "liveSpeaking": MessageLookupByLibrary.simpleMessage("يتحدث الآن"),
    "liveStart": MessageLookupByLibrary.simpleMessage("تشغيل"),
    "liveTapToRetry": MessageLookupByLibrary.simpleMessage(
      "التحديثات المباشرة متوقفة. اضغط لإعادة الاتصال.",
    ),
    "liveUpdates": MessageLookupByLibrary.simpleMessage("التحديثات المباشرة"),
    "liveWithdraw": MessageLookupByLibrary.simpleMessage("سحب الطلب"),
    "liveWithdrawFor": MessageLookupByLibrary.simpleMessage("سحب طلبه"),
    "liveWithdrawForHint": MessageLookupByLibrary.simpleMessage(
      "كأنه سحبه بنفسه، مثلاً عند مغادرته.",
    ),
    "liveYourPlace": m117,
    "liveYourTurn": MessageLookupByLibrary.simpleMessage("الكلمة لك الآن"),
    "loading": MessageLookupByLibrary.simpleMessage("جارٍ التحميل"),
    "location": MessageLookupByLibrary.simpleMessage("الموقع"),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "أدخل بيانات حسابك للوصول إلى لجانك واجتماعاتك.",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "logoutDescription": MessageLookupByLibrary.simpleMessage(
      "ستحتاج لإدخال بياناتك مرة أخرى للدخول.",
    ),
    "logoutQuestion": MessageLookupByLibrary.simpleMessage("تسجيل الخروج؟"),
    "lvAsk": MessageLookupByLibrary.simpleMessage("طلب الكلمة"),
    "lvCancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "lvChairReq": MessageLookupByLibrary.simpleMessage(
      "حضور الرئيس شرط لاكتمال النصاب.",
    ),
    "lvChairReqYou": MessageLookupByLibrary.simpleMessage(
      "حضورك مطلوب لاكتمال النصاب.",
    ),
    "lvChange": MessageLookupByLibrary.simpleMessage("تغيير البند"),
    "lvClear": MessageLookupByLibrary.simpleMessage("إخلاء الشاشة"),
    "lvCollapse": MessageLookupByLibrary.simpleMessage("طيّ اللوحة"),
    "lvConnected": MessageLookupByLibrary.simpleMessage("متصل"),
    "lvDone": MessageLookupByLibrary.simpleMessage("انتهى"),
    "lvEach": m118,
    "lvElapsed": MessageLookupByLibrary.simpleMessage("منقضٍ"),
    "lvEndTurn": MessageLookupByLibrary.simpleMessage("إنهاء الكلمة"),
    "lvGiveFloor": MessageLookupByLibrary.simpleMessage("منح الكلمة"),
    "lvGiveFloorS": m119,
    "lvGiveFloorT": MessageLookupByLibrary.simpleMessage("منح الكلمة"),
    "lvHost": MessageLookupByLibrary.simpleMessage("مضيف"),
    "lvInCall": m120,
    "lvInHall": MessageLookupByLibrary.simpleMessage("في القاعة"),
    "lvInHallN": m121,
    "lvJoin": MessageLookupByLibrary.simpleMessage("انضمام"),
    "lvJoinHost": MessageLookupByLibrary.simpleMessage("انضمام كمضيف"),
    "lvLeft": MessageLookupByLibrary.simpleMessage("متبقٍ"),
    "lvLeftOf": m122,
    "lvLess": MessageLookupByLibrary.simpleMessage("إنقاص دقيقة"),
    "lvLimitHint": MessageLookupByLibrary.simpleMessage(
      "يُطبّق على المتحدثين القادمين.",
    ),
    "lvLimitSub": m123,
    "lvLimitTitle": MessageLookupByLibrary.simpleMessage("وقت كل متحدث"),
    "lvListenOnly": MessageLookupByLibrary.simpleMessage("استماع فقط"),
    "lvLive": MessageLookupByLibrary.simpleMessage("مباشر"),
    "lvMember": MessageLookupByLibrary.simpleMessage("عضو"),
    "lvMet": MessageLookupByLibrary.simpleMessage("مكتمل"),
    "lvMinN": m124,
    "lvMore": MessageLookupByLibrary.simpleMessage("إضافة دقيقة"),
    "lvMoreActions": MessageLookupByLibrary.simpleMessage("إجراءات أخرى"),
    "lvNext": MessageLookupByLibrary.simpleMessage("التالي:"),
    "lvNextSpk": MessageLookupByLibrary.simpleMessage("المتحدث التالي"),
    "lvNoItem": MessageLookupByLibrary.simpleMessage("لا يوجد بند معروض"),
    "lvNoItemSub": MessageLookupByLibrary.simpleMessage(
      "يعرض الرئيس البند الأول عند اكتمال النصاب.",
    ),
    "lvNoLimit": MessageLookupByLibrary.simpleMessage("بلا حد"),
    "lvNoLimitTurn": MessageLookupByLibrary.simpleMessage("بلا حد للوقت"),
    "lvNoRule": MessageLookupByLibrary.simpleMessage(
      "لا توجد قاعدة نصاب لهذه اللجنة.",
    ),
    "lvNobody": MessageLookupByLibrary.simpleMessage("لا أحد يتحدث الآن"),
    "lvNobodySub": MessageLookupByLibrary.simpleMessage(
      "اطلب الكلمة وسيمنحك الرئيس الكلمة حسب الدور.",
    ),
    "lvNotConnected": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "lvNotJoined": MessageLookupByLibrary.simpleMessage("لم تنضم بعد"),
    "lvNotMet": MessageLookupByLibrary.simpleMessage("غير مكتمل"),
    "lvNowOn": MessageLookupByLibrary.simpleMessage("معروض الآن"),
    "lvOf": m125,
    "lvOfShort": MessageLookupByLibrary.simpleMessage("من"),
    "lvOff": MessageLookupByLibrary.simpleMessage(
      "التحديثات المباشرة متوقفة. اضغط لإعادة الاتصال.",
    ),
    "lvOffline": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "lvOnScreen": MessageLookupByLibrary.simpleMessage("البند المعروض"),
    "lvOnline": MessageLookupByLibrary.simpleMessage("الاجتماع عن بعد"),
    "lvOnlineL": MessageLookupByLibrary.simpleMessage("عن بعد"),
    "lvOpen": MessageLookupByLibrary.simpleMessage("فتح"),
    "lvOver": MessageLookupByLibrary.simpleMessage("تجاوز الوقت"),
    "lvPause": MessageLookupByLibrary.simpleMessage("إيقاف"),
    "lvPaused": MessageLookupByLibrary.simpleMessage("متوقف"),
    "lvPerSpk": m126,
    "lvPickSub": MessageLookupByLibrary.simpleMessage(
      "يراه الجميع في القاعة وعن بعد",
    ),
    "lvPickTitle": MessageLookupByLibrary.simpleMessage("البند المعروض"),
    "lvPoo": MessageLookupByLibrary.simpleMessage("نقطة نظام"),
    "lvPresentN": m127,
    "lvPutOn": MessageLookupByLibrary.simpleMessage("عرض بند على الشاشة"),
    "lvPutOnScreen": MessageLookupByLibrary.simpleMessage("عرض على الشاشة"),
    "lvQuorumMet": m128,
    "lvQuorumNotMet": m129,
    "lvQuorumSub": m130,
    "lvReconnecting": MessageLookupByLibrary.simpleMessage(
      "جارٍ إعادة الاتصال…",
    ),
    "lvRemoteN": m131,
    "lvReset": MessageLookupByLibrary.simpleMessage("إعادة ضبط"),
    "lvResetQ": MessageLookupByLibrary.simpleMessage(
      "إعادة ضبط مؤقّت هذا البند؟",
    ),
    "lvResetSub": MessageLookupByLibrary.simpleMessage(
      "سيُمسح الوقت المستغرق حتى الآن.",
    ),
    "lvRetry": MessageLookupByLibrary.simpleMessage("إعادة"),
    "lvRowSub": MessageLookupByLibrary.simpleMessage(
      "نقطة النظام تتقدّم على باقي الطلبات",
    ),
    "lvRowTitle": MessageLookupByLibrary.simpleMessage("طلب الكلمة"),
    "lvRunning": MessageLookupByLibrary.simpleMessage("يعمل"),
    "lvSentWait": MessageLookupByLibrary.simpleMessage(
      "يمنح الرئيس الكلمة حسب الدور.",
    ),
    "lvSet": MessageLookupByLibrary.simpleMessage("حفظ"),
    "lvSkip": MessageLookupByLibrary.simpleMessage("تخطّي"),
    "lvSkipS": MessageLookupByLibrary.simpleMessage(
      "يُتجاوز دوره ويُسجَّل الطلب كمتخطّى.",
    ),
    "lvSpeaking": MessageLookupByLibrary.simpleMessage("يتحدث الآن"),
    "lvStart": MessageLookupByLibrary.simpleMessage("تشغيل"),
    "lvSuspended": MessageLookupByLibrary.simpleMessage("معلّق"),
    "lvTitle": MessageLookupByLibrary.simpleMessage("الجلسة المباشرة"),
    "lvVote": MessageLookupByLibrary.simpleMessage("صوّت"),
    "lvVoteOpened": MessageLookupByLibrary.simpleMessage("فُتح تصويت"),
    "lvWaiting": MessageLookupByLibrary.simpleMessage("قائمة الانتظار"),
    "lvWithdraw": MessageLookupByLibrary.simpleMessage("سحب الطلب"),
    "lvWithdrawFor": MessageLookupByLibrary.simpleMessage("سحب طلبه"),
    "lvWithdrawForS": MessageLookupByLibrary.simpleMessage(
      "كأنه سحبه بنفسه، مثلاً عند مغادرته.",
    ),
    "lvYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "lvYourPlace": m132,
    "lvYourTurn": MessageLookupByLibrary.simpleMessage("الكلمة لك الآن"),
    "lvYourTurnNext": m133,
    "lvYourTurnSub": MessageLookupByLibrary.simpleMessage(
      "تحدّث الآن. يرى الرئيس وقتك.",
    ),
    "lxAddMinute": MessageLookupByLibrary.simpleMessage("إضافة دقيقة"),
    "lxAgenda": MessageLookupByLibrary.simpleMessage("جدول الأعمال"),
    "lxAsk": MessageLookupByLibrary.simpleMessage("طلب الكلمة"),
    "lxBackToLive": MessageLookupByLibrary.simpleMessage("الاجتماع مباشر الآن"),
    "lxBackToLiveSub": MessageLookupByLibrary.simpleMessage(
      "العودة إلى البث المباشر",
    ),
    "lxBackToMeeting": MessageLookupByLibrary.simpleMessage("العودة للاجتماع"),
    "lxCamera": MessageLookupByLibrary.simpleMessage("الكاميرا"),
    "lxCheckIn": MessageLookupByLibrary.simpleMessage(
      "لم تسجّل حضورك في القاعة بعد",
    ),
    "lxClearItem": MessageLookupByLibrary.simpleMessage(
      "إزالة البند من الشاشة",
    ),
    "lxControls": MessageLookupByLibrary.simpleMessage("أدوات الرئاسة"),
    "lxEndSpeaker": MessageLookupByLibrary.simpleMessage("إنهاء كلمة المتحدث"),
    "lxGiveFloor": MessageLookupByLibrary.simpleMessage("منح الكلمة"),
    "lxHallQr": MessageLookupByLibrary.simpleMessage(
      "اعرض رمز القاعة ليسجّل الأعضاء حضورهم",
    ),
    "lxHand": MessageLookupByLibrary.simpleMessage("طلب الكلمة"),
    "lxInCall": m134,
    "lxItemOf": m135,
    "lxLeave": MessageLookupByLibrary.simpleMessage("مغادرة المكالمة"),
    "lxLiveFor": m136,
    "lxMic": MessageLookupByLibrary.simpleMessage("الميكروفون"),
    "lxMore": MessageLookupByLibrary.simpleMessage("المزيد"),
    "lxNext": MessageLookupByLibrary.simpleMessage("التالي"),
    "lxNextItem": MessageLookupByLibrary.simpleMessage("البند التالي"),
    "lxNextSpeaker": MessageLookupByLibrary.simpleMessage("المتحدث التالي"),
    "lxNoLimit": MessageLookupByLibrary.simpleMessage("بلا حد"),
    "lxNotJoined": MessageLookupByLibrary.simpleMessage("لم تنضم بعد"),
    "lxOffline": MessageLookupByLibrary.simpleMessage(
      "توقفت التحديثات المباشرة",
    ),
    "lxOnScreen": MessageLookupByLibrary.simpleMessage("المعروض الآن"),
    "lxPause": MessageLookupByLibrary.simpleMessage("إيقاف مؤقت"),
    "lxPickItem": MessageLookupByLibrary.simpleMessage("اختيار البند المعروض"),
    "lxPlace": m137,
    "lxPlaceSub": MessageLookupByLibrary.simpleMessage(
      "سننبهك عندما يحين دورك",
    ),
    "lxPointOfOrder": MessageLookupByLibrary.simpleMessage("نقطة نظام"),
    "lxPresent": m138,
    "lxQueue": m139,
    "lxRemove": MessageLookupByLibrary.simpleMessage("إزالة من القائمة"),
    "lxRequestSent": MessageLookupByLibrary.simpleMessage("أُرسل طلبك"),
    "lxResetTimer": MessageLookupByLibrary.simpleMessage("إعادة ضبط وقت البند"),
    "lxResume": MessageLookupByLibrary.simpleMessage("استئناف"),
    "lxRetry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "lxRoomOnly": MessageLookupByLibrary.simpleMessage(
      "هذا الاجتماع في القاعة فقط",
    ),
    "lxShare": MessageLookupByLibrary.simpleMessage("مشاركة الشاشة"),
    "lxSkip": MessageLookupByLibrary.simpleMessage("تخطي الآن"),
    "lxSpeakerLimit": MessageLookupByLibrary.simpleMessage("وقت كل متحدث"),
    "lxSpeakingNow": MessageLookupByLibrary.simpleMessage("يتحدث الآن"),
    "lxTakeMinute": MessageLookupByLibrary.simpleMessage("إنقاص دقيقة"),
    "lxVideo": MessageLookupByLibrary.simpleMessage("مكالمة الفيديو"),
    "lxVoteNow": MessageLookupByLibrary.simpleMessage("صوّت الآن"),
    "lxVoteOpen": MessageLookupByLibrary.simpleMessage("تصويت مفتوح"),
    "lxVoteOpened": m140,
    "lxWaiting": MessageLookupByLibrary.simpleMessage("بانتظار الكلمة"),
    "lxYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "lxYourTurn": MessageLookupByLibrary.simpleMessage("الكلمة لك الآن"),
    "lxYourTurnNoLimit": MessageLookupByLibrary.simpleMessage(
      "سينهي الرئيس دورك",
    ),
    "lxYourTurnSub": MessageLookupByLibrary.simpleMessage("الوقت المتبقي لك"),
    "mail": MessageLookupByLibrary.simpleMessage("ذكر"),
    "max": MessageLookupByLibrary.simpleMessage("الأقصى"),
    "meeting": MessageLookupByLibrary.simpleMessage("الاجتماع"),
    "meetingModeHybrid": MessageLookupByLibrary.simpleMessage(
      "هجين (حضوري وعن بُعد)",
    ),
    "meetingModeInPerson": MessageLookupByLibrary.simpleMessage("حضوري"),
    "meetingModeOnline": MessageLookupByLibrary.simpleMessage("عن بُعد"),
    "meetingRunningNow": MessageLookupByLibrary.simpleMessage(
      "الاجتماع جارٍ الآن",
    ),
    "meetings": MessageLookupByLibrary.simpleMessage("الاجتماعات"),
    "meetingsBehind": MessageLookupByLibrary.simpleMessage("متأخر"),
    "meetingsCount": m141,
    "meetingsHeld": MessageLookupByLibrary.simpleMessage("منعقدة"),
    "meetingsMinimum": MessageLookupByLibrary.simpleMessage(
      "الحد الأدنى السنوي",
    ),
    "meetingsMissing": m142,
    "meetingsOnTrack": MessageLookupByLibrary.simpleMessage("على المسار"),
    "meetingsScheduledLabel": MessageLookupByLibrary.simpleMessage("مجدولة"),
    "meetingsShort": MessageLookupByLibrary.simpleMessage("دون الحد"),
    "meetingsThisYear": MessageLookupByLibrary.simpleMessage(
      "اجتماعات هذا العام",
    ),
    "member": MessageLookupByLibrary.simpleMessage("عضو"),
    "members": MessageLookupByLibrary.simpleMessage("الأعضاء"),
    "membersAtLimit": m143,
    "membersAtRisk": MessageLookupByLibrary.simpleMessage(
      "أعضاء معرّضون للتجاوز",
    ),
    "membersCount": m144,
    "mgAbsSent": MessageLookupByLibrary.simpleMessage("تم إرسال اعتذارك"),
    "mgAbsState": m145,
    "mgAbsSub": m146,
    "mgAbsSubNoName": MessageLookupByLibrary.simpleMessage(
      "سيصل اعتذارك إلى رئيس اللجنة.",
    ),
    "mgAbsTitle": MessageLookupByLibrary.simpleMessage("لن تتمكن من الحضور؟"),
    "mgAbsent": MessageLookupByLibrary.simpleMessage("غائب"),
    "mgAgendaFullN": m147,
    "mgAgendaN": m148,
    "mgAskedExcuse": MessageLookupByLibrary.simpleMessage("طلب الاعتذار"),
    "mgAttended": MessageLookupByLibrary.simpleMessage("حضر"),
    "mgAttendedOf": m149,
    "mgAttendedOnline": MessageLookupByLibrary.simpleMessage("حضر عن بعد"),
    "mgCancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "mgCantAttend": MessageLookupByLibrary.simpleMessage("لن أتمكن من الحضور"),
    "mgCheckIn": MessageLookupByLibrary.simpleMessage("تسجيل الحضور"),
    "mgCheckedIn": MessageLookupByLibrary.simpleMessage("سجّل حضوره"),
    "mgCheckedInAt": m150,
    "mgCommentsN": m151,
    "mgDiscussions": MessageLookupByLibrary.simpleMessage("النقاشات"),
    "mgDownloadMinutes": MessageLookupByLibrary.simpleMessage("تنزيل المحضر"),
    "mgDurH": m152,
    "mgDurHM": m153,
    "mgDurM": m154,
    "mgEnded": MessageLookupByLibrary.simpleMessage("انتهى"),
    "mgEndedFor": m155,
    "mgExcused": MessageLookupByLibrary.simpleMessage("معتذر"),
    "mgFilesN": m156,
    "mgGuest": MessageLookupByLibrary.simpleMessage("ضيف"),
    "mgInvited": MessageLookupByLibrary.simpleMessage("مدعو"),
    "mgItemN": m157,
    "mgJoin": MessageLookupByLibrary.simpleMessage("انضمام عن بعد"),
    "mgJoinHost": MessageLookupByLibrary.simpleMessage("استضافة عن بعد"),
    "mgLive": MessageLookupByLibrary.simpleMessage("مباشر الآن"),
    "mgMin": m158,
    "mgModeHybrid": MessageLookupByLibrary.simpleMessage(
      "مختلط · في القاعة وعن بعد",
    ),
    "mgModeInPerson": MessageLookupByLibrary.simpleMessage("في القاعة"),
    "mgModeOnline": MessageLookupByLibrary.simpleMessage("عن بعد"),
    "mgMore": MessageLookupByLibrary.simpleMessage("خيارات أخرى"),
    "mgNoAgenda": MessageLookupByLibrary.simpleMessage(
      "لا يوجد جدول أعمال بعد",
    ),
    "mgNoAgendaSub": MessageLookupByLibrary.simpleMessage(
      "سيضيف أمين السر البنود.",
    ),
    "mgNoFiles": MessageLookupByLibrary.simpleMessage("لا توجد ملفات بعد"),
    "mgNoFilesSub": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا ملفات الاجتماع.",
    ),
    "mgNoPeople": MessageLookupByLibrary.simpleMessage("لم تتم دعوة أحد بعد"),
    "mgNoRecords": MessageLookupByLibrary.simpleMessage(
      "لا يوجد محضر أو قرارات بعد",
    ),
    "mgNoTools": MessageLookupByLibrary.simpleMessage("لا شيء بانتظارك الآن"),
    "mgNotPublished": MessageLookupByLibrary.simpleMessage("لم يُنشر بعد"),
    "mgOnline": MessageLookupByLibrary.simpleMessage("عن بعد"),
    "mgPeopleN": m159,
    "mgQuorum": MessageLookupByLibrary.simpleMessage("النصاب"),
    "mgQuorumMet": MessageLookupByLibrary.simpleMessage("النصاب مكتمل"),
    "mgQuorumNotMet": MessageLookupByLibrary.simpleMessage("النصاب غير مكتمل"),
    "mgReason": MessageLookupByLibrary.simpleMessage("السبب"),
    "mgReasonHint": MessageLookupByLibrary.simpleMessage("مثال: سفر عمل"),
    "mgRecords": MessageLookupByLibrary.simpleMessage("المحضر والقرارات"),
    "mgRequests": MessageLookupByLibrary.simpleMessage("مقترحات البنود"),
    "mgSections": MessageLookupByLibrary.simpleMessage("أقسام الاجتماع"),
    "mgSendAbs": MessageLookupByLibrary.simpleMessage("إرسال الاعتذار"),
    "mgShowQr": MessageLookupByLibrary.simpleMessage("عرض الرمز"),
    "mgStartingNow": MessageLookupByLibrary.simpleMessage("يبدأ الآن"),
    "mgStartsInDays": m160,
    "mgStartsInHours": m161,
    "mgStartsInMin": m162,
    "mgSubItems": MessageLookupByLibrary.simpleMessage("البنود الفرعية"),
    "mgSubItemsN": m163,
    "mgSuggestedGuest": MessageLookupByLibrary.simpleMessage("ضيف مقترح"),
    "mgTools": MessageLookupByLibrary.simpleMessage("أدوات الاجتماع"),
    "mgVotes": MessageLookupByLibrary.simpleMessage("التصويتات"),
    "mgYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "middleName": MessageLookupByLibrary.simpleMessage("الاسم الأوسط"),
    "min": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "minutes": MessageLookupByLibrary.simpleMessage("دقائق"),
    "minutesAnswerBy": m164,
    "minutesAnswersClosed": MessageLookupByLibrary.simpleMessage(
      "انتهى موعد الرد على المحضر.",
    ),
    "minutesApprovals": MessageLookupByLibrary.simpleMessage("ردود الأعضاء"),
    "minutesApprovedDone": MessageLookupByLibrary.simpleMessage(
      "تم اعتماد المحضر",
    ),
    "minutesApprovedOf": m165,
    "minutesChairLast": MessageLookupByLibrary.simpleMessage(
      "يعتمد الرئيس المحضر بعد بقية الأعضاء.",
    ),
    "minutesChairWaits": MessageLookupByLibrary.simpleMessage(
      "يمكنك الاعتماد بعد أن يرد بقية الأعضاء، ويمكنك الرفض في أي وقت.",
    ),
    "minutesConfirmed": MessageLookupByLibrary.simpleMessage("معتمد"),
    "minutesRejectedCount": m166,
    "minutesRejectedDone": MessageLookupByLibrary.simpleMessage(
      "تم إرسال الرفض",
    ),
    "minutesUnderReview": MessageLookupByLibrary.simpleMessage("قيد المراجعة"),
    "moreOptions": MessageLookupByLibrary.simpleMessage("خيارات أخرى"),
    "mtAbsent": MessageLookupByLibrary.simpleMessage("غائب"),
    "mtAgenda": MessageLookupByLibrary.simpleMessage("الجدول"),
    "mtAskExcused": MessageLookupByLibrary.simpleMessage("اطلب اعتذارًا"),
    "mtAttendance": MessageLookupByLibrary.simpleMessage("الحضور"),
    "mtAttended": MessageLookupByLibrary.simpleMessage("حضروا"),
    "mtAttendedL": MessageLookupByLibrary.simpleMessage("حضر"),
    "mtAttendees": MessageLookupByLibrary.simpleMessage("الحضور"),
    "mtCantAttend": MessageLookupByLibrary.simpleMessage("لا تستطيع الحضور؟"),
    "mtCheckIn": MessageLookupByLibrary.simpleMessage("تسجيل الحضور"),
    "mtCheckedIn": m167,
    "mtCheckedInL": MessageLookupByLibrary.simpleMessage("سجّلوا الحضور"),
    "mtComments": m168,
    "mtDecisions": MessageLookupByLibrary.simpleMessage("القرارات"),
    "mtDecisionsN": m169,
    "mtDiscussions": MessageLookupByLibrary.simpleMessage("النقاشات"),
    "mtDownload": MessageLookupByLibrary.simpleMessage("تنزيل"),
    "mtDurHm": m170,
    "mtEnds": MessageLookupByLibrary.simpleMessage("ينتهي"),
    "mtExcuseState": MessageLookupByLibrary.simpleMessage("طلب اعتذارك"),
    "mtExcused": MessageLookupByLibrary.simpleMessage("معتذر"),
    "mtFiles": MessageLookupByLibrary.simpleMessage("الملفات"),
    "mtFirstUp": MessageLookupByLibrary.simpleMessage("البند الأول"),
    "mtGuests": MessageLookupByLibrary.simpleMessage("الضيوف"),
    "mtHallQr": MessageLookupByLibrary.simpleMessage("عرض رمز القاعة"),
    "mtHours": m171,
    "mtInHall": MessageLookupByLibrary.simpleMessage("في القاعة"),
    "mtInvitedN": m172,
    "mtItems": m173,
    "mtJoinHost": MessageLookupByLibrary.simpleMessage("انضمام كمضيف"),
    "mtJoinOnline": MessageLookupByLibrary.simpleMessage("انضمام عن بعد"),
    "mtLive": MessageLookupByLibrary.simpleMessage("منعقد الآن"),
    "mtLiveFor": MessageLookupByLibrary.simpleMessage("منعقد منذ"),
    "mtManage": MessageLookupByLibrary.simpleMessage("إدارة"),
    "mtManageTab": MessageLookupByLibrary.simpleMessage("الإدارة"),
    "mtMembers": MessageLookupByLibrary.simpleMessage("الأعضاء"),
    "mtMins": m174,
    "mtMinutes": MessageLookupByLibrary.simpleMessage("المحضر"),
    "mtMode": MessageLookupByLibrary.simpleMessage("النوع"),
    "mtNeedsYou": MessageLookupByLibrary.simpleMessage("بانتظارك"),
    "mtNoAgenda": MessageLookupByLibrary.simpleMessage(
      "لا يوجد جدول أعمال بعد",
    ),
    "mtNoAgendaSub": MessageLookupByLibrary.simpleMessage(
      "تظهر البنود هنا عندما يضيفها أمين السر.",
    ),
    "mtNoDecisions": MessageLookupByLibrary.simpleMessage("لا قرارات بعد"),
    "mtNoFiles": MessageLookupByLibrary.simpleMessage("لا توجد ملفات بعد"),
    "mtNoFilesSub": MessageLookupByLibrary.simpleMessage(
      "تظهر أوراق الاجتماع هنا عند مشاركتها.",
    ),
    "mtNoMinutes": MessageLookupByLibrary.simpleMessage("المحضر غير جاهز بعد"),
    "mtNoPeople": MessageLookupByLibrary.simpleMessage("لا يوجد مدعوون بعد"),
    "mtNoPlace": MessageLookupByLibrary.simpleMessage("لم يُحدَّد بعد"),
    "mtNoRequests": MessageLookupByLibrary.simpleMessage("لا شيء بانتظارك"),
    "mtNoRequestsSub": MessageLookupByLibrary.simpleMessage(
      "تظهر طلبات هذا الاجتماع هنا.",
    ),
    "mtNoVotes": MessageLookupByLibrary.simpleMessage(
      "لا تصويتات في هذا الاجتماع",
    ),
    "mtNoVotesSub": MessageLookupByLibrary.simpleMessage(
      "تظهر التصويتات هنا عندما يضيفها أمين السر.",
    ),
    "mtNotPublished": MessageLookupByLibrary.simpleMessage("غير منشور"),
    "mtNotYet": MessageLookupByLibrary.simpleMessage("لم يسجّل"),
    "mtNowOn": MessageLookupByLibrary.simpleMessage("الآن"),
    "mtOnline": MessageLookupByLibrary.simpleMessage("عن بعد"),
    "mtPeople": MessageLookupByLibrary.simpleMessage("الحضور"),
    "mtPlace": MessageLookupByLibrary.simpleMessage("المكان"),
    "mtPollClosed": MessageLookupByLibrary.simpleMessage("مغلق"),
    "mtPollOpen": MessageLookupByLibrary.simpleMessage("مفتوح الآن"),
    "mtPollPending": MessageLookupByLibrary.simpleMessage("لم يُفتح بعد"),
    "mtPresent": MessageLookupByLibrary.simpleMessage("حاضرون"),
    "mtRequestsN": m175,
    "mtResults": MessageLookupByLibrary.simpleMessage("النتائج"),
    "mtReview": MessageLookupByLibrary.simpleMessage("مراجعة"),
    "mtSections": MessageLookupByLibrary.simpleMessage("أقسام الاجتماع"),
    "mtSignMinutes": MessageLookupByLibrary.simpleMessage("توقيع المحضر"),
    "mtStarts": MessageLookupByLibrary.simpleMessage("يبدأ"),
    "mtStartsIn": MessageLookupByLibrary.simpleMessage("يبدأ بعد"),
    "mtStatus": MessageLookupByLibrary.simpleMessage("الحالة"),
    "mtSuggested": MessageLookupByLibrary.simpleMessage("مقترح"),
    "mtToday": MessageLookupByLibrary.simpleMessage("اليوم"),
    "mtTomorrow": MessageLookupByLibrary.simpleMessage("غدًا"),
    "mtUnitDay": m176,
    "mtUnitHour": m177,
    "mtUnitMin": m178,
    "mtView": MessageLookupByLibrary.simpleMessage("عرض"),
    "mtViewMinutes": MessageLookupByLibrary.simpleMessage("عرض المحضر"),
    "mtVoteNow": MessageLookupByLibrary.simpleMessage("صوّت الآن"),
    "mtVotes": MessageLookupByLibrary.simpleMessage("التصويت"),
    "mtVotesNote": MessageLookupByLibrary.simpleMessage(
      "يُفتح كل تصويت عندما يصل الرئيس إلى بنده، وسيصلك إشعار.",
    ),
    "mtYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "mtYouVoted": m179,
    "muteMic": MessageLookupByLibrary.simpleMessage("كتم الميكروفون"),
    "myAttendance": MessageLookupByLibrary.simpleMessage("حضوري"),
    "myComment": MessageLookupByLibrary.simpleMessage("تعليقي"),
    "myInfo": MessageLookupByLibrary.simpleMessage("معلوماتي"),
    "myLocation": MessageLookupByLibrary.simpleMessage("موقعي الحالي"),
    "myOrder": MessageLookupByLibrary.simpleMessage("طلباتي"),
    "myOrders": MessageLookupByLibrary.simpleMessage("طلباتي"),
    "myProposals": m180,
    "myTasks": MessageLookupByLibrary.simpleMessage("مهامي"),
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "nameEmpty": MessageLookupByLibrary.simpleMessage("حقل الاسم مطلوب"),
    "navCalendar": MessageLookupByLibrary.simpleMessage("التقويم"),
    "navCommittees": MessageLookupByLibrary.simpleMessage("لجاني"),
    "navHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "navMain": MessageLookupByLibrary.simpleMessage("التنقل الرئيسي"),
    "navMyProfile": MessageLookupByLibrary.simpleMessage("ملفي الشخصي"),
    "navSettings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "need11": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون رقم الهاتف مكونًا من 11 رقمًا",
    ),
    "need8": MessageLookupByLibrary.simpleMessage(
      "يجب أن تحتوي كلمة المرور على 8 أحرف وأرقام على الأقل",
    ),
    "needLogin": MessageLookupByLibrary.simpleMessage(
      "للمتابعة يرجى تسجيل الدخول",
    ),
    "newPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "newPasswordTitle": MessageLookupByLibrary.simpleMessage("كلمة مرور جديدة"),
    "new_arrival": MessageLookupByLibrary.simpleMessage("وصول جديد"),
    "new_check_email": MessageLookupByLibrary.simpleMessage(
      "تحقق من بريدك الإلكتروني للحصول على رابط التأكيد",
    ),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "nfAll": MessageLookupByLibrary.simpleMessage("الكل"),
    "nfEmptyS": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا التصويتات والإشارات والمحاضر والمهام الجديدة.",
    ),
    "nfEmptyT": MessageLookupByLibrary.simpleMessage("لا جديد لديك"),
    "nfErrT": MessageLookupByLibrary.simpleMessage("تعذّر تحميل الإشعارات"),
    "nfLoading": MessageLookupByLibrary.simpleMessage("جارٍ تحميل الإشعارات"),
    "nfMarkAll": MessageLookupByLibrary.simpleMessage("تعليم الكل كمقروء"),
    "nfMinutes": MessageLookupByLibrary.simpleMessage("المحاضر"),
    "nfOlder": MessageLookupByLibrary.simpleMessage("سابقاً"),
    "nfOpen": MessageLookupByLibrary.simpleMessage("فتح"),
    "nfOpenCommittee": MessageLookupByLibrary.simpleMessage("فتح اللجنة"),
    "nfOpenDecision": MessageLookupByLibrary.simpleMessage("فتح القرار"),
    "nfOpenMeeting": MessageLookupByLibrary.simpleMessage("فتح الاجتماع"),
    "nfOpenRecs": MessageLookupByLibrary.simpleMessage("فتح التوصيات"),
    "nfTasks": MessageLookupByLibrary.simpleMessage("المهام"),
    "nfTitle": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "nfUnread": MessageLookupByLibrary.simpleMessage("غير مقروء"),
    "nfVotes": MessageLookupByLibrary.simpleMessage("التصويت"),
    "noAgendaYet": MessageLookupByLibrary.simpleMessage(
      "لم يُضف جدول الأعمال بعد",
    ),
    "noAgendaYetDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر البنود هنا فور إضافتها، ويمكنك التعليق على كل بند.",
    ),
    "noCirculations": MessageLookupByLibrary.simpleMessage(
      "لا توجد قرارات بالتمرير",
    ),
    "noCirculationsDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا القرارات التي يطرحها أمين السر للتصويت.",
    ),
    "noCommitteeDescription": MessageLookupByLibrary.simpleMessage(
      "لا يوجد وصف مسجّل لهذه اللجنة.",
    ),
    "noCommitteeStatement": MessageLookupByLibrary.simpleMessage(
      "لا يوجد بيان مسجّل لهذه اللجنة.",
    ),
    "noCommitteesDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا اللجان فور إضافتك إليها. اسحب الشاشة للأسفل للتحديث.",
    ),
    "noComplianceRule": MessageLookupByLibrary.simpleMessage(
      "لا توجد قاعدة حضور لهذه اللجنة.",
    ),
    "noDeadline": MessageLookupByLibrary.simpleMessage("بلا موعد نهائي"),
    "noDelegationCandidates": MessageLookupByLibrary.simpleMessage(
      "لا يوجد أعضاء آخرون في هذه اللجنة.",
    ),
    "noDelegations": MessageLookupByLibrary.simpleMessage("لا توجد تفويضات"),
    "noDelegationsDescription": MessageLookupByLibrary.simpleMessage(
      "فوّض صفتك لعضو آخر لفترة محددة، مثلاً قبل السفر.",
    ),
    "noDocumentsYet": MessageLookupByLibrary.simpleMessage("لا توجد وثائق بعد"),
    "noDocumentsYetDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا وثائق اللجنة عند إضافتها.",
    ),
    "noGoalsYet": MessageLookupByLibrary.simpleMessage("لم تُحدَّد أهداف بعد"),
    "noGoalsYetDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا أهداف اللجنة ومهامها عند إضافتها.",
    ),
    "noInternet": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصالك بالإنترنت",
    ),
    "noMeetingsThisDay": MessageLookupByLibrary.simpleMessage(
      "لا اجتماعات في هذا اليوم",
    ),
    "noMeetingsThisDayHint": MessageLookupByLibrary.simpleMessage(
      "الأيام التي فيها اجتماعات معلّمة بنقطة بنفسجية.",
    ),
    "noNotifications": MessageLookupByLibrary.simpleMessage("لا توجد إشعارات"),
    "noNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا الإشعارات فور وصولها. اسحب للأسفل للتحديث.",
    ),
    "noRecommendations": MessageLookupByLibrary.simpleMessage("لا توجد توصيات"),
    "noRecommendationsDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا التوصيات المرفوعة من هذه اللجنة أو إليها.",
    ),
    "noSubCommittees": MessageLookupByLibrary.simpleMessage(
      "ليس لهذه اللجنة لجنة أم ولا لجان فرعية.",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage("لا توجد مهام"),
    "noTasksForDecision": MessageLookupByLibrary.simpleMessage(
      "لا مهام مرتبطة بعد",
    ),
    "noVoters": MessageLookupByLibrary.simpleMessage("لم يختره أحد"),
    "noVotesForMeeting": MessageLookupByLibrary.simpleMessage(
      "لا توجد تصويتات لهذا الاجتماع",
    ),
    "noVotesForMeetingDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا الاستطلاعات عند فتحها، ونتائجها بعد نشرها.",
    ),
    "noVotesPending": MessageLookupByLibrary.simpleMessage(
      "لا تصويتات بانتظارك",
    ),
    "noWorkload": MessageLookupByLibrary.simpleMessage("لا توجد مهام بعد"),
    "noWorkloadDescription": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا المهام المنشورة والمسندة في هذه اللجنة.",
    ),
    "notACirculationVoter": MessageLookupByLibrary.simpleMessage(
      "لست من المصوّتين على هذا القرار.",
    ),
    "notAnsweredYet": MessageLookupByLibrary.simpleMessage("لم يرد بعد"),
    "notConnected": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "notLoggedIn": MessageLookupByLibrary.simpleMessage(
      "المستخدم الحالي لم يسجل الدخول",
    ),
    "notVotedYet": MessageLookupByLibrary.simpleMessage("لم يصوّت"),
    "notVotedYetCount": m181,
    "notYet": MessageLookupByLibrary.simpleMessage("ليس بعد"),
    "noteCannotHear": MessageLookupByLibrary.simpleMessage("لا أسمع"),
    "noteCannotSee": MessageLookupByLibrary.simpleMessage("لا أرى الشاشة"),
    "noteNeedHelp": MessageLookupByLibrary.simpleMessage("أحتاج مساعدة"),
    "notification": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "notifications": MessageLookupByLibrary.simpleMessage("إشعارات"),
    "ntAllSeen": MessageLookupByLibrary.simpleMessage("عُلّمت كلها كمقروءة"),
    "ntCaughtUp": MessageLookupByLibrary.simpleMessage("لا جديد"),
    "ntEmptyS": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا الإشعارات فور وصولها.",
    ),
    "ntLoadT": MessageLookupByLibrary.simpleMessage(
      "جارٍ التحقق من الإشعارات الجديدة",
    ),
    "ntNew": MessageLookupByLibrary.simpleMessage("جديد"),
    "ntNewN": m182,
    "ntNothingNew": MessageLookupByLibrary.simpleMessage("لا إشعارات بعد"),
    "ntNow": MessageLookupByLibrary.simpleMessage("الآن"),
    "ntPull": MessageLookupByLibrary.simpleMessage("اسحب للأسفل للتحديث"),
    "ntUpdating": MessageLookupByLibrary.simpleMessage("جارٍ التحديث…"),
    "ntWeekN": m183,
    "numberOfPeople": MessageLookupByLibrary.simpleMessage("عدد الأشخاص"),
    "numberPhone": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "offer": MessageLookupByLibrary.simpleMessage("عرض"),
    "ok": MessageLookupByLibrary.simpleMessage("حسناً"),
    "onlineMeeting": MessageLookupByLibrary.simpleMessage("الاجتماع الأونلاين"),
    "oops": MessageLookupByLibrary.simpleMessage("حدث خطأ ما!"),
    "openMinutes": MessageLookupByLibrary.simpleMessage("فتح المحضر"),
    "or": MessageLookupByLibrary.simpleMessage("أو"),
    "order_summary": MessageLookupByLibrary.simpleMessage("ملخص الطلب"),
    "other": MessageLookupByLibrary.simpleMessage("آخر"),
    "otpSentTo": MessageLookupByLibrary.simpleMessage(
      "أرسلنا الرمز برسالة نصية إلى",
    ),
    "parentCommittee": MessageLookupByLibrary.simpleMessage("اللجنة الأم"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordEmpty": MessageLookupByLibrary.simpleMessage(
      "حقل كلمة المرور مطلوب",
    ),
    "passwordNotMatch": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور غير متطابقة",
    ),
    "passwordReset": MessageLookupByLibrary.simpleMessage(
      "تم إعادة تعيين كلمة المرور الخاصة بك!",
    ),
    "paymentFailed": MessageLookupByLibrary.simpleMessage("فشل الدفع"),
    "paymentMethod": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "payment_summary": MessageLookupByLibrary.simpleMessage("ملخص الدفع"),
    "pending": MessageLookupByLibrary.simpleMessage("معلقة"),
    "pendingCount": m184,
    "pfAddress": MessageLookupByLibrary.simpleMessage("العنوان"),
    "pfAuto": MessageLookupByLibrary.simpleMessage("تلقائي"),
    "pfBirthday": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "pfEmail": MessageLookupByLibrary.simpleMessage("البريد الوظيفي"),
    "pfLocked": MessageLookupByLibrary.simpleMessage("تدير جهتك هذه البيانات."),
    "pfLogout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "pfMale": MessageLookupByLibrary.simpleMessage("ذكر"),
    "pfMobile": MessageLookupByLibrary.simpleMessage("الجوال"),
    "pfName": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "pfNotif": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "pfOutT": MessageLookupByLibrary.simpleMessage("هل تريد تسجيل الخروج؟"),
    "pfPhoto": MessageLookupByLibrary.simpleMessage("تغيير الصورة"),
    "pfPush": MessageLookupByLibrary.simpleMessage("إشعارات الهاتف"),
    "pfPushS": MessageLookupByLibrary.simpleMessage(
      "التصويت والإشارات والتذكيرات",
    ),
    "pfSave": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
    "pfSaved": MessageLookupByLibrary.simpleMessage("تم حفظ الملف الشخصي"),
    "pfTerms": MessageLookupByLibrary.simpleMessage("شروط الاستخدام والخصوصية"),
    "pfVersion": m185,
    "phoneCall": MessageLookupByLibrary.simpleMessage("اتصال هاتفي"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "phoneNumberCanNotBeChange": MessageLookupByLibrary.simpleMessage(
      "لا يمكن تغيير رقم الهاتف",
    ),
    "phoneNumberEmpty": MessageLookupByLibrary.simpleMessage(
      "حقل رقم الهاتف مطلوب",
    ),
    "phoneSms": MessageLookupByLibrary.simpleMessage("رسالة نصية على الهاتف"),
    "planned": MessageLookupByLibrary.simpleMessage("جاهزة"),
    "pleasCreateAccount": MessageLookupByLibrary.simpleMessage(
      "يرجى إنشاء حساب",
    ),
    "pleasSetYourAddress": MessageLookupByLibrary.simpleMessage(
      "الرجاء تعيين عنوانك",
    ),
    "pointOfOrder": MessageLookupByLibrary.simpleMessage("نقطة نظام"),
    "policy": MessageLookupByLibrary.simpleMessage("سياسة الاستخدام والخصوصية"),
    "policyJust": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "pollNotOpenYet": MessageLookupByLibrary.simpleMessage("لم يُفتح بعد"),
    "pollOutcomePassed": MessageLookupByLibrary.simpleMessage("ناجح"),
    "pollOutcomeRejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "pollOutcomeTied": MessageLookupByLibrary.simpleMessage("متعادل"),
    "polls": MessageLookupByLibrary.simpleMessage("الاستطلاعات"),
    "postponed": MessageLookupByLibrary.simpleMessage("مؤجلة"),
    "poweredByCoretech": MessageLookupByLibrary.simpleMessage(
      "صمم بواسطة CORETECH",
    ),
    "preferences": MessageLookupByLibrary.simpleMessage("التفضيلات"),
    "price": MessageLookupByLibrary.simpleMessage("السعر"),
    "processing": MessageLookupByLibrary.simpleMessage("معالجة"),
    "product": MessageLookupByLibrary.simpleMessage("منتج"),
    "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "profileImage": MessageLookupByLibrary.simpleMessage("صورة شخصية"),
    "proposalAccepted": MessageLookupByLibrary.simpleMessage(
      "تم قبول الاقتراح",
    ),
    "proposalNoteHint": MessageLookupByLibrary.simpleMessage(
      "الخلفية وسبب الأهمية…",
    ),
    "proposalNoteOptional": MessageLookupByLibrary.simpleMessage(
      "تفاصيل (اختيارية)",
    ),
    "proposalRejected": MessageLookupByLibrary.simpleMessage("تم رفض الاقتراح"),
    "proposalSent": MessageLookupByLibrary.simpleMessage("أُرسل اقتراحك"),
    "proposalTitle": MessageLookupByLibrary.simpleMessage("عنوان البند"),
    "proposalTitleHint": MessageLookupByLibrary.simpleMessage(
      "ما الذي تريد مناقشته؟",
    ),
    "proposeItem": MessageLookupByLibrary.simpleMessage("اقتراح بند"),
    "proposeItemHint": MessageLookupByLibrary.simpleMessage(
      "يراجعه أمين السر وقد يضيفه إلى جدول الأعمال.",
    ),
    "published": MessageLookupByLibrary.simpleMessage("منشورة"),
    "publishedResults": MessageLookupByLibrary.simpleMessage(
      "النتائج المنشورة",
    ),
    "quantity": MessageLookupByLibrary.simpleMessage("الكمية"),
    "quickMessage": MessageLookupByLibrary.simpleMessage("رسالة سريعة للمدير"),
    "quorumChairRequired": MessageLookupByLibrary.simpleMessage(
      "حضور الرئيس شرط لاكتمال النصاب.",
    ),
    "quorumChairRequiredYou": MessageLookupByLibrary.simpleMessage(
      "حضورك مطلوب لاكتمال النصاب.",
    ),
    "quorumMet": m186,
    "quorumNotMet": m187,
    "quorumPresentOfRequired": m188,
    "quorumProxies": m189,
    "quorumRecordedAt": m190,
    "quorumRuleCount": m191,
    "quorumRulePercent": m192,
    "quorumSplit": m193,
    "quorumStatusMet": MessageLookupByLibrary.simpleMessage("مكتمل"),
    "quorumStatusNotMet": MessageLookupByLibrary.simpleMessage("غير مكتمل"),
    "quorumTitle": MessageLookupByLibrary.simpleMessage("النصاب"),
    "raise": MessageLookupByLibrary.simpleMessage("رفع"),
    "raiseRecommendation": MessageLookupByLibrary.simpleMessage("رفع توصية"),
    "raisedBy": m194,
    "rated": MessageLookupByLibrary.simpleMessage("تم التقييم"),
    "rcApprovals": MessageLookupByLibrary.simpleMessage("الموافقات"),
    "rcApprove": MessageLookupByLibrary.simpleMessage("موافقة"),
    "rcApprovedOf": m195,
    "rcChange": MessageLookupByLibrary.simpleMessage("تغيير ردّي"),
    "rcConfirmed": MessageLookupByLibrary.simpleMessage("اعتُمد المحضر"),
    "rcDecisions": MessageLookupByLibrary.simpleMessage("القرارات"),
    "rcHeld": m196,
    "rcLoadFail": MessageLookupByLibrary.simpleMessage("تعذّر تحميل الموافقات"),
    "rcNoFile": MessageLookupByLibrary.simpleMessage("الملف غير جاهز بعد"),
    "rcNoMinutes": MessageLookupByLibrary.simpleMessage("لا يوجد محضر بعد"),
    "rcNoMinutesSub": MessageLookupByLibrary.simpleMessage(
      "يظهر المحضر هنا بعد أن يشاركه أمين السر.",
    ),
    "rcOfN": m197,
    "rcRejectGo": MessageLookupByLibrary.simpleMessage("إرسال الرفض"),
    "rcRejectH": MessageLookupByLibrary.simpleMessage(
      "مثال: البند 3 لا يذكر الأتعاب",
    ),
    "rcRejectL": MessageLookupByLibrary.simpleMessage("ما الذي يجب تعديله؟"),
    "rcRejectS": MessageLookupByLibrary.simpleMessage(
      "سيرى الرئيس وأمين السر ملاحظتك.",
    ),
    "rcRejectT": MessageLookupByLibrary.simpleMessage("رفض المحضر"),
    "rcResN": m198,
    "rcReserve": MessageLookupByLibrary.simpleMessage("التحفّظ على القرار"),
    "rcReserveGo": MessageLookupByLibrary.simpleMessage("إرسال التحفّظ"),
    "rcReserveH": MessageLookupByLibrary.simpleMessage("اكتب تحفّظك"),
    "rcTagApproved": MessageLookupByLibrary.simpleMessage("موافق"),
    "rcTagRejected": MessageLookupByLibrary.simpleMessage("رافض"),
    "rcTagWaiting": MessageLookupByLibrary.simpleMessage("بانتظار الرد"),
    "rcTapToRead": m199,
    "rcWithdraw": MessageLookupByLibrary.simpleMessage("سحب التحفّظ"),
    "rcYouApproved": MessageLookupByLibrary.simpleMessage(
      "سُجّلت موافقتك على المحضر",
    ),
    "rcYouRejected": MessageLookupByLibrary.simpleMessage("سُجّل رفضك للمحضر"),
    "rdAnswerBy": m200,
    "rdAnswerSent": MessageLookupByLibrary.simpleMessage("تم إرسال ردك"),
    "rdAnsweredBy": m201,
    "rdAnswers": MessageLookupByLibrary.simpleMessage("ردود الأعضاء"),
    "rdApprove": MessageLookupByLibrary.simpleMessage("اعتماد"),
    "rdApproveRecQ": MessageLookupByLibrary.simpleMessage(
      "اعتماد هذه التوصية؟",
    ),
    "rdApprovedOf": m202,
    "rdApprovedRec": MessageLookupByLibrary.simpleMessage("معتمدة"),
    "rdApprovedState": MessageLookupByLibrary.simpleMessage("معتمد"),
    "rdApprovedW": MessageLookupByLibrary.simpleMessage("اعتمدوه"),
    "rdCancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "rdChairLast": MessageLookupByLibrary.simpleMessage(
      "يعتمد الرئيس المحضر بعد بقية الأعضاء.",
    ),
    "rdChairWaits": MessageLookupByLibrary.simpleMessage(
      "يمكنك الاعتماد بعد أن يرد بقية الأعضاء، ويمكنك الرفض في أي وقت.",
    ),
    "rdClosed": MessageLookupByLibrary.simpleMessage("انتهت مهلة الرد."),
    "rdConfirmed": MessageLookupByLibrary.simpleMessage("معتمد"),
    "rdConfirmedClosed": MessageLookupByLibrary.simpleMessage(
      "معتمد. أُغلقت الردود.",
    ),
    "rdDetailsHint": MessageLookupByLibrary.simpleMessage(
      "ترى اللجنة الأم العنوان والتفاصيل.",
    ),
    "rdDetailsL": MessageLookupByLibrary.simpleMessage("التفاصيل (اختياري)"),
    "rdEmptyS": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا التوصيات المرفوعة من هذه اللجنة أو إليها.",
    ),
    "rdEmptyT": MessageLookupByLibrary.simpleMessage("لا توجد توصيات"),
    "rdFixWhat": MessageLookupByLibrary.simpleMessage("ما الذي يجب تصحيحه؟"),
    "rdFromName": m203,
    "rdLeadsSee": MessageLookupByLibrary.simpleMessage(
      "يرى الرئيس وأمين السر سببك.",
    ),
    "rdMinApproved": MessageLookupByLibrary.simpleMessage("تم اعتماد المحضر"),
    "rdMinRejected": MessageLookupByLibrary.simpleMessage("تم إرسال رفضك"),
    "rdMinutes": MessageLookupByLibrary.simpleMessage("المحضر"),
    "rdNoAnswer": MessageLookupByLibrary.simpleMessage("لم ترد بعد"),
    "rdNoAnswerOther": MessageLookupByLibrary.simpleMessage("لم يرد بعد"),
    "rdNoDecisions": MessageLookupByLibrary.simpleMessage("لا توجد قرارات بعد"),
    "rdNoDecisionsSub": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا القرارات المتخذة في هذا الاجتماع.",
    ),
    "rdNoRaised": MessageLookupByLibrary.simpleMessage("لم يُرفع شيء بعد"),
    "rdNoReceived": MessageLookupByLibrary.simpleMessage("لم يصل شيء بعد"),
    "rdNoTree": MessageLookupByLibrary.simpleMessage(
      "لا توجد لجنة أم أو لجان فرعية لهذه اللجنة.",
    ),
    "rdNoneYet": MessageLookupByLibrary.simpleMessage("لا توجد توصيات بعد"),
    "rdNoteHint": MessageLookupByLibrary.simpleMessage(
      "ترى اللجنة الفرعية ردك وهذه الملاحظة.",
    ),
    "rdNoteL": MessageLookupByLibrary.simpleMessage(
      "ملاحظة للجنة الفرعية (اختياري)",
    ),
    "rdOpenMin": MessageLookupByLibrary.simpleMessage("فتح المحضر"),
    "rdParentL": MessageLookupByLibrary.simpleMessage("اللجنة الأم"),
    "rdPending": MessageLookupByLibrary.simpleMessage("بانتظار الرد"),
    "rdPendingN": m204,
    "rdRaise": MessageLookupByLibrary.simpleMessage("رفع توصية"),
    "rdRaiseGo": MessageLookupByLibrary.simpleMessage("رفع"),
    "rdRaisedBy": m205,
    "rdRaisedDone": MessageLookupByLibrary.simpleMessage("تم رفع التوصية"),
    "rdRaisedTab": MessageLookupByLibrary.simpleMessage("المرفوعة منا"),
    "rdRecWithdrawn": MessageLookupByLibrary.simpleMessage("تم سحب التوصية"),
    "rdReceived": MessageLookupByLibrary.simpleMessage("من اللجان الفرعية"),
    "rdRecs": MessageLookupByLibrary.simpleMessage("التوصيات"),
    "rdReject": MessageLookupByLibrary.simpleMessage("رفض"),
    "rdRejectMinQ": MessageLookupByLibrary.simpleMessage("رفض المحضر؟"),
    "rdRejectRecQ": MessageLookupByLibrary.simpleMessage("رفض هذه التوصية؟"),
    "rdRejectedN": m206,
    "rdRejectedRec": MessageLookupByLibrary.simpleMessage("مرفوضة"),
    "rdRejectedState": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "rdReservationsN": m207,
    "rdReserve": MessageLookupByLibrary.simpleMessage("تحفّظ"),
    "rdReserveQ": MessageLookupByLibrary.simpleMessage(
      "التحفّظ على هذا القرار؟",
    ),
    "rdReserveWhy": MessageLookupByLibrary.simpleMessage("ما سبب تحفّظك؟"),
    "rdReserved": MessageLookupByLibrary.simpleMessage("تم تسجيل تحفّظك"),
    "rdSubsL": m208,
    "rdThisOne": MessageLookupByLibrary.simpleMessage("هذه اللجنة"),
    "rdTitleL": MessageLookupByLibrary.simpleMessage("العنوان"),
    "rdToAnswerN": m209,
    "rdToName": m210,
    "rdTotalN": m211,
    "rdUnderReview": MessageLookupByLibrary.simpleMessage("قيد المراجعة"),
    "rdUnpublished": MessageLookupByLibrary.simpleMessage("غير منشور"),
    "rdWaitParent": MessageLookupByLibrary.simpleMessage(
      "بانتظار رد اللجنة الأم",
    ),
    "rdWhoRes": MessageLookupByLibrary.simpleMessage("من تحفّظ ولماذا"),
    "rdWithdraw": MessageLookupByLibrary.simpleMessage("سحب"),
    "rdWithdrawQ": MessageLookupByLibrary.simpleMessage("سحب تحفّظك؟"),
    "rdWithdrawRecQ": MessageLookupByLibrary.simpleMessage("سحب هذه التوصية؟"),
    "rdWithdrawRecS": MessageLookupByLibrary.simpleMessage(
      "لن تراها اللجنة الأم بعد الآن.",
    ),
    "rdWithdrawn": MessageLookupByLibrary.simpleMessage("تم سحب تحفّظك"),
    "rdWithdrawnRec": MessageLookupByLibrary.simpleMessage("مسحوبة"),
    "rdYouApproved": MessageLookupByLibrary.simpleMessage("اعتمدته"),
    "rdYouRejected": MessageLookupByLibrary.simpleMessage("رفضته"),
    "rdYourAnswer": MessageLookupByLibrary.simpleMessage("ردّك"),
    "rdYourReason": m212,
    "rdYourRes": MessageLookupByLibrary.simpleMessage("تحفّظك"),
    "rePassword": MessageLookupByLibrary.simpleMessage("تأكيد كلمة المرور"),
    "readOnly": MessageLookupByLibrary.simpleMessage("للقراءة فقط"),
    "ready": MessageLookupByLibrary.simpleMessage("جاهز"),
    "readyToDeliver": MessageLookupByLibrary.simpleMessage("جاهز للتسليم"),
    "reasonOptional": MessageLookupByLibrary.simpleMessage("السبب (اختياري)"),
    "receiverPhone": MessageLookupByLibrary.simpleMessage("هاتف المستلم"),
    "recommendationApproved": MessageLookupByLibrary.simpleMessage("معتمدة"),
    "recommendationBodyHint": MessageLookupByLibrary.simpleMessage(
      "التفاصيل (اختياري)",
    ),
    "recommendationPending": MessageLookupByLibrary.simpleMessage(
      "بانتظار الرد",
    ),
    "recommendationRaised": MessageLookupByLibrary.simpleMessage(
      "تم رفع التوصية",
    ),
    "recommendationRejected": MessageLookupByLibrary.simpleMessage("مرفوضة"),
    "recommendationTitleHint": MessageLookupByLibrary.simpleMessage("العنوان"),
    "recommendationWithdrawn": MessageLookupByLibrary.simpleMessage("مسحوبة"),
    "recommendations": MessageLookupByLibrary.simpleMessage("التوصيات"),
    "recommendationsReceived": MessageLookupByLibrary.simpleMessage(
      "واردة من اللجان الفرعية",
    ),
    "recommendationsSent": MessageLookupByLibrary.simpleMessage(
      "مرفوعة من هذه اللجنة",
    ),
    "recommendationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "اللجان الفرعية",
    ),
    "region": MessageLookupByLibrary.simpleMessage("المنطقة"),
    "registeredBefore": MessageLookupByLibrary.simpleMessage("مسجل سابقًا"),
    "registered_before": MessageLookupByLibrary.simpleMessage("مسجل سابقًا"),
    "reject": MessageLookupByLibrary.simpleMessage("رفض"),
    "rejectAbsenceTitle": MessageLookupByLibrary.simpleMessage(
      "رفض طلب الاعتذار؟",
    ),
    "rejectMinutesHint": MessageLookupByLibrary.simpleMessage(
      "ما الذي يجب تصحيحه؟",
    ),
    "rejectMinutesTitle": MessageLookupByLibrary.simpleMessage("رفض المحضر؟"),
    "rejectProposalHint": MessageLookupByLibrary.simpleMessage(
      "اكتب للعضو سبب الرفض",
    ),
    "rejectProposalTitle": MessageLookupByLibrary.simpleMessage(
      "رفض هذا الاقتراح؟",
    ),
    "rejectRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "رفض هذه التوصية؟",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("مرفوضة"),
    "rejectedState": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "rejectionReason": MessageLookupByLibrary.simpleMessage("السبب"),
    "related_products": MessageLookupByLibrary.simpleMessage("منتجات ذات صلة"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "rememberPassword": MessageLookupByLibrary.simpleMessage(
      "أتذكر كلمة المرور",
    ),
    "removeAttachment": MessageLookupByLibrary.simpleMessage("إزالة الملف"),
    "reportGeneratedAt": m213,
    "reportUnavailable": MessageLookupByLibrary.simpleMessage(
      "التقرير غير متاح",
    ),
    "requestAbsence": MessageLookupByLibrary.simpleMessage("طلبات الغياب"),
    "requestAbsenceAction": MessageLookupByLibrary.simpleMessage("طلب اعتذار"),
    "requestAbsenceHint": MessageLookupByLibrary.simpleMessage(
      "ما سبب عدم تمكنك من الحضور؟",
    ),
    "requestAbsenceTitle": MessageLookupByLibrary.simpleMessage("طلب اعتذار"),
    "requestSent": MessageLookupByLibrary.simpleMessage("أُرسل الطلب للمدير"),
    "requestService": MessageLookupByLibrary.simpleMessage("طلب خدمة"),
    "requestServiceHint": MessageLookupByLibrary.simpleMessage(
      "سيصلك تأكيد الخدمات المساندة أو ردّها هنا.",
    ),
    "requestToSpeak": MessageLookupByLibrary.simpleMessage("طلب الكلام"),
    "resend": MessageLookupByLibrary.simpleMessage("إعادة الإرسال"),
    "resendCode": MessageLookupByLibrary.simpleMessage("إعادة إرسال الرمز"),
    "reservationSent": MessageLookupByLibrary.simpleMessage("تم تسجيل تحفّظك"),
    "reservationWithdrawn": MessageLookupByLibrary.simpleMessage(
      "تم سحب تحفّظك",
    ),
    "reservationsCount": m214,
    "reserveHint": MessageLookupByLibrary.simpleMessage("ما سبب تحفّظك؟"),
    "reserveOnDecision": MessageLookupByLibrary.simpleMessage("تحفّظ"),
    "reserveTitle": MessageLookupByLibrary.simpleMessage(
      "التحفّظ على هذا القرار؟",
    ),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "إعادة تعيين كلمة المرور",
    ),
    "respondedBy": m215,
    "responseNoteHint": MessageLookupByLibrary.simpleMessage(
      "ملاحظة للجنة الفرعية (اختياري)",
    ),
    "responseSent": MessageLookupByLibrary.simpleMessage("تم إرسال الرد"),
    "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "returned": MessageLookupByLibrary.simpleMessage("استعادة"),
    "reviewOrder": MessageLookupByLibrary.simpleMessage("عرض الطلب"),
    "reviewProposals": MessageLookupByLibrary.simpleMessage("اقتراحات الأعضاء"),
    "reviewProposalsHint": MessageLookupByLibrary.simpleMessage(
      "ارفض مع ذكر السبب، أو اقبل بعد إضافة البند إلى جدول الأعمال.",
    ),
    "reviews": MessageLookupByLibrary.simpleMessage("التقييمات"),
    "revokeDelegation": MessageLookupByLibrary.simpleMessage("سحب"),
    "revokeDelegationFromMe": m216,
    "revokeDelegationTitle": MessageLookupByLibrary.simpleMessage(
      "سحب هذا التفويض؟",
    ),
    "revokeDelegationToMe": MessageLookupByLibrary.simpleMessage(
      "ستتوقف عن التصرّف بهذه الصفة فوراً.",
    ),
    "rpApprovedCirc": MessageLookupByLibrary.simpleMessage("معتمدة بالتمرير"),
    "rpAtRisk": MessageLookupByLibrary.simpleMessage("معرّضون للتجاوز"),
    "rpAtRiskN": m217,
    "rpAttendance": MessageLookupByLibrary.simpleMessage("نسبة الحضور"),
    "rpCarriedOut": MessageLookupByLibrary.simpleMessage("نسبة التنفيذ"),
    "rpCircsTab": MessageLookupByLibrary.simpleMessage("بالتمرير"),
    "rpDecisionsTab": MessageLookupByLibrary.simpleMessage("القرارات"),
    "rpDoneYear": MessageLookupByLibrary.simpleMessage("منجزة هذا العام"),
    "rpDueWeek": MessageLookupByLibrary.simpleMessage("تستحق هذا الأسبوع"),
    "rpHeldN": m218,
    "rpMeetingsHeld": MessageLookupByLibrary.simpleMessage(
      "الاجتماعات المنعقدة",
    ),
    "rpMeetingsInsights": MessageLookupByLibrary.simpleMessage(
      "الاجتماعات والقرارات والمهام",
    ),
    "rpMeetingsTab": MessageLookupByLibrary.simpleMessage("الاجتماعات"),
    "rpNextYear": MessageLookupByLibrary.simpleMessage("السنة التالية"),
    "rpNoCircs": MessageLookupByLibrary.simpleMessage(
      "لا قرارات بالتمرير هذا العام",
    ),
    "rpNoDecisions": MessageLookupByLibrary.simpleMessage(
      "لا قرارات هذا العام",
    ),
    "rpNoMeetings": MessageLookupByLibrary.simpleMessage(
      "لا اجتماعات هذا العام",
    ),
    "rpNoTasksMember": MessageLookupByLibrary.simpleMessage("لا مهام مفتوحة"),
    "rpNoneAtRisk": MessageLookupByLibrary.simpleMessage(
      "لا أحد قريب من حد الغياب",
    ),
    "rpOpenTasks": MessageLookupByLibrary.simpleMessage("مهام مفتوحة"),
    "rpOpenTasksN": m219,
    "rpOverdueDecisions": MessageLookupByLibrary.simpleMessage("قرارات متأخرة"),
    "rpOverdueDue": m220,
    "rpOverdueTasks": MessageLookupByLibrary.simpleMessage("مهام متأخرة"),
    "rpPerMember": MessageLookupByLibrary.simpleMessage("المهام لكل عضو"),
    "rpPrevYear": MessageLookupByLibrary.simpleMessage("السنة السابقة"),
    "rpSections": MessageLookupByLibrary.simpleMessage("أقسام التقرير"),
    "rpTasksOverdueTail": m221,
    "rpTasksSub": m222,
    "rpThisWeek": MessageLookupByLibrary.simpleMessage("هذا الأسبوع"),
    "rpVsMinimum": m223,
    "rpYear": MessageLookupByLibrary.simpleMessage("السنة"),
    "rpYourAttendance": MessageLookupByLibrary.simpleMessage("حضورك هذا العام"),
    "rpYourTasks": MessageLookupByLibrary.simpleMessage("مهامك في هذه اللجنة"),
    "rrAccept": MessageLookupByLibrary.simpleMessage("قبول"),
    "rrAccepted": MessageLookupByLibrary.simpleMessage("مقبولة"),
    "rrAnswer": MessageLookupByLibrary.simpleMessage("رد اللجنة"),
    "rrAnswerHead": MessageLookupByLibrary.simpleMessage("الرد على توصية"),
    "rrDecline": MessageLookupByLibrary.simpleMessage("اعتذار"),
    "rrDeclined": MessageLookupByLibrary.simpleMessage("معتذَر عنها"),
    "rrEmptyS": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا التوصيات المرسلة إلى اللجنة أو المرفوعة منها.",
    ),
    "rrEmptyT": MessageLookupByLibrary.simpleMessage("لا شيء هنا بعد"),
    "rrLoadFail": MessageLookupByLibrary.simpleMessage("تعذّر تحميل التوصيات"),
    "rrNote": m224,
    "rrNoteHint": MessageLookupByLibrary.simpleMessage("أضف ملاحظة قصيرة"),
    "rrOne": MessageLookupByLibrary.simpleMessage("توصية"),
    "rrRaise": MessageLookupByLibrary.simpleMessage("رفع توصية"),
    "rrRaised": MessageLookupByLibrary.simpleMessage("المرفوعة"),
    "rrReceived": MessageLookupByLibrary.simpleMessage("الواردة"),
    "rrRelated": MessageLookupByLibrary.simpleMessage("اللجان المرتبطة"),
    "rrSend": MessageLookupByLibrary.simpleMessage("إرسال التوصية"),
    "rrSendAnswer": MessageLookupByLibrary.simpleMessage("إرسال الرد"),
    "rrSub": MessageLookupByLibrary.simpleMessage("لجنة فرعية"),
    "rrText": MessageLookupByLibrary.simpleMessage("نص التوصية (اختياري)"),
    "rrTo": MessageLookupByLibrary.simpleMessage("إرسال إلى"),
    "rrWaiting": MessageLookupByLibrary.simpleMessage("بانتظار الرد"),
    "rrWithdraw": MessageLookupByLibrary.simpleMessage("سحب التوصية"),
    "rtAbsences": m225,
    "rtAnnual": MessageLookupByLibrary.simpleMessage("السنوي"),
    "rtAttendance": MessageLookupByLibrary.simpleMessage("الحضور"),
    "rtAttended": m226,
    "rtAvg": MessageLookupByLibrary.simpleMessage("متوسط الحضور"),
    "rtByMeeting": MessageLookupByLibrary.simpleMessage("الحضور حسب الاجتماع"),
    "rtByMember": MessageLookupByLibrary.simpleMessage("الحضور حسب العضو"),
    "rtCarried": MessageLookupByLibrary.simpleMessage("من القرارات نُفّذت"),
    "rtCarriedN": m227,
    "rtCircs": MessageLookupByLibrary.simpleMessage("اعتُمدت بالتمرير"),
    "rtDecisions": MessageLookupByLibrary.simpleMessage("قرارات اتُّخذت"),
    "rtDone": MessageLookupByLibrary.simpleMessage("منجزة هذا العام"),
    "rtDoneN": m228,
    "rtDue": m229,
    "rtHeld": MessageLookupByLibrary.simpleMessage("اجتماعات عُقدت"),
    "rtHeldApproved": m230,
    "rtHeldN": m231,
    "rtInRow": m232,
    "rtLate": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "rtLimitIs": m233,
    "rtMeetingsIn": m234,
    "rtMinN": m235,
    "rtMissed": MessageLookupByLibrary.simpleMessage("غياب"),
    "rtMissingN": m236,
    "rtNear": MessageLookupByLibrary.simpleMessage("قريب من حد الغياب"),
    "rtNoMeetingsS": MessageLookupByLibrary.simpleMessage(
      "يظهر حضورك هنا بعد أول اجتماع في السنة.",
    ),
    "rtNoMeetingsT": MessageLookupByLibrary.simpleMessage(
      "لا توجد اجتماعات بعد",
    ),
    "rtNoOwner": MessageLookupByLibrary.simpleMessage("بلا مسؤول"),
    "rtNoOwnerN": m237,
    "rtNoTasksS": MessageLookupByLibrary.simpleMessage(
      "تظهر هنا المهام المسندة إليك في الاجتماعات مع مواعيد استحقاقها.",
    ),
    "rtNoTasksT": MessageLookupByLibrary.simpleMessage("لا توجد مهام عليك"),
    "rtOpen": MessageLookupByLibrary.simpleMessage("مهام مفتوحة"),
    "rtOver": MessageLookupByLibrary.simpleMessage("فوق حد الغياب"),
    "rtOverdue": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "rtOverdueN": m238,
    "rtPerYear": m239,
    "rtPickYear": MessageLookupByLibrary.simpleMessage("اختر السنة"),
    "rtRisk": MessageLookupByLibrary.simpleMessage("عند حد الغياب أو قربه"),
    "rtRiskMany": m240,
    "rtRiskOne": m241,
    "rtScheduled": MessageLookupByLibrary.simpleMessage("مجدولة"),
    "rtScheduledN": m242,
    "rtSoonN": m243,
    "rtTasksFail": MessageLookupByLibrary.simpleMessage("تعذّر تحميل المهام"),
    "rtTitle": MessageLookupByLibrary.simpleMessage("تقارير اللجنة"),
    "rtWasDue": m244,
    "rtWithin": MessageLookupByLibrary.simpleMessage("ضمن حد الغياب"),
    "rtWorkload": MessageLookupByLibrary.simpleMessage("العبء"),
    "running": MessageLookupByLibrary.simpleMessage("جارية"),
    "saveChange": MessageLookupByLibrary.simpleMessage("حفظ التغيير"),
    "save_for_later": MessageLookupByLibrary.simpleMessage("حفظ لاحقًا؟"),
    "scheduled": MessageLookupByLibrary.simpleMessage("مجدولة"),
    "scopeDecisions": MessageLookupByLibrary.simpleMessage("القرارات"),
    "scopeMeetings": MessageLookupByLibrary.simpleMessage("الاجتماعات"),
    "scopeMembers": MessageLookupByLibrary.simpleMessage("الأعضاء"),
    "scopeMinutes": MessageLookupByLibrary.simpleMessage("المحاضر"),
    "scopeReports": MessageLookupByLibrary.simpleMessage("التقارير"),
    "scopeRules": MessageLookupByLibrary.simpleMessage("القواعد"),
    "scopeTasks": MessageLookupByLibrary.simpleMessage("المهام"),
    "screenShareNotSupported": MessageLookupByLibrary.simpleMessage(
      "مشاركة الشاشة غير مدعومة على متصفح الجوال",
    ),
    "screenSharingText": MessageLookupByLibrary.simpleMessage(
      "يشارك MMS الشاشة الآن.",
    ),
    "screenSharingTitle": MessageLookupByLibrary.simpleMessage("مشاركة الشاشة"),
    "searchResult": MessageLookupByLibrary.simpleMessage("نتائج البحث"),
    "search_In_All": MessageLookupByLibrary.simpleMessage("البحث في الكل"),
    "seconds": MessageLookupByLibrary.simpleMessage("ثواني"),
    "secretary": MessageLookupByLibrary.simpleMessage("أمين السر"),
    "see_all": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "selectAll": MessageLookupByLibrary.simpleMessage("تحديد الكل"),
    "selectFromMap": MessageLookupByLibrary.simpleMessage("من الخريطة"),
    "selectGovernor": MessageLookupByLibrary.simpleMessage("اختر المحافظة"),
    "sendProposal": MessageLookupByLibrary.simpleMessage("إرسال الاقتراح"),
    "sendRequest": MessageLookupByLibrary.simpleMessage("إرسال الطلب"),
    "sendSuggestion": MessageLookupByLibrary.simpleMessage("إرسال الاقتراح"),
    "serverError": MessageLookupByLibrary.simpleMessage("خطأ في الخادم"),
    "serviceCancelled": MessageLookupByLibrary.simpleMessage("ملغى"),
    "serviceConfirmed": MessageLookupByLibrary.simpleMessage("مؤكَّد"),
    "serviceDelivered": MessageLookupByLibrary.simpleMessage("تم التنفيذ"),
    "serviceDetailsHint": MessageLookupByLibrary.simpleMessage(
      "ما الذي تحتاجه؟",
    ),
    "serviceEquipment": MessageLookupByLibrary.simpleMessage("تجهيزات"),
    "serviceHospitality": MessageLookupByLibrary.simpleMessage("ضيافة"),
    "serviceOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "serviceRejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "serviceRequested": MessageLookupByLibrary.simpleMessage("تم إرسال الطلب"),
    "serviceRequestedState": MessageLookupByLibrary.simpleMessage("مطلوب"),
    "setReview": MessageLookupByLibrary.simpleMessage(
      "يرجى إضافة تقييم لهذا المنتج",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "sgnIn": MessageLookupByLibrary.simpleMessage("تسجيل الدخول."),
    "share": MessageLookupByLibrary.simpleMessage("مشاركة"),
    "shareScreen": MessageLookupByLibrary.simpleMessage("مشاركة الشاشة"),
    "shipping": MessageLookupByLibrary.simpleMessage("مشحون"),
    "showLess": MessageLookupByLibrary.simpleMessage("عرض أقل"),
    "showMore": MessageLookupByLibrary.simpleMessage("عرض المزيد"),
    "showPassword": MessageLookupByLibrary.simpleMessage("إظهار"),
    "showSubItems": m245,
    "siCodeSub": MessageLookupByLibrary.simpleMessage(
      "أرسلنا رمزاً من 6 أرقام برسالة نصية إلى",
    ),
    "siCodeTitle": MessageLookupByLibrary.simpleMessage("أدخل الرمز"),
    "siDoneSub": MessageLookupByLibrary.simpleMessage(
      "سجّل الدخول بكلمة المرور الجديدة.",
    ),
    "siDoneTitle": MessageLookupByLibrary.simpleMessage("تم تغيير كلمة المرور"),
    "siEmail": MessageLookupByLibrary.simpleMessage("بريد العمل"),
    "siEmailHint": MessageLookupByLibrary.simpleMessage("name@company.com"),
    "siFailed": MessageLookupByLibrary.simpleMessage(
      "البريد أو كلمة المرور غير صحيحة.",
    ),
    "siForgot": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور؟"),
    "siHelp": MessageLookupByLibrary.simpleMessage(
      "مشكلة في الدخول؟ تواصل مع أمين سر اللجنة.",
    ),
    "siHero": MessageLookupByLibrary.simpleMessage(
      "كل اجتماع وتصويت وقرار في مكان واحد.",
    ),
    "siHidePassword": MessageLookupByLibrary.simpleMessage("إخفاء كلمة المرور"),
    "siNewAgain": MessageLookupByLibrary.simpleMessage("أعد كتابتها"),
    "siNewLabel": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "siNewSub": MessageLookupByLibrary.simpleMessage(
      "اختر كلمة مرور لم تستخدمها هنا من قبل.",
    ),
    "siNewTitle": MessageLookupByLibrary.simpleMessage("تعيين كلمة مرور جديدة"),
    "siPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "siPasswordHint": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "siPhone": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "siPointMeeting": MessageLookupByLibrary.simpleMessage(
      "اطّلع على اجتماعك القادم وسجّل حضورك",
    ),
    "siPointMinutes": MessageLookupByLibrary.simpleMessage(
      "اعتمد المحاضر من أي مكان",
    ),
    "siPointVote": MessageLookupByLibrary.simpleMessage(
      "صوّت في القاعة أو بالتمرير",
    ),
    "siProduct": MessageLookupByLibrary.simpleMessage("نظام إدارة الاجتماعات"),
    "siResend": MessageLookupByLibrary.simpleMessage("إعادة إرسال الرمز"),
    "siResendIn": MessageLookupByLibrary.simpleMessage("إعادة الإرسال بعد"),
    "siResetSub": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم هاتفك وسنرسل لك رمزاً من 6 أرقام برسالة نصية.",
    ),
    "siResetTitle": MessageLookupByLibrary.simpleMessage(
      "إعادة تعيين كلمة المرور",
    ),
    "siRuleLength": MessageLookupByLibrary.simpleMessage("8 أحرف على الأقل"),
    "siRuleLower": MessageLookupByLibrary.simpleMessage(
      "حرف صغير واحد على الأقل",
    ),
    "siRuleNumber": MessageLookupByLibrary.simpleMessage("رقم واحد على الأقل"),
    "siRuleSymbol": MessageLookupByLibrary.simpleMessage("رمز مثل ! أو #"),
    "siRuleUpper": MessageLookupByLibrary.simpleMessage(
      "حرف كبير واحد على الأقل",
    ),
    "siSave": MessageLookupByLibrary.simpleMessage("حفظ كلمة المرور"),
    "siSendCode": MessageLookupByLibrary.simpleMessage("إرسال الرمز"),
    "siShowPassword": MessageLookupByLibrary.simpleMessage("إظهار كلمة المرور"),
    "siSub": MessageLookupByLibrary.simpleMessage(
      "استخدم بريد العمل وكلمة المرور.",
    ),
    "siTitle": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "siToSignIn": MessageLookupByLibrary.simpleMessage("الذهاب لتسجيل الدخول"),
    "siVerify": MessageLookupByLibrary.simpleMessage("تحقّق"),
    "signInToContinue": MessageLookupByLibrary.simpleMessage(
      "يجب عليك إضافة بياناتك الخاصة لتسهيل التواصل معك",
    ),
    "signInWithSocial": MessageLookupByLibrary.simpleMessage(
      "تسجيل الدخول باستخدام الشبكات الاجتماعية:",
    ),
    "signInWithSocialNetworks": MessageLookupByLibrary.simpleMessage(
      "تسجيل الدخول ببرامج التواصل ",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("الاشتراك"),
    "sizes": MessageLookupByLibrary.simpleMessage("الأحجام"),
    "stCallSupport": MessageLookupByLibrary.simpleMessage("الاتصال بالدعم"),
    "stDarkMode": MessageLookupByLibrary.simpleMessage("الوضع الداكن"),
    "stDarkOff": MessageLookupByLibrary.simpleMessage("ألوان فاتحة"),
    "stDarkOn": MessageLookupByLibrary.simpleMessage(
      "ألوان داكنة أريح للعين ليلًا",
    ),
    "stLangArSub": MessageLookupByLibrary.simpleMessage("من اليمين إلى اليسار"),
    "stLangEnSub": MessageLookupByLibrary.simpleMessage(
      "الإنجليزية · من اليسار إلى اليمين",
    ),
    "stLangSub": MessageLookupByLibrary.simpleMessage("اختر لغة التطبيق"),
    "stLightMode": MessageLookupByLibrary.simpleMessage("الوضع الفاتح"),
    "stNotSaved": MessageLookupByLibrary.simpleMessage("غير محفوظ"),
    "stOneChange": MessageLookupByLibrary.simpleMessage("تغيير واحد"),
    "stPhotoSaved": MessageLookupByLibrary.simpleMessage("تم تحديث الصورة"),
    "stPoweredBy": MessageLookupByLibrary.simpleMessage("صمم بواسطة"),
    "stPushOff": MessageLookupByLibrary.simpleMessage(
      "متوقفة · لا تنبيهات فورية على هاتفك",
    ),
    "stPushOn": MessageLookupByLibrary.simpleMessage("تنبيهات فورية لكل جديد"),
    "stSave": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
    "stSaveFail": MessageLookupByLibrary.simpleMessage(
      "تعذّر حفظ التغيير، حاول مرة أخرى.",
    ),
    "stSaved": MessageLookupByLibrary.simpleMessage("تم حفظ التغييرات"),
    "stSavingPhoto": MessageLookupByLibrary.simpleMessage("جارٍ حفظ صورتك…"),
    "stVersion": m246,
    "startDate": MessageLookupByLibrary.simpleMessage("تاريخ البدء"),
    "startedAt": MessageLookupByLibrary.simpleMessage("بدأ الساعة"),
    "statement": MessageLookupByLibrary.simpleMessage("بيان"),
    "statusClosed": MessageLookupByLibrary.simpleMessage("مغلق"),
    "statusOpen": MessageLookupByLibrary.simpleMessage("مفتوح"),
    "statusPending": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "stopShare": MessageLookupByLibrary.simpleMessage("إيقاف المشاركة"),
    "subCategories": MessageLookupByLibrary.simpleMessage("تصنيفات فرعية"),
    "subCommitteesCount": m247,
    "subTitleDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "سوف يتم حذف الحساب بجميع البيانات والكورسات",
    ),
    "subTitleNotification": MessageLookupByLibrary.simpleMessage(
      "جميع إعدادات الإخطارات",
    ),
    "subTitlePassword": MessageLookupByLibrary.simpleMessage(
      "قفل الجهاز، أقفال التطبيقات",
    ),
    "subTitlePolicy": MessageLookupByLibrary.simpleMessage(
      "إعدادات القفل، مستشعر الحركة",
    ),
    "subTitleSupport": MessageLookupByLibrary.simpleMessage(
      "خدمه العملاء رسال واتصل",
    ),
    "submitVote": MessageLookupByLibrary.simpleMessage("إرسال الصوت"),
    "subtotal": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "successfully": MessageLookupByLibrary.simpleMessage("بنجاح."),
    "suggested": MessageLookupByLibrary.simpleMessage("مقترح"),
    "suggestedFor": MessageLookupByLibrary.simpleMessage("ضيف مقترح لحضور"),
    "suggestedGuest": MessageLookupByLibrary.simpleMessage("ضيف مقترح"),
    "suggestedGuests": MessageLookupByLibrary.simpleMessage("ضيوف مقترحون"),
    "suggestingGuest": MessageLookupByLibrary.simpleMessage("ضيف مقترح"),
    "summaries": MessageLookupByLibrary.simpleMessage("الملازم"),
    "support": MessageLookupByLibrary.simpleMessage("الدعم"),
    "suspended": MessageLookupByLibrary.simpleMessage("معلّق"),
    "tallySoFar": MessageLookupByLibrary.simpleMessage("الحصيلة حتى الآن"),
    "taskCancelled": MessageLookupByLibrary.simpleMessage("ملغاة"),
    "taskCompleted": MessageLookupByLibrary.simpleMessage("منجزة"),
    "taskInProgress": MessageLookupByLibrary.simpleMessage("قيد التنفيذ"),
    "taskOnHold": MessageLookupByLibrary.simpleMessage("معلّقة"),
    "tasks": MessageLookupByLibrary.simpleMessage("المهام"),
    "tasksCount": m248,
    "tasksDoneOf": m249,
    "tasksOf": m250,
    "tbAccount": MessageLookupByLibrary.simpleMessage("الحساب"),
    "tbCollapse": MessageLookupByLibrary.simpleMessage("طي القائمة"),
    "tbCommittees": MessageLookupByLibrary.simpleMessage("اللجان"),
    "tbExpand": MessageLookupByLibrary.simpleMessage("توسيع القائمة"),
    "tbMain": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "tbMyWork": MessageLookupByLibrary.simpleMessage("أعمالي"),
    "tbProduct": MessageLookupByLibrary.simpleMessage("نظام إدارة الاجتماعات"),
    "teachingStaff": MessageLookupByLibrary.simpleMessage("الكادر التدريسي"),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "الشروط والأحكام",
    ),
    "themeDark": MessageLookupByLibrary.simpleMessage("داكن"),
    "themeLight": MessageLookupByLibrary.simpleMessage("فاتح"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("حسب النظام"),
    "themeSystemNote": MessageLookupByLibrary.simpleMessage(
      "يتبع إعداد جهازك.",
    ),
    "toCommittee": m251,
    "toLabel": MessageLookupByLibrary.simpleMessage("إلى"),
    "today": MessageLookupByLibrary.simpleMessage("اليوم"),
    "trackingOrder": MessageLookupByLibrary.simpleMessage("تتبع الطلب"),
    "unFollow": MessageLookupByLibrary.simpleMessage("إلغاء متابعة"),
    "unmuteMic": MessageLookupByLibrary.simpleMessage("تشغيل الميكروفون"),
    "unpublished": MessageLookupByLibrary.simpleMessage("غير منشور"),
    "update": MessageLookupByLibrary.simpleMessage("تعديل"),
    "useCurrentLocation": MessageLookupByLibrary.simpleMessage(
      "استخدم الموقع الحالي",
    ),
    "userName": MessageLookupByLibrary.simpleMessage("اسم المستخدم"),
    "verify": MessageLookupByLibrary.simpleMessage("التحقق"),
    "version": MessageLookupByLibrary.simpleMessage("الإصدار"),
    "viewProfile": MessageLookupByLibrary.simpleMessage("عرض الملف الشخصي"),
    "voBackResult": MessageLookupByLibrary.simpleMessage("العودة للنتيجة"),
    "voChange": MessageLookupByLibrary.simpleMessage("تغيير الصوت"),
    "voClosed": MessageLookupByLibrary.simpleMessage("مغلقة"),
    "voDone": MessageLookupByLibrary.simpleMessage("تم"),
    "voDrafts": MessageLookupByLibrary.simpleMessage("مسودات"),
    "voEmptyS": MessageLookupByLibrary.simpleMessage(
      "عندما يُفتح تصويت في هذا الاجتماع سيظهر هنا.",
    ),
    "voEmptyT": MessageLookupByLibrary.simpleMessage("لا توجد تصويتات بعد"),
    "voHead": MessageLookupByLibrary.simpleMessage("التصويت"),
    "voNameYou": m252,
    "voNotPublished": MessageLookupByLibrary.simpleMessage(
      "لم تُنشر النتيجة بعد",
    ),
    "voNotPublishedSub": MessageLookupByLibrary.simpleMessage(
      "انتهى التصويت. ستظهر النتيجة هنا بعد نشرها.",
    ),
    "voOpenNow": MessageLookupByLibrary.simpleMessage("مفتوحة الآن"),
    "voPassed": MessageLookupByLibrary.simpleMessage("أُقرّ"),
    "voRejected": MessageLookupByLibrary.simpleMessage("لم يُقرّ"),
    "voResult": MessageLookupByLibrary.simpleMessage("النتيجة"),
    "voSubmit": MessageLookupByLibrary.simpleMessage("إرسال الصوت"),
    "voTied": MessageLookupByLibrary.simpleMessage("تعادل"),
    "voVisible": MessageLookupByLibrary.simpleMessage(
      "يمكن للأعضاء رؤية صوتك بعد نشر النتيجة",
    ),
    "voVote": MessageLookupByLibrary.simpleMessage("صوّت"),
    "voVoted": MessageLookupByLibrary.simpleMessage("تم التصويت"),
    "voVotedN": m253,
    "voWho": MessageLookupByLibrary.simpleMessage("من صوّت"),
    "voWhoAll": MessageLookupByLibrary.simpleMessage(
      "النتيجة منشورة · يمكن للأعضاء رؤية هذا",
    ),
    "voWhoLead": MessageLookupByLibrary.simpleMessage(
      "لا يرى هذا حالياً إلا الرئيس وأمين السر",
    ),
    "voWhoNone": MessageLookupByLibrary.simpleMessage("لم يصوّت أحد"),
    "voYouVoted": m254,
    "vote": MessageLookupByLibrary.simpleMessage("تصويت"),
    "voteReason": MessageLookupByLibrary.simpleMessage("السبب"),
    "voteReasonHint": MessageLookupByLibrary.simpleMessage(
      "ما سبب الرفض أو الامتناع؟",
    ),
    "voteRecorded": MessageLookupByLibrary.simpleMessage("تم تسجيل صوتك"),
    "voteUnit": MessageLookupByLibrary.simpleMessage("صوتاً"),
    "voters": MessageLookupByLibrary.simpleMessage("الناخبون"),
    "votes": MessageLookupByLibrary.simpleMessage("الأصوات"),
    "votesCount": m255,
    "votesPending": m256,
    "votesTitle": MessageLookupByLibrary.simpleMessage("التصويتات"),
    "votingEnded": MessageLookupByLibrary.simpleMessage("انتهى التصويت"),
    "vtAwaiting": MessageLookupByLibrary.simpleMessage("بانتظار صوتك"),
    "vtByChair": MessageLookupByLibrary.simpleMessage("بصوت الرئيس"),
    "vtClosed": MessageLookupByLibrary.simpleMessage("مغلق"),
    "vtDraft": MessageLookupByLibrary.simpleMessage("مسودة"),
    "vtDraftNote": MessageLookupByLibrary.simpleMessage(
      "لا يراه الأعضاء بعد. يظهر لهم عند فتحه.",
    ),
    "vtEditHint": MessageLookupByLibrary.simpleMessage(
      "اختر خياراً آخر لتغيير صوتك ما دام التصويت مفتوحاً.",
    ),
    "vtEditVote": MessageLookupByLibrary.simpleMessage("تعديل التصويت"),
    "vtEmptyS": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا الاستطلاعات عند فتحها، ونتائجها بعد نشرها.",
    ),
    "vtEmptyT": MessageLookupByLibrary.simpleMessage(
      "لا توجد تصويتات لهذا الاجتماع",
    ),
    "vtEnded": MessageLookupByLibrary.simpleMessage("انتهى التصويت"),
    "vtLive": MessageLookupByLibrary.simpleMessage("مباشر"),
    "vtNoPolls": MessageLookupByLibrary.simpleMessage("لا توجد استطلاعات بعد"),
    "vtNoPollsSub": MessageLookupByLibrary.simpleMessage(
      "تظهر الاستطلاعات هنا عندما يفتحها الرئيس.",
    ),
    "vtNoResults": MessageLookupByLibrary.simpleMessage("لا توجد نتائج بعد"),
    "vtNoResultsSub": MessageLookupByLibrary.simpleMessage(
      "تظهر النتائج هنا بعد نشرها.",
    ),
    "vtNoVoters": MessageLookupByLibrary.simpleMessage("لم يختره أحد"),
    "vtNotYet": MessageLookupByLibrary.simpleMessage("لم يُفتح بعد"),
    "vtOpen": MessageLookupByLibrary.simpleMessage("مفتوح"),
    "vtOpenedAt": m257,
    "vtPassed": MessageLookupByLibrary.simpleMessage("ناجح"),
    "vtPolls": MessageLookupByLibrary.simpleMessage("الاستطلاعات"),
    "vtPublished": MessageLookupByLibrary.simpleMessage("النتائج المنشورة"),
    "vtPublishedKick": MessageLookupByLibrary.simpleMessage("نتيجة منشورة"),
    "vtReason": MessageLookupByLibrary.simpleMessage("السبب"),
    "vtReasonHint": MessageLookupByLibrary.simpleMessage(
      "ما سبب الرفض أو الامتناع؟",
    ),
    "vtRecorded": MessageLookupByLibrary.simpleMessage("تم تسجيل صوتك"),
    "vtRejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "vtResults": MessageLookupByLibrary.simpleMessage("النتائج"),
    "vtRetry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "vtSections": MessageLookupByLibrary.simpleMessage("أقسام التصويت"),
    "vtTied": MessageLookupByLibrary.simpleMessage("متعادل"),
    "vtTitle": MessageLookupByLibrary.simpleMessage("التصويت والاستطلاعات"),
    "vtVote": MessageLookupByLibrary.simpleMessage("تصويت"),
    "vtVoteUnit": MessageLookupByLibrary.simpleMessage("صوتاً"),
    "vtVoted": MessageLookupByLibrary.simpleMessage("أدليت بصوتك"),
    "vtVotedN": m258,
    "vtVotersLoadFail": MessageLookupByLibrary.simpleMessage(
      "تعذّر تحميل المصوّتين.",
    ),
    "vtWhoVoted": MessageLookupByLibrary.simpleMessage("من صوّت"),
    "vtYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "vtYourVote": MessageLookupByLibrary.simpleMessage("صوتك"),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("أهلا بعودتك!"),
    "whoVoted": MessageLookupByLibrary.simpleMessage("من صوّت"),
    "wishList": MessageLookupByLibrary.simpleMessage("قائمة أماني"),
    "wishlist": MessageLookupByLibrary.simpleMessage("قائمة الرغبات"),
    "withdraw": MessageLookupByLibrary.simpleMessage("سحب"),
    "withdrawInterest": MessageLookupByLibrary.simpleMessage("سحب الإفصاح"),
    "withdrawInterestDescription": MessageLookupByLibrary.simpleMessage(
      "ستُحتسب مجدداً في نصاب هذا البند والتصويت عليه.",
    ),
    "withdrawInterestTitle": MessageLookupByLibrary.simpleMessage(
      "سحب الإفصاح؟",
    ),
    "withdrawProposal": MessageLookupByLibrary.simpleMessage("سحب"),
    "withdrawProposalTitle": MessageLookupByLibrary.simpleMessage(
      "سحب هذا الاقتراح؟",
    ),
    "withdrawRecommendationTitle": MessageLookupByLibrary.simpleMessage(
      "سحب هذه التوصية؟",
    ),
    "withdrawReservation": MessageLookupByLibrary.simpleMessage("سحب التحفّظ"),
    "withdrawReservationTitle": MessageLookupByLibrary.simpleMessage(
      "سحب تحفّظك؟",
    ),
    "withdrawSuggestionConfirm": MessageLookupByLibrary.simpleMessage(
      "سحب اقتراح هذا الضيف؟",
    ),
    "workload": MessageLookupByLibrary.simpleMessage("الأعباء"),
    "workloadDoneCount": m259,
    "workloadDueSoonCount": m260,
    "workloadOpen": MessageLookupByLibrary.simpleMessage("مفتوحة"),
    "workloadOpenCount": m261,
    "workloadOverdue": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "workloadOverdueCount": m262,
    "workloadSubtitle": MessageLookupByLibrary.simpleMessage("المهام لكل عضو"),
    "workloadUnassigned": MessageLookupByLibrary.simpleMessage("غير مسندة"),
    "workloadUnavailable": MessageLookupByLibrary.simpleMessage(
      "الأعباء غير متاحة",
    ),
    "writeYourComment": MessageLookupByLibrary.simpleMessage(
      "اكتب تعليقك هنا…",
    ),
    "wrongEmail": MessageLookupByLibrary.simpleMessage(
      "خطأ في البريد الإلكتروني",
    ),
    "wrongPhone": MessageLookupByLibrary.simpleMessage("رقم هاتف غير صحيح"),
    "yesterday": MessageLookupByLibrary.simpleMessage("أمس"),
    "you": MessageLookupByLibrary.simpleMessage("أنت"),
    "youApproved": MessageLookupByLibrary.simpleMessage("اعتمدته"),
    "youRejected": MessageLookupByLibrary.simpleMessage("رفضته"),
    "youVotedCanChange": m263,
    "yourAbsenceRequest": MessageLookupByLibrary.simpleMessage("طلب اعتذارك"),
    "yourAddress": MessageLookupByLibrary.simpleMessage("عنوانك"),
    "yourAnswer": MessageLookupByLibrary.simpleMessage("ردّك"),
    "yourComment": MessageLookupByLibrary.simpleMessage("تعليقك"),
    "yourConnectionHasBeenSuspendedByTheAdminButYou":
        MessageLookupByLibrary.simpleMessage(
          "تم تعليق اتصالك من قبل المسؤول، لكنك لا تزال متصلاً. يرجى الانتظار حتى يُسمح لك بالاستئناف.",
        ),
    "yourEmail": MessageLookupByLibrary.simpleMessage("بريدك الإلكتروني"),
    "yourLocation": MessageLookupByLibrary.simpleMessage("موقعك"),
    "yourMembership": MessageLookupByLibrary.simpleMessage("عضويتك"),
    "yourName": MessageLookupByLibrary.simpleMessage("اسمك"),
    "yourOrder": MessageLookupByLibrary.simpleMessage("طلبك"),
    "yourPhone": MessageLookupByLibrary.simpleMessage("رقم هاتفك"),
    "yourReservation": MessageLookupByLibrary.simpleMessage("تحفّظك"),
    "yourVote": MessageLookupByLibrary.simpleMessage("صوتك"),
    "yourVoteIs": m264,
  };
}
