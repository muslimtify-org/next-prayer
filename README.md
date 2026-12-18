# Next Prayer

A one-screen Flutter app that shows the next prayer and a live countdown to it, built on [`libmuslim`](https://pub.dev/packages/libmuslim). It is the companion project for the article "Prayer times in Flutter, offline, in under 200 lines".

![Next Prayer, Jakarta, Kemenag method](docs/screenshot.png)

## Run it

You need Flutter 3.44 or newer and a C compiler (clang or gcc on Linux, Xcode on macOS, MSVC on Windows). Android and iOS use the compilers that ship with their SDKs.

```sh
flutter pub get
flutter run
flutter test
```

All the app code is in `lib/main.dart`. The tests in `test/widget_test.dart` pin the clock to check the countdown before and after Isha.
