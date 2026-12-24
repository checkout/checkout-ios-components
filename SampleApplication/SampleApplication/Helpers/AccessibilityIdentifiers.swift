//  Copyright © 2025 Checkout.com. All rights reserved.

import Foundation

enum AccessibilityIdentifier {
  enum MainView: String {
    case renderFlowComponent = "render_flow_component_button"
    case settingsButton = "settings_button"
    case cvvTokenLabel = "cvv_token_label"
    case cvvTokenizationErrorLabel = "cvv_tokenization_error_label"
    case merchantSubmitButton = "merchant_submit_button"
    case callbackLogButton = "callback_log_button"
  }

  enum CallbackLogView: String {
    case screen = "callback_log_screen"
    case closeButton = "callback_log_close_button"
    case clearButton = "callback_log_clear_button"

    static func entry(index: Int) -> String {
      "callback_log_entry_\(index)"
    }
  }
  
  enum SettingsView: String {
    case appearancePicker = "appearance_picker"
    case defaultAppearanceOption = "default_appearance_option"
    case darkThemeOption = "dark_theme_option"
    case environmentPicker = "environment_picker"
    case sandboxEnvironmentOption = "sandbox_environment_option"
    case productionEnvironmentOption = "production_environment_option"
    case merchantKeyPresetPicker = "merchant_key_preset_picker"
    case apmPresetPicker = "apm_preset_picker"
    case baseURLPrefixTextField = "base_url_prefix_textfield"
    case localePicker = "locale_picker"
    case paymentSessionLocalePicker = "payment_session_locale_picker"
    case countryPicker = "country_picker"
    case currencyPicker = "currency_picker"
    case customLocale = "custom_locale_option"
    case addressPicker = "address_picker"
    case applePayTypePicker = "applepay_type_picker"
    case applePayButtonStylePicker = "applepay_button_style_picker"
    case applePayButtonTypePicker = "applepay_button_type_picker"
    case displayCardholderNamePicker = "display_cardholder_name_picker"
    case sdkPicker = "sdk_picker"
    case paymentMethodPicker = "payment_method_picker"
    case cardPaymentMethodOption = "card_payment_method_option"
    case applePayPaymentMethodOption = "google_apple_pay_payment_method_option"
    case tabbyPaymentMethodOption = "tabby_payment_method_option"
    case tamaraPaymentMethodOption = "tamara_payment_method_option"
    case idealPaymentMethodOption = "ideal_payment_method_option"
    case knetPaymentMethodOption = "knet_payment_method_option"
    case epsPaymentMethodOption = "eps_payment_method_option"
    case almaPaymentMethodOption = "alma_payment_method_option"
    case benefitPaymentMethodOption = "benefit_payment_method_option"
    case vippsPaymentMethodOption = "vipps_payment_method_option"
    case mobilePayPaymentMethodOption = "mobilepay_payment_method_option"
    case multibancoPaymentMethodOption = "multibanco_payment_method_option"
    case p24PaymentMethodOption = "p24_payment_method_option"
    case qpayPaymentMethodOption = "qpay_payment_method_option"
    case stablecoinPaymentMethodOption = "stablecoin_payment_method_option"
    case twintPaymentMethodOption = "twint_payment_method_option"
    case stcPayPaymentMethodOption = "stc_pay_payment_method_option"
    case klarnaPaymentMethodOption = "klarna_payment_method_option"
    case payButtonPicker = "pay_button_picker"
    case applePayPayButtonPicker = "applepay_pay_button_picker"
    case payment = "payment"
    case tokenize = "tokenize"
    case applePayPayment = "applepay_payment"
    case applePayTokenize = "applepay_tokenize"
    case showPayButtonPicker = "show_pay_button_picker"
    case submitPaymentPicker = "submit_payment_picker"
    case submitPaymentMethodView = "submit_payment_method_view"
    case onAuthorizedRejectToggle = "on_authorized_reject_toggle"
    case onTokenizedRejectToggle = "on_tokenized_reject_toggle"
    case hideSecurityCodeToggle = "hide_security_code_toggle"
    case acceptedCardSchemesPicker = "accepted_card_schemes_picker"
    case acceptedCardTypesPicker = "accepted_card_types_picker"
    case advancedFeaturesExpandable = "advanced_features"
    case cardholderNameMaxLengthInput = "cardholder_name_max_length_input"
    case prefilledCardholderNameInput = "prefilled_cardholder_name_input"

    // Payment Session
    case paymentSessionConfigurationsExpandable = "ps_configurations_button"
    case paymentSessionUsernameTextField = "ps_username_textfield"
    case paymentSessionUserEmailTextField = "ps_user_email_textfield"
    case paymentSessionUserCountryCodeTextField = "ps_user_country_code_textfield"
    case paymentSessionUserPhoneNumberTextField = "ps_user_phone_number_textfield"
    case paymentSessionThreeDSToggle = "ps_three_ds_toggle"

    // RemeberMe
    case rememberMeConfigurationsExpandable = "remember_me_configurations"
    case showRememberMeToggle = "show_remember_me_toggle"
    case showRememberMePayButtonToggle = "show_remember_me_pay_button_toggle"

    // Stored Card
    case storedCardConfigurationsExpandable = "stored_card_configurations"
    case storedCardSourcePicker = "stored_card_source_picker"
    case customerIdTextField = "customer_id_textfield"
    case instrumentIdsTextField = "instrument_ids_textfield"
    case defaultInstrumentIdTextField = "default_instrument_id_textfield"
    case storedCardDisplayModePicker = "stored_card_display_mode_picker"
    case showStoredCardPayButtonToggle = "show_stored_card_pay_button_toggle"
    case storedCardCaptureCVVToggle = "stored_card_capture_cvv_toggle"
    case storedCardAllowRemoveInstrumentToggle = "stored_card_allow_remove_instrument_toggle"
    case storedCardPaymentButtonActionPicker = "stored_card_payment_button_action_picker"
    case storedCardPaymentAction = "stored_card_payment_action"
    case storedCardTokenizeAction = "stored_card_tokenize_action"
    case storePaymentDetailsPicker = "store_payment_details_picker"

    // CVV
    case cvvConfigurationsExpandable = "cvv_configurations"
    case cvvLengthPicker = "cvv_length_picker"

    // SDK RememberMe config
    case rememberMeSDKSetupExpandable = "remember_me_sdk_setup"
    case userEmailTextField = "user_email_text_field"
    case userCountryCodeTextField = "user_country_code_text_field"
    case userPhoneNumberTextField = "user_phone_number_text_field"

    // Klarna
    case klarnaConfigurationsExpandable = "klarna_configurations"
    case klarnaThemePicker = "klarna_theme_picker"
    case klarnaReturnURLTextField = "klarna_return_url_textfield"

    // RememberMe Payment Session / Customer config
    case rememberMePaymentSessionSetupExpandable = "remember_me_payment_session_setup"
    case customerEmailInput = "customer_email_input"
    case customerPhoneCountryCodePicker = "customer_phone_country_code_picker"
    case customerPhoneNumberInput = "customer_phone_number_input"
  }
  
  enum PaymentResultView: String {
    case closeButton = "payment_result_close_button"
    case paymentIDLabel = "payment_id_label"
    case generatedTokenLabel = "generated_token_label"
  }
}
