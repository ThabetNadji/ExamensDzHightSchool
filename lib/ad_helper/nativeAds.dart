import 'package:flutter/cupertino.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class nativeAds extends StatefulWidget {
  const nativeAds({Key key}) : super(key: key);

  @override
  State<nativeAds> createState() => _nativeAdsState();
}

class _nativeAdsState extends State<nativeAds> {
  NativeAd _ad;
  bool isLoaded = false;

  @override
  void initState() {
    super.initState();
    loadNativeAd();
  }

  ///Important make sure to dispose the ad when disposing the screen ???
  @override
  void dispose() {
    _ad.dispose();
    super.dispose();
  }

  void loadNativeAd() {
    _ad = NativeAd(
        request: const AdRequest(),

        ///This is a test adUnitId make sure to change it
        ///ca-app-pub-3940256099942544/2247696110 test
        ///ca-app-pub-3513162147938588/3601120117 real
        adUnitId: 'ca-app-pub-3513162147938588/3601120117',
        factoryId: 'listTileMedium', // listTileMedium or listTile
        listener: NativeAdListener(onAdLoaded: (ad) {
          setState(() {
            isLoaded = true;
          });
        }, onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('failed to load the ad ${error.message}, ${error.code}');
        }));

    _ad.load();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        (isLoaded)
            ? SizedBox(
                height: MediaQuery.of(context).size.height / 4,
                width: MediaQuery.of(context).size.width,
                child: AdWidget(ad: _ad),
              )
            : Center(child: Container(child: Text('No Ads To Load ...'))),
      ],
    );
  }
}
