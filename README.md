# چه خبر؟ | Che Khabar

A Persian-first Flutter social-network starter application.

## Current status

This repository now contains the first runnable Flutter application shell:
- Persian right-to-left interface
- Home/feed placeholder and stories row
- Bottom navigation for Home, Search, Create Post, Messages, and Profile
- Android APK build workflow through GitHub Actions

## Build an Android APK

1. Open the **Actions** tab in this repository.
2. Select **Build Android APK**.
3. Choose **Run workflow** (or wait for the push-triggered run).
4. When the workflow succeeds, open its run and download the artifact named `che-khabar-release-apk`.

## Important next steps

The current app is a starter UI, not a finished social network. Real accounts, Google sign-in, phone sign-in (currently not selected), posts, media uploads, chat, notifications, moderation, and live streaming still require implementation and backend configuration.

Supabase is included as a dependency, but no project URL or anon key has been added. Never commit private keys, passwords, or service-role credentials. Configure public client values as GitHub Actions secrets before enabling backend features.

## Local development

Install Flutter stable, then run:

```bash
flutter pub get
flutter run
```
