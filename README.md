# چه خبر؟ | Che Khabar

Persian-first Flutter social app starter.

## Implemented
- Persian right-to-left interface.
- Google-only sign-in through Supabase OAuth; no phone-number login.
- Auth gate, home, stories placeholder, search, create-post, messages and profile tabs.
- Android OAuth callback: `com.chekhabar.app://login-callback/`.
- GitHub Actions release APK build.

## Required provider configuration
Google sign-in requires owner setup:
1. Create/open a Supabase project.
2. In Authentication -> Providers -> Google, enable Google and add the Google OAuth Client ID and Client Secret.
3. In Authentication -> URL Configuration, allow this redirect URL exactly: `com.chekhabar.app://login-callback/`.
4. In GitHub repository Settings -> Secrets and variables -> Actions -> Variables, add `SUPABASE_URL` (project URL) and `SUPABASE_ANON_KEY` (publishable/anon key).
5. Re-run **Build Android APK**.

Do not commit Google client secrets or Supabase service-role keys. Google credentials belong in Supabase provider settings.

The APK build can complete without these values, but the app will show a setup notice until they are added. Once configured, Google OAuth can be tested on a device.
