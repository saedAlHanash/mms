import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_cubit/m_cubit.dart';
import 'package:mms/core/app/app_provider.dart';
import 'package:mms/core/strings/enum_manager.dart';
import 'package:mms/core/util/pick_image_helper.dart';
import 'package:mms/core/widgets/ds/ds.dart';
import 'package:mms/features/auth/bloc/get_me_cubit/get_me_cubit.dart';
import 'package:mms/features/files/bloc/upload_file_cubit/upload_file_cubit.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:mms/features/profile/bloc/update_profile_cubit/update_profile_cubit.dart';
import 'package:mms/features/profile/ui/widgets/profile_view.dart';
import 'package:mms/generated/l10n.dart';

/// The signed-in person: from the server once loaded, else as last saved.
Party loggedPartyOf(LoggedPartyInitial state) => state.result.id.isEmpty ? AppProvider.getParty : state.result;

/// The user's profile, on its own page or ([pane]) beside the settings menu.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, this.pane = false});

  final bool pane;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UpdateProfileCubit get _cubit => context.read<UpdateProfileCubit>();

  /// Gender as last saved; anything else is an unsaved change.
  GenderEnum? _saved;

  /// Share of the new photo sent (0..1) while it is being saved, else null.
  double? _photo;

  @override
  void initState() {
    super.initState();
    _saved = _cubit.state.request.gender;
  }

  bool get _edited => _cubit.state.request.gender != _saved;

  Future<void> _pickPhoto() async {
    if (_photo != null) return;
    final bytes = await PickImageHelper().pickImageBytes();
    if (bytes == null || !mounted) return;
    final file = _cubit.state.request.profileImageUrl..fileBytes = bytes;
    setState(() => _photo = 0);
    context.read<FileCubit>().uploadFile(
      request: file,
      onProgress: (sent) {
        if (mounted && _photo != null) setState(() => _photo = sent);
      },
    );
  }

  void _photoFailed() {
    setState(() {
      _photo = null;
      _cubit.state.request.profileImageUrl.fileBytes = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<FileCubit, FileInitial>(
          listenWhen: (p, n) => p.statuses != n.statuses && (n.done || n.statuses == CubitStatuses.error),
          listener: (context, state) {
            if (state.statuses == CubitStatuses.error) return _photoFailed();
            // The file is on the server; now point the profile at it.
            setState(() => _photo = 1);
            _cubit.state.request.personalPhoto = state.result.fileName;
            _cubit.updateProfile();
          },
        ),
        BlocListener<UpdateProfileCubit, UpdateProfileInitial>(
          listenWhen: (p, n) => p.statuses != n.statuses && (n.done || n.statuses == CubitStatuses.error),
          listener: (context, state) {
            final s = S.of(context);
            final photo = _photo != null;
            if (state.statuses == CubitStatuses.error) {
              if (photo) _photoFailed();
              return;
            }
            setState(() {
              _photo = null;
              _saved = state.request.gender;
            });
            DsToast.show(context, photo ? s.stPhotoSaved : s.pfSaved);
            context.read<LoggedPartyCubit>().getData(newData: true);
          },
        ),
        BlocListener<LoggedPartyCubit, LoggedPartyInitial>(
          listenWhen: (p, n) => n.done,
          listener: (context, state) {
            // Fresh details from the server; an unsaved gender stays picked.
            final gender = _cubit.state.request.gender;
            final edited = _edited;
            _cubit.setParty();
            setState(() {
              _saved = state.result.gender;
              _cubit.setGender = edited ? gender : _saved;
            });
          },
        ),
      ],
      child: BlocBuilder<LoggedPartyCubit, LoggedPartyInitial>(
        builder: (context, me) => BlocBuilder<UpdateProfileCubit, UpdateProfileInitial>(
          builder: (context, state) => ProfileView(
            pane: widget.pane,
            party: loggedPartyOf(me),
            photo: state.request.profileImageUrl.getImage,
            photoProgress: _photo,
            gender: state.request.gender,
            edited: _edited,
            saving: state.loading && _photo == null,
            onPhoto: _pickPhoto,
            onGender: (g) => setState(() => _cubit.setGender = g),
            onSave: _cubit.updateProfile,
            onCancel: () => setState(() => _cubit.setGender = _saved),
          ),
        ),
      ),
    );
  }
}
