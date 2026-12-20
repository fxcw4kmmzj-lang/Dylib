# FF-AC-Test-Dylib

Production-ready iOS dynamic library (.dylib) intended for injection into a Unity-based mobile game via TrollStore / sideload injection tooling.

## Features
- Floating draggable overlay button
- Toggleable control panel
- Graceful degradation and null-checks
- Arm64 iOS compatible

## Building
```bash
make clean
make all
```

## Injection
Use your preferred TrollStore or sideload injection tool to inject `build/libFFACTest.dylib` into the target application.
