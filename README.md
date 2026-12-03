# Digital Anumati iOS Consent SDK (`AnumatiConsent`)

Official **DPDP Act 2023** compliant Consent Management SDK for iOS (`UIKit` / `Swift 5.9+` / `iOS 13.0+`).

Distributed as a prebuilt `AnumatiConsent.xcframework` supporting both **Swift Package Manager (SPM)** and **CocoaPods**.

---

## Requirements

| Specification | Requirement |
|---|---|
| **SDK Version** | `0.1.2` |
| **iOS Target** | iOS 13.0+ |
| **Swift** | Swift 5.9+ |

---

## Installation

### Swift Package Manager (Recommended)

In Xcode: **File → Add Package Dependencies...** and enter:
```text
https://github.com/Sumeshwar-pandey/ios-consent-sdk.git
```
Select version `0.1.2` (`Up to Next Minor Version`).

Or in `Package.swift`:
```swift
dependencies: [
    .package(url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk.git", from: "0.1.2")
]
```
And add `.product(name: "AnumatiConsent", package: "ios-consent-sdk")` to your target's dependencies.

### CocoaPods

Add the following to your `Podfile`:
```ruby
pod 'AnumatiConsent', :git => 'https://github.com/Sumeshwar-pandey/ios-consent-sdk.git', :tag => '0.1.2'
```
Then run `pod install`.

---

## Quick Start

### 1. Initialize the SDK
Call `initialize` once at app startup (e.g., in `AppDelegate` or your root `UIViewController`):

```swift
import AnumatiConsent

AnumatiConsent.shared.initialize(
    applicationId: "YOUR_APPLICATION_ID_HERE",
    baseURL: "https://da-uat-cm-api.dev-demo.in"
)
```

### 2. Show Privacy / Cookie Consent Banner
```swift
AnumatiConsent.shared.showCookieBanner(
    from: self,
    onResult: { record in
        print("Action: \(record.action), Granted: \(record.granted)")
        let analyticsApproved = record.purposes.contains {
            $0.name.localizedCaseInsensitiveContains("Analytics") && $0.granted
        }
        if analyticsApproved {
            // Enable analytics trackers
        }
    },
    onError: { error in
        print("Consent error: \(error.localizedDescription)")
    }
)
```

### 3. Show Data Collection Banner (Forms / Lead Capture)
```swift
AnumatiConsent.shared.showDataCollectionBanner(
    from: self,
    triggerKey: "YOUR_TRIGGER_KEY",
    onResult: { record in
        print("Granted: \(record.granted), tx: \(record.transactionId ?? "")")
    },
    onError: { error in
        print("Data collection error: \(error.localizedDescription)")
    }
)
```

### 4. Inline Consent Checkbox / Switch
```swift
AnumatiConsent.shared.setConsentCheckBox(
    isChecked: consentSwitch.isOn,
    triggerKey: "YOUR_TRIGGER_KEY",
    onResult: { record in
        print("Recorded tx: \(record.transactionId ?? "")")
    },
    onError: { error in
        print("Checkbox consent error: \(error.localizedDescription)")
    }
)
```

### 5. Utility Methods
```swift
let status = AnumatiConsent.shared.getConsentStatus()
let stored = AnumatiConsent.shared.getStoredConsentRecord()
let txId = AnumatiConsent.shared.getTransactionId()
AnumatiConsent.shared.reset()
```

---

## Support

- **Website:** https://digitalanumati.com
- **Email:** info@digitalanumati.com
