import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_native_mobile_ads/config.dart';
import 'package:google_native_mobile_ads/custom_options.dart';
import 'ad_helper/AppOpenAdManager.dart';
import 'main/MyViewModel.dart';
import 'main/myhomePage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import 'main/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  SharedPreferences.getInstance().then((prefs) {
    //var isDarkTheme = prefs.getBool("darkTheme") ?? true;
    return runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(
          create: (BuildContext context) => ThemeProvider(true),
        ),
        ChangeNotifierProvider<MyViewModel>(
          create: (BuildContext context) => MyViewModel(),
        ),
      ],
      child: MyEduApp(),
    ));
  });
}

class MyEduApp extends StatefulWidget {
  @override
  _MyEduAppState createState() => _MyEduAppState();
}

class _MyEduAppState extends State<MyEduApp> with WidgetsBindingObserver {
  // Native ads
  //NativeAd nativeAd;
  //bool isNativeAdLoaded = false;

  AppOpenAdManager appOpenAdManager = AppOpenAdManager();
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    appOpenAdManager.loadAd();
    appOpenAdManager.showAdIfAvailable();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused) {
      isPaused = true;
    }
    if (state == AppLifecycleState.resumed && isPaused) {
      print("Resumed==========================");
      appOpenAdManager.showAdIfAvailable();
      isPaused = false;
    }
  } //  <------- end app open ads

  /* native ads
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    loadNativeAd();
  }

  void loadNativeAd() {
    nativeAd = NativeAd(
      adUnitId: 'ca-app-pub-3940256099942544/2247696110',
      //factoryId: wantSmallNativeAd ? "listTile" : "listTileMedium",
      factoryId: "listTile",
      listener: NativeAdListener(onAdLoaded: (ad) {
        setState(() {
          isNativeAdLoaded = true;
        });
      }, onAdFailedToLoad: (ad, error) {
        //loadNativeAd2();
        nativeAd.dispose();
      }),
      request: const AdRequest(),
    );
    nativeAd.load();
  }
  //ends native ads*/
  /*NativeAd nativeAd = NativeAd(
    adUnitId: widget.adUnitId,

    /// This does the job to show fullscreen ads
    customOptions: NativeAdCustomOptions.defaultConfig()
        .toMap, // This does the job to show full screen ad
    nativeAdOptions: NativeAdOptions(
      adChoicesPlacement: AdChoicesPlacement.topLeftCorner,
      mediaAspectRatio: MediaAspectRatio.any,
      videoOptions: VideoOptions(
        clickToExpandRequested: true,
        customControlsRequested: true,
        startMuted: true,
      ),
      //shouldRequestMultipleImages: true,
    ),
    request: const AdRequest(),

    /// This needs not to be changed
    factoryId: NativeAdConfig.adFactoryId, listener: null,
  ); // This is also required
*/
  @override
  Widget build(BuildContext context) {
    Widget testWidget = new MediaQuery(
        data: new MediaQueryData(),
        child: Consumer<ThemeProvider>(
          builder: (context, value, child) {
            return new MaterialApp(
              theme: value.darkTheme,
              home: MyHomePage(),
            );
          },
        ));
    return testWidget;
  }
}
