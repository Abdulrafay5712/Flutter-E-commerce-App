# Migrate to Dart Null Safety

The project is currently using an old SDK constraint and pre-null-safety syntax, which is incompatible with the current Dart SDK (3.12.2). This plan outlines the steps to upgrade the project to Dart 3.0+ and migrate all code to null safety.

## Proposed Changes

### Configuration

#### [MODIFY] [pubspec.yaml](file:///C:/Users/Rafay/Documents/GitHub/flutter_ecommerce_app/pubspec.yaml)
- Update SDK constraint to `">=3.0.0 <4.0.0"`.
- Update dependencies to null-safe versions:
    - `cupertino_icons: ^1.0.8`
    - `google_fonts: ^6.2.1`

### Source Code Migration

All `.dart` files in `lib/` and `test/` will be updated to null-safe syntax. This includes:
- Updating constructors to use `Key? key`.
- Identifying nullable fields and parameters and adding `?`.
- Using the `required` keyword for mandatory named parameters.
- Removing `@required` (if any) and replacing with `required`.
- Fixing any type mismatches caused by null safety.

#### [MODIFY] All files in [lib/](file:///C:/Users/Rafay/Documents/GitHub/flutter_ecommerce_app/lib/) and [test/](file:///C:/Users/Rafay/Documents/GitHub/flutter_ecommerce_app/test/)

## Verification Plan

### Automated Tests
- Run `flutter pub get` to verify dependencies.
- Run `flutter analyze` to check for static analysis errors.
- Run `flutter test` to ensure existing tests pass after migration.

### Manual Verification
- Build and run the app to ensure UI and functionality remain intact.
