#!/usr/bin/env bash
# Run from ios/ after XcodeGen. Select a current simulator, preferring the base iPhone 17.
set -euo pipefail
device=$(xcrun simctl list devices available -j | python3 -c '
import json, sys
choices = [(name.split("iOS-")[-1], d) for name, devices in json.load(sys.stdin)["devices"].items()
           for d in devices if "iOS-" in name and d["name"].startswith("iPhone")]
print(max(choices, key=lambda x: (list(map(int, x[0].split("-"))), x[1]["name"] == "iPhone 17", x[1]["name"]))[1]["udid"])')
xcrun simctl bootstatus "$device" -b
xcrun simctl ui "$device" appearance dark
args=(-project Tether.xcodeproj -scheme Tether -configuration Debug -destination "id=$device" -derivedDataPath preview-build -skipMacroValidation CODE_SIGNING_ALLOWED=NO -quiet)
xcodebuild "${args[@]}" build
app=preview-build/Build/Products/Debug-iphonesimulator/Tether.app
bundle=$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Info.plist")
xcrun simctl install "$device" "$app"
mkdir -p preview
capture() {
  local name=$1
  shift
  xcrun simctl launch --terminate-running-process "$device" "$bundle" -TetherDemo -TetherDemoQuiet -TetherDemoLinked "$@"
  sleep 6
  xcrun simctl io "$device" screenshot "preview/$name.png"
}
capture messages -TetherDemoMessages
capture chat -TetherDemoThread -TetherDemoPreviewTexts
capture call -TetherDemoCall -TetherDemoDialing -TetherDemoNoAnimations
capture active -TetherDemoCall
capture link -TetherDemoPhoneTools
capture persian -TetherDemoThread -TetherDemoPreviewTexts -AppleLanguages '(fa)' -AppleLocale fa_IR
xcrun simctl terminate "$device" "$bundle" || true
xcodebuild "${args[@]}" -resultBundlePath Personal.xcresult -parallel-testing-enabled NO -only-testing:TetherTests/AppModelReceivedTests/testDisconnectHistorySurvivesReconnect -only-testing:TetherTests/AppModelReceivedTests/testPersonalStatusRefresh -only-testing:TetherTests/AppModelReceivedTests/testPersonalEmojiRendering test

xcrun xcresulttool get test-results summary --path Personal.xcresult | python3 -c '
import json, sys
summary = json.load(sys.stdin)
print("Personal tests passed:", summary["passedTests"])
assert summary["passedTests"] >= 3 and summary["failedTests"] == 0'

xcodebuild -project Tether.xcodeproj -scheme TetherUI -configuration Debug -destination "id=$device" -derivedDataPath preview-build -skipMacroValidation CODE_SIGNING_ALLOWED=NO -parallel-testing-enabled NO -only-testing:TetherUITests/MessagesUITests/testPinConversation -only-testing:TetherUITests/MessagesUITests/testTappingAConversationOpensItAndBackReturns -resultBundlePath BackTest.xcresult test || { xcrun xcresulttool get test-results tests --path BackTest.xcresult; xcrun xcresulttool get test-results summary --path BackTest.xcresult; exit 65; }
xcrun xcresulttool get test-results summary --path BackTest.xcresult | python3 -c 'import json,sys; s=json.load(sys.stdin); print("Back and pin UI tests passed:",s["passedTests"]); assert s["passedTests"] >= 2 and s["failedTests"] == 0'

xcodebuild -project Tether.xcodeproj -scheme TetherUI -configuration Debug -destination "id=$device" -derivedDataPath preview-build -skipMacroValidation CODE_SIGNING_ALLOWED=NO -parallel-testing-enabled NO -only-testing:TetherUITests/PhoneUITests/testKeypadSuggestsMatchingContact -only-testing:TetherUITests/PhoneUITests/testKeypadDoesNotMoveWhenSuggestionsAppear -resultBundlePath KeypadTest.xcresult test
xcrun xcresulttool get test-results summary --path KeypadTest.xcresult | python3 -c 'import json,sys; s=json.load(sys.stdin); print("Keypad UI tests passed:",s["passedTests"]); assert s["passedTests"] >= 1 and s["failedTests"] == 0'
