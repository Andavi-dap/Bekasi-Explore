Steps to secure Google Maps API key for the Android app:

1. Add your API key to `local.properties` (NOT committed to source control):

   In the project's root `local.properties` add the line:

   GOOGLE_MAPS_API_KEY=YOUR_KEY_HERE

   Note: the Gradle script in `android/app/build.gradle.kts` reads `GOOGLE_MAPS_API_KEY` via `project.findProperty` and injects it as a manifest placeholder.

2. OR add to `~/.gradle/gradle.properties` (global) or project's `gradle.properties` if you prefer. Use the same key name `GOOGLE_MAPS_API_KEY`.

3. The AndroidManifest now uses a manifest placeholder and the Gradle script injects the key at build time.

4. iOS: also configure the API key via AppDelegate (if using google_maps_flutter on iOS) — see plugin docs for details.

5. Remove any hard-coded API keys from source and never commit secrets into version control.

If you want, I can add a small script to automatically add the key to `local.properties` on your machine (requires you to confirm the key).