# Launch posts: Prayer times in Flutter, offline, in under 200 lines

Attach `docs/screenshot.png` to every main post. Put links in the first comment or reply, not the post body.

Links:
- Medium: https://medium.com/@rizkirakasiwi09/prayer-times-in-flutter-offline-in-under-200-lines-a47d0b223ee2
- dev.to: https://dev.to/rizukirr/prayer-times-in-flutter-offline-in-under-200-lines-414l
- Source: https://github.com/muslimtify-org/next-prayer
- Package: https://pub.dev/packages/libmuslim

## LinkedIn

### Post

Most Flutter apps get prayer times from a web API. I wrote a tutorial that calculates them on the phone instead, so the screen still works on a plane or in a basement with no signal.

Prayer times come from the sun's position for a date and a place, which is a formula. libmuslim is a single-header C library I maintain that implements it for 21 published calculation methods, including KEMENAG, JAKIM, Umm al-Qura, Diyanet and ISNA. Its times agree with each authority's published timetables to within 1 or 2 minutes.

The libmuslim package on pub.dev wraps it for Flutter through FFI. The C source ships inside the package and a build hook compiles it for your target, so there is nothing to download and nothing to keep in sync.

The tutorial builds Next Prayer: a city picker, all 21 methods, today's five times and a live countdown to the next prayer. The whole app is 174 lines in one main.dart.

The step I'd point other Flutter developers to is the last one. Every prayer app ships the after-Isha bug at some point, where the countdown goes negative or shows yesterday's Fajr. Injecting the clock lets a widget test pin the time to 23:00 in Jakarta and check that the countdown rolls into tomorrow's Fajr, with the real C library running inside flutter test.

Tutorial and source are in the first comment. If your local mosque publishes a timetable that disagrees with one of the methods by more than two minutes, send it to me. That's the bug report I want most.

#Flutter #Dart #OpenSource

### First comment

Tutorial on Medium: https://medium.com/@rizkirakasiwi09/prayer-times-in-flutter-offline-in-under-200-lines-a47d0b223ee2
Same tutorial on dev.to: https://dev.to/rizukirr/prayer-times-in-flutter-offline-in-under-200-lines-414l
App source: https://github.com/muslimtify-org/next-prayer
Package: https://pub.dev/packages/libmuslim

## X

### Post

Prayer times in Flutter, calculated on the phone with no API call.

New tutorial: libmuslim is a C library with 21 calculation methods, compiled into your app through FFI. We build a next-prayer countdown in 174 lines, plus a widget test for the after-Isha bug.

### Reply

Tutorial: https://dev.to/rizukirr/prayer-times-in-flutter-offline-in-under-200-lines-414l
Source: https://github.com/muslimtify-org/next-prayer

### Follow-up post (at least an hour later)

The bug every prayer app ships once: after Isha, the countdown goes negative.

In Flutter, make the clock a constructor parameter (`clock = DateTime.now`). Then a widget test can pin 23:00 Jakarta and assert the next prayer is tomorrow's Fajr. Full walkthrough in my tutorial.

## Threads

### Post

I wrote a tutorial on calculating prayer times inside a Flutter app, with no server involved.

libmuslim is a C library with 21 published methods, including KEMENAG, JAKIM, Umm al-Qura, Diyanet and ISNA. The pub.dev package compiles it into your app through FFI. The tutorial builds a next-prayer countdown in 174 lines, including a test for the countdown after Isha.

Link in the reply.

Topic tag: Flutter

### Reply

https://medium.com/@rizkirakasiwi09/prayer-times-in-flutter-offline-in-under-200-lines-a47d0b223ee2
