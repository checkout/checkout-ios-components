# Change Log

All notable changes to this project will be documented in this file.
`checkout-ios-components` adheres to [Semantic Versioning](http://semver.org/).

#### 2.x Releases

## [3.4.0](https://github.com/checkout/checkout-ios-components/releases/tag/3.4.0)

Released on 24.12.2026

Updates:

- **What's new**
   - [ADDED] Support of OmanNet card scheme

##

## [3.3.0](https://github.com/checkout/checkout-ios-components/releases/tag/3.3.0)

Released on 17.12.2026

Updates:

- **What's new**
   - [ADDED] Support of EFTPOS card scheme

##

## [3.2.0](https://github.com/checkout/checkout-ios-components/releases/tag/3.2.0)

Released on 10.12.2026

Updates:

- **What's new**
   - [ADDED] Wallet tokenization only mode
   - [ADDED] Twint payment method
   - [UPDATED] Show Mada scheme icon in prominent position

##

## [3.1.0](https://github.com/checkout/checkout-ios-components/releases/tag/3.1.0)

Released on 03.12.2026

Updates:

- **What's new**
   - [ADDED] Delete saved cards functionality
   - [ADDED] StableCoin payment method
   - [ADDED] EPS payment method
   - [ADDED] Alma payment method
   - [ADDED] Benefit payment method
   - [ADDED] Vipps payment method
   - [ADDED] MobilePay payment method
   - [ADDED] QPay payment method
   - [ADDED] Multibanco payment method
   - [ADDED] Przelewy24 (P24) payment method

##

## [3.0.0](https://github.com/checkout/checkout-ios-components/releases/tag/3.0.0)

Released on 24.11.2026

Updates:

- **What's new**
   - [ADDED] Merchant-specific subdomain (MSSD) routing via baseUrlPrefix
   - [ADDED] Optional Risk data, including the device session ID, in tokenisation results
   - [ADDED] Hide redirect info text when pay button is hidden or component is standalone
   - [FIXED] Autofill OTP from keyboard toolbar
   - [FIXED] Re-entry OTP code prevent user login to RememberMe component
   - [FIXED] Focus the Remember Me input after tapping Edit
   - [FIXED] Fit phone country code text in its field
   - [FIXED] Trigger onError callback when user dismiss ASWebAuthentication for APMs

##

## [2.10.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.10.0)

Released on 29.10.2026

Updates:

- **What's new**
   - [ADDED] onAuthorized callback
   - [FIXED] background colour from design token

##

## [2.9.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.9.0)

Released on 09.10.2026

Updates:

- **What's new**
   - [ADDED] iDeal payment method
   - [ADDED] Knet payment method

##

## [2.8.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.8.0)

Released on 06.10.2026

Updates:

- **What's new**
   - [ADDED] Saved cards with RememberMe in Flow
   - [ADDED] Remember Me account lookup by prefilled phone number
   - [UPDATED] Risk SDK version to 6.0.1

##

## [2.7.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.7.0)

Released on 24.09.2026

Updates:

- **What's new**
   - [ADDED] Pre-fill Cardholder name field

##

## [2.6.1](https://github.com/checkout/checkout-ios-components/releases/tag/2.6.1)

Released on 14.09.2026

Updates:

- **What's new**
   - [FIXED]: Wrong value for isValid property in onChange callback.
   - [FIXED]: Position of clear icon in RememberMe search bar in RTL.
   - [FIXED]: Unable to hide RememberMe component with passing nil to RememberMeConfiguration.

##

## [2.6.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.6.0)

Released on 27.08.2026

Updates:

- **What's new**
   - [ADDED] Merchant Saved Card component
   - [ADDED] CVV component
   - [ADDED] Support for Remember Me countries: Jordan, Kuwait, Morocco, Palestine, and Tunisia
   - [UPDATED] OnTokenised callback now includes consent checkbox value
   - [UPDATED] Remember Me wallet now displays a Pay button for each row

##

## [2.5.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.5.0)

Released on 03.08.2026

Updates:

- **What's new**
   - [ADDED] Klarna payment method

##

## [2.4.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.4.0)

Released on 31.07.2026

Updates:

- **What's new**
   - [ADDED] Klarna payment method
   - [FIXED] Improved RememberMe Sign up Design spacing

##

## [2.3.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.3.0)

Released on 16.07.2026

Updates:

- **What's new**
   - [ADDED] Show CVV field for all cards in RememberMe component
   -  [ADDED] Add card to wallet process when ApplePay is enable but there is no card in the wallet
   -  [FIXED] Update email format regex to accept any depth email domain like @checkout.co.uk or @checkout.api.sandbox.co.uk
   -  [FIXED] UI issues on CheckboxView

##

## [2.2.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.2.0)

Released on 01.07.2026

Updates:

- [ADDED] STC Pay payment method
- [ADDED] Support for Jaywan card scheme
- [ADDED] Keyboard management buttons to all input fields
- [UPDATED] Tabby and Tamara payment methods now pre-populate the phone number from the payment session
- [UPDATED] Tamara logo updated
- [UPDATED] Tabby, Tamara, and STC Pay now support custom payment button functionality
- [FIXED] Issue on some CB card numbers

##

## [2.1.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.1.0)

Released on 10.06.2026

Updates:

-  [ADDED] Enhanced Apple Pay configuration to enable multiple payment button types and styles 

-   Includes a 1 to 1 mapping of the apple pay button provided [types](https://developer.apple.com/documentation/PassKit/PKPaymentButtonType) and [styles](https://developer.apple.com/documentation/passkit/pkpaymentbuttonstyle)

- With types inclusive of buy, subscribe, plain, setup, instore, donate, checkout etc.
- Dark and light mode support.

##

## [2.0.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.0.0)

Released on 04.06.2026

Updates:

- [ADDED] Optionally importable Alternative Payment Method Support  for Redirect only methods
- [ADDED] Tabby
- [ADDED] Tamara
- [NOTE] => For these payment methods we do not support onchange, handlesubmit, isvalid, isavailable and custom pay button functionality in this version (These enhancements will be available in the next release).
- [FIXED] Design improvements
- [FIXED] Apple Pay Sheet not dismissing in UIKit projects

##

#### 1.x Releases

## [2.8.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.8.0)

Released on 06.10.2026

Updates:

- **What's new**
   - [ADDED] Saved cards with RememberMe in Flow
   - [ADDED] Remember Me account lookup by prefilled phone number
   - [UPDATED] Risk SDK version to 6.0.1

##

## [2.7.0](https://github.com/checkout/checkout-ios-components/releases/tag/2.7.0)

Released on 24.09.2026

Updates:

- **What's new**
   - [ADDED] Pre-fill Cardholder name field

##

## [2.6.1](https://github.com/checkout/checkout-ios-components/releases/tag/2.6.1)

Released on 14.09.2026

Updates:

- **What's new**
   - [FIXED]: Wrong value for isValid property in onChange callback.
   - [FIXED]: Position of clear icon in RememberMe search bar in RTL.
   - [FIXED]: Unable to hide RememberMe component with passing nil to RememberMeConfiguration.

##

## [1.9.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.9.0)

Released on 07.05.2026

Updates:

- **What's new**
   - [ADDED] Keyboard management buttons to toolbar
   - [ADDED] New feature flag for disable forwarding emails
   - [FIXED] Triggering onCardBinChanged when user re-select Add Card view in RememberMe component

##

## [1.8.3](https://github.com/checkout/checkout-ios-components/releases/tag/1.8.3)

Released on 29.04.2026

Updates:

- **What's new**

   - [FIXED] Using handleSubmit callback with RememberMe component for Mada cards

##

## [1.8.2](https://github.com/checkout/checkout-ios-components/releases/tag/1.8.2)

Released on 22.04.2026

Updates:

- **What's new**
   - [FIXED] Triggering onCardBinChanged callback if selected RememberMe card is Mada

##

## [1.8.1](https://github.com/checkout/checkout-ios-components/releases/tag/1.8.1)

Released on 16.04.2026

Updates:

- **What's new**
   - [ADDED] 3DS logging improvements 
   - [ADDED] India to supported countries for RememberMe component
   - [FIXED] Using handleSubmit callback with RememberMe component
   - [FIXED] Triggering onCardBinChanged callback when CardMetaData is null

##

## [1.8.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.8.0)

Released on 02.04.2026

Updates:

- **What's new**
   - [ADDED] Cardholder name max length field to Card Configuration
   - [ADDED] Default RememberMe configuration to Card Configuration
   - [ADDED] New navigation flow buttons to Authentication screen of RememberMe component
   - [FIXED] Prevent having space only input for cardholder name textField

##

## [1.7.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.7.0)

Released on 24.03.2026

Updates:

- **What's new**
   - [ADDED] CVV field optionality to CardConfigurations 

##

## [1.6.2](https://github.com/checkout/checkout-ios-components/releases/tag/1.6.2)

Released on 19.03.2026

Updates:

- **Bug Fixes**
  - [FIXED] OTP input fields issue

##

## [1.6.1](https://github.com/checkout/checkout-ios-components/releases/tag/1.6.1)

Released on 17.03.2026

Updates:

- **What's new**
   - [ADDED] paymentId to ErrorDetails in the onError callback. 

- **Bug Fixes**

##

## [1.6.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.6.0)

Released on 05.03.2026

Updates:

- **What's new**
  - [ADDED] Accepted card types configurations which enable merchants to specify which card types are accepted
  
  - New acceptedCardTypes field
  
  - Update Sample application to have new settings related to acceptedCardTypes
  
  - Replaced KMP-based RememberMe component with a high-performance native Swift version
  
- **Public API Change**
  - [ADDED] acceptedCardTypes field to Card and ApplePay configurations

- **Bug Fixes**

##

## [1.5.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.5.0)

Released on 12.02.2026

Updates:

- **What's new**
  - [Added] Support Mada in RememberMe component (making cvv mandatory for Mada cards). Both cobranded schemes are also shown for a saved card and during scheme detection during first time payments.
  
- **Bug Fixes**

##

## [1.4.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.4.0)

Released on 12.01.2026

Updates:

- **What's new**
  - Added Accepted card scheme configurations which enable merchants to specify which card schemes are accepted

  - Added a new CardConfigurations, ApplePayConfiguration structs to wrap all configuration fields

  - New acceptedCardScheme field

  - Update Sample application to have new settings related to acceptedCardScheme
  
- **Public API Change**
  - Added CardConfiguration and ApplePayConfiguration
  - Added acceptedCardScheme field to both configurations
  - Updated Move displayCardHolderName field to CardConfiguration model
  
- **Bug Fixes**

##


## [1.3.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.3.0)

Released on 02.12.2025

Updates:

- **Improvements**
  - Merchant has the control to show or hide Card holder name field.
  - Apple Pay payment request accurately reflects the total type (PKPaymentSummaryItemType) value.
  - Upgrade minimum Risk SDK version to be 4.0.1

##


## [1.2.6](https://github.com/checkout/checkout-ios-components/releases/tag/1.2.6)

Released on 05.11.2025

Updates:
  
- **Improvements**
  - Handle Maestro cards on Mastercard rails.

##

## [1.2.5](https://github.com/checkout/checkout-ios-components/releases/tag/1.2.5)

Released on 24.10.2025

Updates:
  
- **Improvements**
  - Mandatory Address: Made the Address component required when configured, with clearer validation and messaging.
  - Australia states: Added state/territory support and validation for AU addresses.

- **Bug Fixes**
  - Resolved UX validation issues for Flow card fields for consistent inline and on-submit errors.
  - CVV is no longer cleared when editing the card number.
  - Fixed CVV validation when the value starts with 0.

##

## [1.2.4](https://github.com/checkout/checkout-ios-components/releases/tag/1.2.4)

Released on 13.10.2025

Updates:
  
- Fixes a bug relevant to the invalid signature of a dependency.
  
##

## [1.2.1](https://github.com/checkout/checkout-ios-components/releases/tag/1.2.1)

Released on 13.08.2025

Updates:
  
- Minor bugfixes.
  
##

## [1.2.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.2.0)

Released on 13.08.2025

Updates:
  
- ** Remember Me Feature Implementation **  
  - The Remember Me feature enables customers to save their card details during checkout. The next time the customer shops at any merchant that has Remember Me enabled, we display their saved card details. This means you can provide a faster checkout experience even if the customer did not save their details directly with you.  
  
- ** Bug Fixes **
  - Bugfix for optional phone number in address component blocking the payments.
  - Update Cartes Bancaires logo.
  
##

## [1.1.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.1.0)

Released on 13.08.2025

Updates:
  
- ** Public API Changes **  
  - Updates `onTokenized` callback to return `APICallResult`, giving the merchants control over the payments by looking at the token details (accept or reject).
  - Adds `update()` function to refresh the Apple Pay amount in the payment sheet UI. In this case, `handleSubmit` function must be used to submit the updated payment session.  
  - Adds `showPayButton` property to Apple Pay component to let merchants to be able to hide the Apple Pay button. In this case, the merchants must follow Apple Pay Guideline and present Apple Pay logo as well as to abide by all the other requirements mentioned here: https://developer.apple.com/design/human-interface-guidelines/apple-pay

- ** User Interaction Callbacks **  
  - Adds `onCardBinChanged` to surface BIN changes, enabling scheme-specific discounts or hiding the payment button.
  - Adds `handleSubmit` to submit the payment session request; to apply changes, submit the updated request with the provided `SessionData`.
  
- ** Bug Fixes **
  - Fixes a bug that blocked some card numbers from going through.
  
##

## [1.0.1](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.1)

Released on 30.06.2025

Updates:
  
- ** Apple Pay HotFix ** 
  - Fixes a bug that led Apple Pay Payments to be blocked.

##

## [1.0.0](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0)

Released on 27.06.2025

Updates:
  
- ** New Implicitly Available Features** 
  - Sample application has more settings to custimize flow UI
  - Flow SDK is now GA 

##

## [1.0.0-beta-9](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-9)

Released on 24.06.2025

Updates:
  
- ** New Implicitly Available Features** 
  - Supported state selection for the US and Canada, with a dedicated ZIP code field for US users.
  - Various internal improvements and maintenance updates.
  - Fixed CVV length validation in the Card component based on the detected card scheme.
  - Improved handling of edge cases related to card scheme selection.

##

## [1.0.0-beta-8](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-8)

Released on 02.06.2025

Updates:

- **Public API Changes**  
  – Updated `onTokenized` callback argument type from `TokenDetails` to `TokenizationResult`.
  
- ** New Implicitly Available Features** 
  - Added compliant consumer scheme choice mechanism for co-badged Cartes Bancaires cards. When a Cartes Bancaires card co-badged with Visa or Mastercard is detected, consumers now see both scheme icons displayed at parity and can select their preferred payment scheme.
  - What’s New
    - Dual scheme icon display for co-badged Cartes Bancaires cards
    - Interactive card scheme selection user interface
    - Compliant with the card scheme choice regulations in France
    - Seamless fallback for non-co-badged cards

## [1.0.0-beta-7](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-7)

Released on 15.05.2025

Updates:

- **User interaction Callback**  
  – Added an `onChange` callback to give merchants control over the payment button. This allows them to customize the button's appearance and toggle its enabled state based on validation results by calling `isValid`. For example, merchants can require users to accept terms before enabling the button, depending on interactions with card fields or switching between payment methods. Once all conditions are satisfied, merchants can trigger the payment flow by calling `submit()`.
- ** Public API changes** 
  - The `Actionable` changed to a type alias that groups multiple protocols. A component conforming to `Actionable` can be described, rendered, tokenized, and submitted.
  - The `Describable` represents the component’s name. 
  - The `Callbacks` now return a component conforming to the `Describable` protocol instead of `Actionable`.

## [1.0.0-beta-6](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-6)

Released on 15.04.2025

Updates:

-   **Address Component** – Introduced a new Address Component, providing a streamlined and user-friendly interface for collecting customer address information. This component simplifies address input, improving the checkout experience and reducing potential errors.

## [1.0.0-beta-5](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-5)

Released on 19.03.2025

Updates:

- **Fix Apple Pay Button Bug** – Fixes the view hierarchy that prevented the Apple Pay Button to receive the tap gestures.

## [1.0.0-beta-4](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-4)

Released on 13.03.2025

Updates:

- **Risk SDK Integration** – Risk SDK calls are now integrated as part of Flow SDK. This is automatically done behind the scenes and requires no code change.
- **Card Tokenisation Callback** – A new optional callback is added - `onTokenized()` alongside a new function to trigger it `tokenize()`. Ability to hide the pay button in addition to pay button modes: `tokenize and payment` are also implemented.

## [1.0.0-beta-3](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-3)

Released on 11.02.2025

Updates:

- **Fix a Distribution Setting** – Fixing a distribution setting that allows backwards compatibility with Xcode versions.

## [1.0.0-beta-2](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-2)

Released on 07.02.2025

Updates:

- **Improved Dependencies & Integration** – Improved dependencies and made integration easier.
- **Signed XCFramework** – XCFramework is now signed so you can verify the source safely.
- **Locale Fixes** – Fixed locale strings so that they always match the payment session counterpart.

## [1.0.0-beta-1](https://github.com/checkout/checkout-ios-components/releases/tag/1.0.0-beta-1)

Released on 30.01.2025

Updates:

- **End-to-End Payment Experience** – Delivering a seamless, secured and integrated payment journey.

- **Apple Pay** – Added support for Apple Pay as a payment method.

- **Card Payments** – Introduced a complete card payment experience, including card scheme detection and input validation.

- **3DS Authentication Challenge Handling** – Introduced webview handling for 3DS authentication.

- **Multi-Language Support** – Available in 23 languages, with customizable locale settings and full support for right-to-left (RTL) layouts.

- **Visual Customization** – Enhanced UI customization options for a more tailored user experience.

- **Swift Package Manager (SPM)** – Available via SPM for easier integration and dependency management.
