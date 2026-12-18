# Next Prayer

A one-screen Flutter app that shows the next prayer and a live countdown to it, built on [`libmuslim`](https://pub.dev/packages/libmuslim). It is the companion project for the article "Prayer times in Flutter, offline, in under 200 lines". 

Read on [Muslimtify website](https://www.muslimtify.org/blog/prayer-times-in-flutter-offline-with-libmuslim), [medium](https://medium.com/@rizkirakasiwi09/prayer-times-in-flutter-offline-in-under-200-lines-a47d0b223ee2?sharedUserId=rizkirakasiwi09) or [DEV Community](https://dev.to/rizukirr/prayer-times-in-flutter-offline-in-under-200-lines-414l)

![Next Prayer, Jakarta, Kemenag method](docs/screenshot.png)

## Run it

You need Flutter 3.44 or newer and a C compiler (clang or gcc on Linux, Xcode on macOS, MSVC on Windows). Android and iOS use the compilers that ship with their SDKs.

```sh
flutter pub get
flutter run
flutter test
```

All the app code is in `lib/main.dart`. The tests in `test/widget_test.dart` pin the clock to check the countdown before and after Isha.
