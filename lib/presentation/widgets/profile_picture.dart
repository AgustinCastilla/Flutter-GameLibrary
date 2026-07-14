

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';

// ignore: must_be_immutable
class ProfilePicture extends ConsumerStatefulWidget {
  ProfilePicture({
    // ignore: unused_element_parameter
    super.key,
    this.width = 104,
    this.height = 104,
    this.borderStroke = 2,
    this.border = Colors.white,
    this.loadingRadius = 35,
    this.loadingStroke = 3,
  });

  double width;
  double height;
  double borderStroke;
  Color border;
  double loadingRadius;
  double loadingStroke;

  @override
  ConsumerState<ProfilePicture> createState() => _ProfilePictureState();
}

class _ProfilePictureState extends ConsumerState<ProfilePicture> {

  @override
  Widget build(BuildContext context) {

    final localUser = ref.watch(appUserProvider);

    return Stack(
      children: [
        Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.border,
          ),
          padding: EdgeInsets.all(widget.borderStroke),
          child: ClipOval(
            child: Image.network(
              (localUser.user == null)
                ? 'https://raw.githubusercontent.com/kalibrado/js-avatars-images/main/images/Prime%20Video/adult-9.png?raw=true'
                : (localUser.user!.photoURL) ?? 'https://raw.githubusercontent.com/kalibrado/js-avatars-images/main/images/Prime%20Video/adult-9.png?raw=true',
              fit: BoxFit.cover,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) {
                  return child;
                }
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: frame == null
                    ? Center(
                      child: SizedBox(
                        width: widget.loadingRadius,
                        height: widget.loadingRadius,
                        child: CircularProgressIndicator(strokeWidth: widget.loadingStroke),
                        ),
                      )
                    : child,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}