# Flutter's default rules are configured below.
# As of Flutter 3.10, the built-in R8 rules are generated from the
# core Flutter libraries and plugin dependencies, so these rules are no
# longer required.
#
# Consider migrating away from this file to the new rules generation system
# by deleting this file and passing --obfuscate to the build command.
#
# For more details, see:
# https://flutter.dev/docs/deployment/android#enabling-obfuscation
#
# This file is checked in to VCS, so you can customize it to fit your needs.
#
# To learn more about R8, see:
# https://developer.android.com/studio/build/shrink-code

# Add this rule to prevent ProGuard from removing the Workmanager classes
-keep class dev.fluttercommunity.workmanager.** { *; }
