abstract final class AppBrand {
  static const name = String.fromEnvironment(
    'KELIVO_APP_NAME',
    defaultValue: 'Kelivo',
  );

  static const isVio = name == 'Ryan' || name == 'vio';

  static String displayText(String text) => isVio
      ? text
            .replaceAll('Kelivo', name)
            .replaceAll('@kelivo/fetch', '@ryan/fetch')
      : text;

  static const iconAsset = isVio
      ? 'assets/vio_app_icon.png'
      : 'assets/app_icon.png';
}
