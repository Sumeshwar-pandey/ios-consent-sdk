# Digital Anumati iOS Consent SDK (`AnumatiConsent`)

Official **DPDP Act 2023** compliant Consent Management SDK for iOS (`iOS 13.0+`, `Swift 5.9+`, `UIKit`).

---

## Requirements & Compatibility

| Specification | Requirement |
|---|---|
| **SDK Version** | [Latest release](https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/latest) |
| **Minimum iOS Target** | iOS 13.0+ |
| **Swift Toolchain** | Swift 5.9+ |
| **UI Framework** | SwiftUI or UIKit |

Register your app's bundle identifier and Apple Developer Team ID for your application in the Digital Anumati Admin Console.

---

## Installation

### Swift Package Manager (Recommended)

**Via Xcode:**
1. Open **File → Add Package Dependencies...**
2. Enter repository URL:
   ```text
   https://github.com/Sumeshwar-pandey/ios-consent-sdk.git
   ```
3. Keep the version Xcode suggests (the latest release) with **Up to Next Minor Version**, and click **Add Package**.

**Via `Package.swift`:**

Replace `<latest-version>` with the number of the [latest release](https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/latest).

```swift
dependencies: [
    .package(url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk.git", from: "<latest-version>")
]
```
Add `.product(name: "AnumatiConsent", package: "ios-consent-sdk")` to your target's dependencies.

### CocoaPods

Add the following to your `Podfile`:
```ruby
pod 'AnumatiConsent', :git => 'https://github.com/Sumeshwar-pandey/ios-consent-sdk.git', :tag => '<latest-version>'
```
Then run:
```bash
pod install
```

---

## SwiftUI Integration Steps

The examples below follow one app from startup to backend verification. The Tracker Preferences, data collection and toggle examples need iOS 14 or later, as does the SwiftUI `App` lifecycle.

### Step 1: Initialize the SDK

Initialize once, in the `init()` of your `App`:

```swift
import SwiftUI
import AnumatiConsent

@main
struct MyApp: App {
    init() {
        AnumatiConsent.shared.initialize(
            applicationId: "YOUR_APPLICATION_ID_HERE",
            baseURL: "https://da-uat-cm-api.dev-demo.in"
        )
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

| Parameter | Type | Required | Description |
|---|---|---|---|
| `applicationId` | `String` | Yes | Application UUID registered in the Digital Anumati Admin Console. |
| `baseURL` | `String` | Yes | Consent API gateway URL (`http://` or `https://`). |

### Step 2: Show the Tracker Notice

Add `.anumatiTrackerNotice` to your first screen. If the user has already consented, no UI is shown and `onResult` returns the saved `ConsentRecord`.

```swift
import SwiftUI
import AnumatiConsent

struct ContentView: View {
    var body: some View {
        Text("Home")
            .anumatiTrackerNotice(
                onResult: { record in
                    print("Action: \(record.action), status: \(record.status.name)")
                },
                onError: { error in
                    print("Consent notice failed: \(error.localizedDescription)")
                }
            )
    }
}
```

### Step 3: Let users change their consent

Open Tracker Preferences from a button, for example on your settings screen:

```swift
import SwiftUI
import AnumatiConsent

struct SettingsView: View {
    @State private var openPreferences = false

    var body: some View {
        Button("Manage Consent") { openPreferences = true }
            .anumatiTrackerNotice(manageConsent: $openPreferences)
    }
}
```

### Step 4: Ask for consent on a form

Use the data collection notice before you submit personal data. Replace `YOUR_TRIGGER_KEY` with the trigger key from the Admin Console.

```swift
import SwiftUI
import AnumatiConsent

struct EnquiryView: View {
    @State private var askConsent = false

    var body: some View {
        Button("Submit") { askConsent = true }
            .anumatiDataCollectionNotice(
                isPresented: $askConsent,
                triggerKey: "YOUR_TRIGGER_KEY",
                onResult: { record in
                    print("Transaction ID: \(record.transactionId ?? ""), status: \(record.status.name)")
                },
                onError: { error in
                    print("Consent notice failed: \(error.localizedDescription)")
                }
            )
    }
}
```

### Step 5: Record an inline toggle (optional)

If your form has its own consent switch, record its value without showing a notice. `accepted: true` grants every purpose of the `triggerKey`; `accepted: false` withdraws every purpose, including required purposes.

```swift
import SwiftUI
import AnumatiConsent

struct NewsletterView: View {
    @State private var agreed = false

    var body: some View {
        Toggle("I agree to receive updates", isOn: $agreed)
            .onChange(of: agreed) { value in
                AnumatiConsent.shared.setDataCollectionConsent(
                    accepted: value,
                    triggerKey: "YOUR_TRIGGER_KEY",
                    onResult: { record in
                        print("Checkbox consent tx: \(record.transactionId ?? "")")
                    },
                    onError: { error in
                        print("Checkbox consent failed: \(error.localizedDescription)")
                    }
                )
            }
    }
}
```

### Step 6: Verify on your backend

Send `record.transactionId` (or `AnumatiConsent.shared.getTransactionId()`) in your API payload. Your server verifies the consent transaction with Digital Anumati before it processes personal data.

---

## UIKit

Initialize in your `AppDelegate`, then call the methods from a view controller:

```swift
AnumatiConsent.shared.showTrackerNotice(from: self)
AnumatiConsent.shared.showTrackerNotice(from: self, manageConsent: true)
AnumatiConsent.shared.showDataCollectionNotice(from: self, triggerKey: "YOUR_TRIGGER_KEY")
```

---

## API Reference

| Method | Description |
|---|---|
| `initialize(applicationId:baseURL:)` | Configures the SDK with your Application UUID and gateway URL. |
| `showTrackerNotice(from:manageConsent:onResult:onError:)` | Presents the App Tracker Notice if consent is required, or returns the saved state. `manageConsent: true` opens Tracker Preferences. |
| `showDataCollectionNotice(from:triggerKey:onResult:onError:)` | Presents the data-collection notice (purposes with checkboxes, data elements, Privacy Center) for the given `triggerKey`. |
| `setDataCollectionConsent(accepted:triggerKey:onResult:onError:)` | Grants (`true`) or withdraws (`false`) every purpose of a trigger key without UI. |
| `withdrawAll(onResult:onError:)` | Withdraws all currently granted optional purposes. |
| `getConsentStatus(triggerKey:)` | Returns `.notCollected`, `.fullyGranted`, `.partiallyGranted`, or `.denied` (app-level, or for a `triggerKey`). |
| `getStoredConsentRecord(triggerKey:)` | Returns the locally persisted `ConsentRecord?`. |
| `.anumatiTrackerNotice` / `.anumatiTrackerNotice(manageConsent:)` / `.anumatiDataCollectionNotice(isPresented:triggerKey:)` | SwiftUI modifiers for the notices above. |
| `getTransactionId()` | Returns the latest `transactionId` string, or `nil`. |
| `addConsentListener(_:)` / `removeConsentListener(_:)` | Observes consent decisions; remove with the returned token. |
| `reset()` | Clears local consent state and session identifiers (e.g., on logout). The SDK stays initialized. |

---

## License & Support

Copyright (c) 2026 Digital Anumati. All rights reserved. See [LICENSE](./LICENSE).  
- **Website:** https://digitalanumati.com  
- **Support Email:** info@digitalanumati.com
