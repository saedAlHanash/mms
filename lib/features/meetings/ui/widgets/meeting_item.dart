import 'package:go_router/go_router.dart';
import 'package:mms/core/theme/mc_colors.dart';
import 'package:drawable_text/drawable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_multi_type/image_multi_type.dart';
import 'package:mms/core/extensions/extensions.dart';
import 'package:mms/core/widgets/status_chip.dart';
import 'package:mms/features/meetings/data/response/meetings_response.dart';
import 'package:mms/router/go_router.dart';

/// Meeting card used by the calendar lists.
class ItemMeeting extends StatelessWidget {
  const ItemMeeting({super.key, required this.item, this.showCommittee = true});

  final Meeting item;

  /// Hide the committee name when the list is already scoped to one committee.
  final bool showCommittee;

  Widget _infoRow(BuildContext context, IconData icon, Widget text) {
    return Row(
      children: [
        ImageMultiType(url: icon, width: 15.0.r, height: 15.0.r, color: context.mc.muted),
        6.0.horizontalSpace,
        Flexible(child: text),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final time = '${item.fromDate?.formatTime ?? ''} – ${item.toDate?.formatTime ?? ''}';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 5.0.h),
      child: Material(
        color: context.mc.surf,
        borderRadius: BorderRadius.circular(12.0.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.0.r),
          onTap: () => context.pushNamed(RouteName.meeting, queryParameters: {RouteParam.id: item.id}),
          child: Ink(
            padding: EdgeInsets.symmetric(horizontal: 14.0.w, vertical: 12.0.h),
            decoration: BoxDecoration(
              border: Border.all(color: context.mc.sub),
              borderRadius: BorderRadius.circular(12.0.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          StatusChip.meeting(item.status),
                          if (showCommittee && item.committeeName.isNotEmpty) ...[
                            8.0.horizontalSpace,
                            Flexible(
                              child: DrawableText(
                                text: item.committeeName,
                                size: 12.0.sp,
                                fontWeight: .w600,
                                color: context.mc.pIco,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ],
                      ),
                      3.0.verticalSpace,
                      DrawableText(
                        text: item.title,
                        size: 16.0.sp,
                        fontWeight: .w700,
                        color: context.mc.ink,
                        matchParent: true,
                      ),
                      3.0.verticalSpace,
                      _infoRow(
                        context,
                        Icons.access_time_rounded,
                        Directionality(
                          textDirection: .ltr,
                          child: DrawableText(text: time, size: 13.0.sp, color: context.mc.ink2),
                        ),
                      ),
                      if (item.meetingPlace.isNotEmpty) ...[
                        3.0.verticalSpace,
                        _infoRow(
                          context,
                          Icons.place_outlined,
                          DrawableText(
                            text: item.meetingPlace,
                            size: 13.0.sp,
                            color: context.mc.ink2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                10.0.horizontalSpace,
                ImageMultiType(
                  url: Icons.arrow_forward_ios_rounded,
                  width: 18.0.r,
                  height: 18.0.r,
                  color: context.mc.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
