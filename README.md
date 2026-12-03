# Digital Anumati iOS Consent SDK (`AnumatiConsent`)

Enterprise-grade **DPDP Act 2023** compliant Consent Management SDK for iOS (`iOS 13.0+`, `Swift 5.9+`, `UIKit`).

Distributed as a prebuilt binary `AnumatiConsent.xcframework` supporting **Swift Package Manager (SPM)** and **CocoaPods**, with backend-driven notice configuration, granular purpose controls, multi-language localization, and verifiable consent transaction IDs.

---

## Requirements & Compatibility

| Specification | Requirement |
|---|---|
| **Latest Version** | `0.1.2` |
| **Minimum iOS Target** | iOS 13.0+ |
| **Swift Toolchain** | Swift 5.9+ |
| **UI Framework** | UIKit (`UIViewController` presenter) |
| **Distribution** | Swift Package Manager (SPM), CocoaPods |

---

## Installation

### Swift Package Manager (Recommended)

**Via Xcode:**
1. Open **File → Add Package Dependencies...**
2. Enter repository URL:
   ```text
   https://github.com/Sumeshwar-pandey/ios-consent-sdk.git
   ```
3. Select **Up to Next Minor Version** starting at `0.1.2` and click **Add Package**.

**Via `Package.swift`:**
```swift
dependencies: [
    .package(url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk.git", from: "0.1.2")
]
```
Add `.product(name: "AnumatiConsent", package: "ios-consent-sdk")` to your target's dependencies.

### CocoaPods

Add the following to your `Podfile`:
```ruby
pod 'AnumatiConsent', :git => 'https://github.com/Sumeshwar-pandey/ios-consent-sdk.git', :tag => '0.1.2'
```
Then run:
```bash
pod install
```

---

## Integration Guide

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

### 2. Privacy / Cookie Consent Banner

Displays the backend-driven consent sheet. If the user has already consented (`shouldShowBanner == false`), `onResult` fires immediately with their stored `ConsentRecord` without presenting UI.

```swift
AnumatiConsent.shared.showCookieBanner(
    from: self,
    onResult: { record in
        print("Action: \(record.action), Granted: \(record.granted)")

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

---

### 3. Data Collection Banner (Lead & Form Capture)

Use `showDataCollectionBanner` for lead generation, registration, or contact forms configured with a `triggerKey`:

```swift
AnumatiConsent.shared.showDataCollectionBanner(
    from: self,
    triggerKey: "YOUR_TRIGGER_KEY",
    onResult: { record in
        if record.granted {
            print("Transaction ID: \(record.transactionId ?? "")")
        }
    },
    onError: { error in
        print("Data collection error: \(error.localizedDescription)")
    }
)
```

---

### 4. Inline Consent Switch / Checkbox

For native forms with your own checkbox/switch UI, record consent directly without displaying a modal dialog:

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

After data collection or checkbox consent, pass `AnumatiConsent.shared.getTransactionId()` (or `record.transactionId`) to your backend API payload so your server can verify the consent transaction with Digital Anumati before processing PII.

---

## API Reference

| Method | Description |
|---|---|
| `initialize(applicationId:baseURL:)` | Configures the SDK with your Application UUID and gateway URL. |
| `showCookieBanner(from:onResult:onError:)` | Presents the privacy/cookie notice if consent is required, or returns cached state. |
| `showDataCollectionBanner(from:triggerKey:onResult:onError:)` | Presents a form/data-collection notice for the given `triggerKey`. |
| `setConsentCheckBox(isChecked:triggerKey:bannerType:onResult:onError:)` | Records inline checkbox/switch consent without UI. |
| `toggleConsent(purposeIds:onResult:onError:)` | Toggles specific purpose IDs on the backend. |
| `withdrawAll(onResult:onError:)` | Withdraws all currently granted optional purposes. |
| `getConsentStatus()` | Returns `.notCollected`, `.granted`, `.partiallyGranted`, or `.denied`. |
| `getStoredConsentRecord()` | Returns the locally persisted `ConsentRecord?`. |
| `getTransactionId()` | Returns the latest `transactionId` string, or `nil`. |
| `reset()` | Clears local consent state and session identifiers (e.g., on logout). |

---

## License & Support

Copyright (c) 2026 Digital Anumati. All rights reserved. See [LICENSE](./LICENSE).  
- **Website:** https://digitalanumati.com  
- **Support Email:** info@digitalanumati.com
