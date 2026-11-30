import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../core/providers/user_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/snackbar.dart';

Future<bool> pickUserAvatarImage(BuildContext context) async {
  if (kIsWeb) return false;
  final user = context.read<UserProvider>();
  final l10n = AppLocalizations.of(context)!;
  try {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 90,
    );
    if (file != null && context.mounted) {
      await user.setAvatarFilePath(file.path);
    }
    return true;
  } catch (error) {
    if (context.mounted) {
      showAppSnackBar(
        context,
        message: error is PlatformException
            ? l10n.sideDrawerGalleryOpenError
            : l10n.sideDrawerGeneralImageError,
        type: NotificationType.error,
      );
    }
    return false;
  }
}
