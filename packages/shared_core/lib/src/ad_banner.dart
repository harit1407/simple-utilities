import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdBanner extends StatefulWidget {
  const AdBanner({super.key});
  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  BannerAd? _ad;
  @override
  void initState() {
    super.initState();
    _ad = BannerAd(
      size: AdSize.banner,
      adUnitId: const String.fromEnvironment('ADMOB_BANNER_ID', defaultValue: 'test'),
      listener: BannerAdListener(onAdFailedToLoad: (_, __) {}),
      request: const AdRequest(),
    )
      ..load();
  }

  @override
  Widget build(BuildContext context) => _ad == null
      ? const SizedBox()
      : SizedBox(
          width: _ad!.size.width.toDouble(),
          height: _ad!.size.height.toDouble(),
          child: AdWidget(ad: _ad!),
        );

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }
}
