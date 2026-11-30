abstract final class AppBrand {
  static const name = String.fromEnvironment(
    'KELIVO_APP_NAME',
    defaultValue: 'Kelivo',
  );

  static const isVio = name == 'Ryan' || name == 'vio';

  static const iconAsset = isVio
      ? 'assets/vio_app_icon.png'
      : 'assets/app_icon.png';
}
