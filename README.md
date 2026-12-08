# Digital Anumati iOS Consent SDK (`AnumatiConsent`)

Official **DPDP Act 2023** compliant Consent Management SDK for iOS (`iOS 13.0+`, `Swift 5.9+`, `UIKit`).

---

## Requirements & Compatibility

| Specification | Requirement |
|---|---|
| **SDK Version** | `0.2.2` |
| **Minimum iOS Target** | iOS 13.0+ |
| **Swift Toolchain** | Swift 5.9+ |
| **UI Framework** | UIKit (`UIViewController` presenter) |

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
3. Select **Up to Next Minor Version** starting at `0.2.2` and click **Add Package**.

**Via `Package.swift`:**
```swift
dependencies: [
    .package(url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk.git", from: "0.2.2")
]
```
Add `.product(name: "AnumatiConsent", package: "ios-consent-sdk")` to your target's dependencies.

### CocoaPods

Add the following to your `Podfile`:
```ruby
pod 'AnumatiConsent', :git => 'https://github.com/Sumeshwar-pandey/ios-consent-sdk.git', :tag => '0.2.2'
```
Then run:
```bash
pod install
```

---

## Integration Steps

### 1. Initialize the SDK

Initialize `AnumatiConsent.shared` once during app startup (e.g., in `AppDelegate` or your root `UIViewController`):

```swift
import AnumatiConsent

AnumatiConsent.shared.initialize(
    applicationId: "YOUR_APPLICATION_ID_HERE",
    baseURL: "https://da-uat-cm-api.dev-demo.in"
)
```

| Parameter | Type | Required | Description |
|---|---|---|---|
| `applicationId` | `String` | Yes | Application UUID registered in the Digital Anumati Admin Console. |
| `baseURL` | `String` | Yes | Consent API gateway URL (`http://` or `https://`). |

---

### 2. Tracker Notice

Displays the backend-driven consent sheet. If the user has already consented, `onResult` fires with their saved `ConsentRecord` without presenting UI.

```swift
AnumatiConsent.shared.showTrackerNotice(
    from: self,
    onResult: { record in
        print("Action: \(record.action), Status: \(record.status.name)")

        let analyticsApproved = record.purposes.contains {
            $0.name.localizedCaseInsensitiveContains("Analytics") && $0.granted
        }
        if analyticsApproved {
            // Initialize analytics / measurement SDKs
        }
    },
    onError: { error in
        print("Consent banner failed: \(error.localizedDescription)")
    }
)
```

To let users review or change their consent later, open the Tracker Preferences sheet:

```swift
AnumatiConsent.shared.showTrackerNotice(from: self, managePreferences: true)
```

---

### 3. Data Collection Banner (Lead & Form Capture)

```swift
AnumatiConsent.shared.showDataCollectionNotice(
    from: self,
    triggerKey: "YOUR_TRIGGER_KEY",
    onResult: { record in
        if record.action != "cancel" {
            print("Transaction ID: \(record.transactionId ?? ""), status: \(record.status.name)")
        }
    },
    onError: { error in
        print("Data collection error: \(error.localizedDescription)")
    }
)
```

---

### 4. Inline Consent Switch / Checkbox

```swift
AnumatiConsent.shared.setConsentCheckBox(
    isChecked: consentSwitch.isOn,
    triggerKey: "YOUR_TRIGGER_KEY",
    onResult: { record in
        print("Checkbox consent tx: \(record.transactionId ?? "")")
    },
    onError: { error in
        print("Checkbox consent failed: \(error.localizedDescription)")
    }
)
```

---

### 5. Backend Transaction Verification

Pass `AnumatiConsent.shared.getTransactionId()` (or `record.transactionId`) to your backend API payload so your server can verify the consent transaction with Digital Anumati before processing PII.

---

## API Reference

| Method | Description |
|---|---|
| `initialize(applicationId:baseURL:)` | Configures the SDK with your Application UUID and gateway URL. |
| `showTrackerNotice(from:managePreferences:onResult:onError:)` | Presents the App Tracker Notice if consent is required, or returns the saved state. `managePreferences: true` opens Tracker Preferences. |
| `showDataCollectionNotice(from:triggerKey:onResult:onError:)` | Presents the data-collection notice (purposes with checkboxes, data elements, Privacy Center) for the given `triggerKey`. |
| `setConsentCheckBox(isChecked:triggerKey:onResult:onError:)` | Records inline checkbox/switch consent without UI. |
| `withdrawAll(onResult:onError:)` | Withdraws all currently granted optional purposes. |
| `getConsentStatus(triggerKey:)` | Returns `.notCollected`, `.fullyGranted`, `.partiallyGranted`, or `.denied` (app-level, or for a `triggerKey`). |
| `getStoredConsentRecord(triggerKey:)` | Returns the locally persisted `ConsentRecord?`. |
| `getTransactionId()` | Returns the latest `transactionId` string, or `nil`. |
| `addConsentListener(_:)` / `removeConsentListener(_:)` | Observes consent decisions; remove with the returned token. |
| `reset()` | Clears local consent state and session identifiers (e.g., on logout). |

---

## License & Support

Copyright (c) 2026 Digital Anumati. All rights reserved. See [LICENSE](./LICENSE).  
- **Website:** https://digitalanumati.com  
- **Support Email:** info@digitalanumati.com
