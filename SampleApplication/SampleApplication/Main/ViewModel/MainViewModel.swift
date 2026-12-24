//  Copyright © 2024 Checkout.com. All rights reserved.

#if canImport(CheckoutComponents)
@_spi(CheckoutInternal) import CheckoutComponents
#elseif canImport(CheckoutComponentsSDK)
import CheckoutComponentsSDK
#endif

import SwiftUI

#if canImport(CheckoutPaymentMethods)
import CheckoutPaymentMethods
#endif

#if canImport(CheckoutKlarnaSDK)
import CheckoutKlarnaSDK
#endif

/// Payment methods the sample app can switch on for Flow, listed in settings-menu order.
/// The raw value is the menu title; `String(describing:)` still gives the case name, which
/// `paymentMethodTypeID(_:)` and the launch config rely on.
enum PaymentMethodType: String, CaseIterable {
  case card = "Card"
  case applePay = "Apple Pay"
  case tabby = "Tabby"
  case tamara = "Tamara"
  case ideal = "iDEAL"
  case knet = "KNET"
  case eps = "EPS"
  case alma = "Alma"
  case benefit = "Benefit"
  case vipps = "Vipps"
  case mobilePay = "MobilePay"
  case multibanco = "Multibanco"
  case p24 = "Przelewy24"
  case qpay = "QPay"
  case stablecoin = "Stablecoin"
  case twint = "TWINT"
  case stcPay = "STC Pay"
  case klarna = "Klarna"

  var accessibilityIdentifier: AccessibilityIdentifier.SettingsView {
    switch self {
    case .card: .cardPaymentMethodOption
    case .applePay: .applePayPaymentMethodOption
    case .tabby: .tabbyPaymentMethodOption
    case .tamara: .tamaraPaymentMethodOption
    case .ideal: .idealPaymentMethodOption
    case .knet: .knetPaymentMethodOption
    case .eps: .epsPaymentMethodOption
    case .alma: .almaPaymentMethodOption
    case .benefit: .benefitPaymentMethodOption
    case .vipps: .vippsPaymentMethodOption
    case .mobilePay: .mobilePayPaymentMethodOption
    case .multibanco: .multibancoPaymentMethodOption
    case .p24: .p24PaymentMethodOption
    case .qpay: .qpayPaymentMethodOption
    case .stablecoin: .stablecoinPaymentMethodOption
    case .twint: .twintPaymentMethodOption
    case .stcPay: .stcPayPaymentMethodOption
    case .klarna: .klarnaPaymentMethodOption
    }
  }
}

enum CustomButtonOperation: String, CaseIterable {
  case tokenization = "Tokenization"
  case submitPayment = "Submit Payment"
}

enum CVVTokenizationResult {
  case token(String)
  case failure(String)
}

@MainActor
final class MainViewModel: ObservableObject {
  @Published var checkoutComponentsView: AnyView?

  @Published var showPaymentResult: Bool = false
  @Published var paymentSucceeded: Bool = true
  let callbackInfoStore = CallbackInfoStore()
  @Published var showCallbackLog: Bool = false
  @Published var paymentResultText: String = ""
  @Published var generatedToken: String = ""
  @Published var errorMessage: String = ""
  @Published var showCardPayButton: Bool = true
  @Published var showAPMPayButton: Bool = true
  @Published var paymentButtonAction: CheckoutComponents.PaymentButtonAction = .payment
  @Published var applePayPaymentButtonAction: CheckoutComponents.PaymentButtonAction = .payment
  @Published var selectedComponentType: CheckoutComponent = .flow
  @Published var selectedPaymentMethodTypes: Set<PaymentMethodType> = []
  @Published var selectedLocale: LocaleOption = .locale(.en_GB)
  @Published var paymentSessionSelectedLocale: LocaleOption = .locale(.en_GB)
  @Published var selectedCountry: CountryOption = .unitedKingdom
  @Published var selectedCurrency: CurrencyOption = .gbp
  @Published var amount: Int = 10500
  /// Sent as the session's `3ds.enabled` and `3ds.attempt_n3d`. Some sandbox merchants (OmanNet, eftpos) need it off.
  @Published var isThreeDSEnabled: Bool = true
  @Published var selectedEnvironment: CheckoutComponents.Environment = .sandbox
  @Published var baseURLPrefix: String = ""
  #if INTERNAL_SAMPLE_APP
  @Published var selectedMerchantKey: MerchantKeyPreset?
  @Published var selectedAPMPreset: APMTestPreset?
  var contactBeforeKlarnaPreset: PaymentSessionContact?
  @Published var isDevFlagsExpanded: Bool = false
  #endif
  @Published var selectedAddressConfiguration: AddressComponentConfiguration = .prefillCustomized
  @Published var selectedApplePayType: ApplePayType = .final
  @Published var displayCardHolderName: CheckoutComponents.DisplayCardHolderName = .top
  @Published var cardAcceptedCardSchemes: Set<CardScheme> = []
  @Published var applePayAcceptedCardSchemes: Set<CardScheme> = []
  @Published var rememberMeAcceptedCardSchemes: Set<CardScheme> = []
  @Published var rememberMeAcceptedCardTypes: Set<CheckoutComponents.CardType> = []
  @Published var cardAcceptedCardTypes: Set<CheckoutComponents.CardType> = []
  @Published var applePayAcceptedCardTypes: Set<CheckoutComponents.CardType> = []
  @Published var handleSubmitManually = false
  @Published var rejectPaymentOnAuthorized = false
  @Published var rejectTokenOnTokenized = false
  @Published var updatedAmount = ""
  @Published var isShowUpdateView = false
  @Published var showApplePayButton: Bool = true
  @Published var applePayButtonStyle: CheckoutComponents.ApplePayButtonStyle = .black
  @Published var applePayButtonType: CheckoutComponents.ApplePayButtonType = .plain
  @Published var isAdvancedFeaturesExpanded: Bool = false
  @Published var customButtonOperation: CustomButtonOperation = .submitPayment
  // Reflects the active payment method's `isPayButtonRequired` from `onChange`.
  // Defaults to `true` to match the SDK default; staged methods like STC Pay
  // report `false` on their first stage so the custom pay button stays hidden.
  @Published var isPayButtonRequired: Bool = true

  @Published var isPaymentSessionConfigurationExpanded: Bool = false
  @Published var paymentSessionUsername: String = "Test"
  @Published var paymentSessionUserEmail: String = "customer+test1@checkout.com"
  @Published var paymentSessionCountryCode: String = "44"
  @Published var paymentSessionPhoneNumber: String = "7700123456"
  
  // CVV
  @Published var isCVVExpanded: Bool = false
  @Published var selectedCVVLengths: Set<CVVLength> = [.three, .four]
  @Published var cvvTokenizationResult: CVVTokenizationResult?

  var cvvLength: [UInt] {
    selectedCVVLengths.map(\.rawValue).sorted()
  }

  // Saved Card
  @Published var isStoredCardExpanded: Bool = false
  @Published var storedCardDisplayMode: CheckoutComponents.StoredCardDisplayMode = .defaultCard
  @Published var showStoredCardPayButton: Bool = true
  @Published var storedCardPaymentButtonAction: CheckoutComponents.PaymentButtonAction = .payment
  @Published var storedCardCaptureCVV: Bool = false
  @Published var storedCardAllowRemoveInstrument: Bool = false
  @Published var storedCardAcceptedCardSchemes: Set<CardScheme> = []
  @Published var storedCardAcceptedCardTypes: Set<CheckoutComponents.CardType> = []
  @Published var storePaymentDetails: StorePaymentDetailsOption = .collectConsent
  @Published var storedCardSource: StoredCardSource = .none
  @Published var customerId: String = ""
  @Published var instrumentIds: String = ""
  @Published var defaultInstrumentId: String = ""

  // RememberMe
  @Published var isRememberMeExpanded: Bool = false
  @Published var isRememberMeSDKSetupExpanded: Bool = true
  @Published var isRememberMePaymentSessionSetupExpanded: Bool = true
  @Published var passRememberMeConfiguration: Bool = true
  @Published var showRememberMePayButton: Bool = true
  // RememberMe SDK
  @Published var userEmail: String = ""
  @Published var userPhoneNumber: String = ""
  @Published var userCountryCode: String = ""
  // RememberMe PaymentSession
  
  @Published var hideSecurityCode: Bool = false
  @Published var includeRiskDataInTokenization = false
  @Published var cardHolderNameMaxLength: UInt = 255
  @Published var prefilledCardholderName: String = ""

  private var cardholderNameToPrefill: String? {
    prefilledCardholderName.isEmpty ? nil : prefilledCardholderName
  }

  @Published var isDefaultAppearance = true {
    didSet {
      NavigationHelper.navigationBarTitleTextColor(isDefaultAppearance ? .black : .white)
    }
  }
  
  var paymentSessionId = ""
  var createdCheckoutComponentsSDK: CheckoutComponents?
  private var component: Any?
  private let networkLayer = NetworkLayer()
  #if INTERNAL_SAMPLE_APP
  var receivedLaunchDeepLink = false
  let merchantKeyPresetProvider: any MerchantKeyPresetProviding
  let devFlagSettings: DevFlagSettings

  @Published var merchantKeysPreset: MerchantKeyPresets = [:]
  #endif

  #if canImport(CheckoutKlarnaSDK)
  // Klarna
  @Published var isKlarnaConfigurationExpanded: Bool = false
  @Published var klarnaTheme: CheckoutKlarna.Theme = .light
  @Published var klarnaReturnURLString: String = MainViewModel.defaultKlarnaReturnURL.absoluteString

  // App-switch return URL the merchant registers; Klarna returns here after any out-of-app step.
  private static let defaultKlarnaReturnURL = URL(string: "cko://return")!

  private var klarnaReturnURL: URL {
    let trimmed = klarnaReturnURLString.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty, let url = URL(string: trimmed), url.scheme != nil else {
      return Self.defaultKlarnaReturnURL
    }
    return url
  }
  #endif

  var apmProviders: [any CheckoutComponents.PaymentMethodProvider] {
    var providers: [any CheckoutComponents.PaymentMethodProvider] = []

    #if canImport(CheckoutPaymentMethods)
    let selectedTypeIDs = Set(selectedPaymentMethodTypes.map { Self.paymentMethodTypeID($0) })
    providers += CheckoutPaymentOptions.Provider.all.filter {
      !selectedTypeIDs.isDisjoint(with: $0.paymentMethodTypeIDs)
    }
    #endif

    // Klarna ships as its own optional package, so its provider is guarded separately.
    #if canImport(CheckoutKlarnaSDK)
    if selectedPaymentMethodTypes.contains(.klarna) {
      providers.append(CheckoutKlarna.Provider.klarna(returnURL: klarnaReturnURL,
                                                      theme: klarnaTheme))
    }
    #endif

    return providers
  }

  #if INTERNAL_SAMPLE_APP
  private(set) var merchantKeyPresetsLoading: Task<Void, Never>?

  init(
    merchantKeyPresetProvider: any MerchantKeyPresetProviding = MerchantKeyPresetProvider(),
    devFlagSettings: DevFlagSettings = DevFlagSettings()
  ) {
    self.merchantKeyPresetProvider = merchantKeyPresetProvider
    self.devFlagSettings = devFlagSettings
    // STC Pay and Klarna start off; their APM presets switch them on.
    selectedPaymentMethodTypes = Set(PaymentMethodType.allCases).subtracting([.stcPay, .klarna])
    merchantKeyPresetsLoading = Task { await loadMerchantKeyPresets() }
  }

  func waitForMerchantKeyPresets() async {
    await merchantKeyPresetsLoading?.value
  }
  #else
  init() {
    selectedPaymentMethodTypes = Set(PaymentMethodType.allCases)
  }
  #endif
}

extension MainViewModel {
  func makeComponent() async throws {
    cvvTokenizationResult = nil
    generatedToken = ""

    do {
      var paymentSession: PaymentSession?
      if !selectedComponentType.isSessionless {
        paymentSession = try await createPaymentSession()
      }
      paymentSessionId = paymentSession?.id ?? ""
      let checkoutComponentsSDK = try await initialiseCheckoutComponentsSDK(with: paymentSession)
      createdCheckoutComponentsSDK = checkoutComponentsSDK
      let component = try createComponent(with: checkoutComponentsSDK)
      self.component = component
      
      let renderedComponent = render(component: component)

      checkoutComponentsView = renderedComponent
    } catch let error as CheckoutComponents.Error {
      errorMessage = error.localizedDescription
      debugPrint(error.localizedDescription)
      
      throw error
    } catch {
      errorMessage = error.localizedDescription
      debugPrint("Network error: \(error.localizedDescription).\nCheck if your keys are correct.")
      throw error
    }
  }
}

extension MainViewModel {
  var storedCardConfiguration: StoredCardConfiguration? {
    switch storedCardSource {
    case .none:
      return nil

    case .instrumentIds:
      let ids = instrumentIds
        .split(separator: ",")
        .map { $0.trimmingCharacters(in: .whitespaces) }
        .filter { !$0.isEmpty }
      guard !ids.isEmpty else {
        return nil
      }

      let defaultId = defaultInstrumentId.trimmingCharacters(in: .whitespaces)
      return StoredCardConfiguration(instrumentIds: ids,
                                     defaultInstrumentId: defaultId.isEmpty ? nil : defaultId)

    case .customerId:
      let id = customerId.trimmingCharacters(in: .whitespaces)
      return id.isEmpty ? nil : StoredCardConfiguration(customerId: id)
    }
  }

  // Step 1: Create Payment Session
  func createPaymentSession() async throws -> PaymentSession {
    let address = Address(
      addressLine1: "11 New Burlington Street",
      addressLine2: "Apt 214",
      city: "London",
      state: "London",
      zip: "W1S 3BE",
      country: selectedCountry.rawValue
    )

    let phone = paymentSessionPhoneModel

    let customer = Customer(
      email: !paymentSessionUserEmail.isEmpty ? paymentSessionUserEmail : nil,
      name: !paymentSessionUsername.isEmpty ? paymentSessionUsername : "",
      phone: phone
    )
    
    let paymentSessionRequest = PaymentSessionRequest(
      amount: amount,
      currency: selectedCurrency.rawValue,
      billing: BillingType(address: address, phone: phone),
      // A fresh reference per session: Benefit declines a reference it has already seen,
      // and drops out of the session when the reference has anything but letters and digits.
      reference: UUID().uuidString.replacingOccurrences(of: "-", with: "").lowercased(),
      description: "Set of 3 masks",
      billingDescriptor: BillingDescriptor(name: "SUPERHEROES.COM",
                                           city: "GOTHAM"),
      shipping: Shipping(address: address, phone: phone),
      metadata: Metadata(couponCode: "NY2018",
                         partnerId: 123989),
      paymentType: nil,
      successURL: Constants.successURL,
      failureURL: Constants.failureURL,
      threeDS: paymentSessionThreeDS,
      processingChannelID: resolvedProcessingChannelID,
      paymentMethodConfiguration: PaymentMethodConfiguration(card: CardConfiguration(storePaymentDetails: storePaymentDetails.requestValue),
                                                             storedCard: storedCardConfiguration,
                                                             applepay: ApplePayConfiguration(totalType: selectedApplePayType.rawValue)),
      locale: paymentSessionSelectedLocale.localeString,
      items: [
        Item(name: "Guitar",
             quantity: 1,
             unitPrice: 3500,
             totalAmount: 3500),
        Item(name: "Amp",
             quantity: 2,
             unitPrice: 3500,
             totalAmount: 7000)
      ],
      customer: customer
    )

    return try await networkLayer.createPaymentSession(request: paymentSessionRequest,
                                                       environment: selectedEnvironment,
                                                       baseURLPrefix: baseURLPrefix,
                                                       secretKey: resolvedSecretKey)
  }

  // Step 2: Initialise an instance of Checkout Components SDK
  // Pass `nil` to configure the SDK for sessionless components.
  func initialiseCheckoutComponentsSDK(with paymentSession: PaymentSession?) async throws (CheckoutComponents.Error) -> CheckoutComponents {
    // The binary SDK (Release-SPM-File) has no dev flag API, so only the source SDK gets dev flags.
    #if INTERNAL_SAMPLE_APP && canImport(CheckoutComponents)
    let configuration = try await CheckoutComponents.Configuration(
      paymentSession: paymentSession,
      publicKey: resolvedPublicKey,
      environment: selectedEnvironment,
      baseURLPrefix: baseURLPrefix,
      appearance: isDefaultAppearance ? .init() : DarkTheme().designToken,
      locale: selectedLocale.localeString,
      translations: getTranslation(),
      callbacks: initialiseCallbacks(),
      devFlagKeys: devFlagSettings.enabledKeys
    )
    #else
    let configuration = try await CheckoutComponents.Configuration(
      paymentSession: paymentSession,
      publicKey: resolvedPublicKey,
      environment: selectedEnvironment,
      baseURLPrefix: baseURLPrefix,
      appearance: isDefaultAppearance ? .init() : DarkTheme().designToken,
      locale: selectedLocale.localeString,
      translations: getTranslation(),
      callbacks: initialiseCallbacks()
    )
    #endif

    return CheckoutComponents(configuration: configuration)
  }

  // Step 3: Create any component available
  func createComponent(with checkoutComponentsSDK: CheckoutComponents) throws (CheckoutComponents.Error) -> Any {
    switch selectedComponentType {
    case .flow:
      return try checkoutComponentsSDK.create(.flow(options: selectedPaymentMethods,
                                                    providers: .init(providers: apmProviders,
                                                                     showPayButton: showAPMPayButton)))
    case .address:
      return try checkoutComponentsSDK.create(.address(configuration: selectedAddressConfiguration.addressConfiguration!))
    case .cvv:
      return try checkoutComponentsSDK.create(.cvv(configuration: CardCVVConfiguration(cvvLength: cvvLength)))
    case .card:
      return try checkoutComponentsSDK.create(getCardPaymentMethod())
    case .storedCard:
      return try checkoutComponentsSDK.create(getStoredCardPaymentMethod())
    case .applePay:
      return try checkoutComponentsSDK.create(getApplePayPaymentMethod())
    #if canImport(CheckoutKlarnaSDK)
    case .klarna:
      return try checkoutComponentsSDK.create(CheckoutKlarna.Provider.klarna(returnURL: klarnaReturnURL,
                                                                             theme: klarnaTheme),
                                              showPayButton: showAPMPayButton)
    #endif
    #if canImport(CheckoutPaymentMethods)
    default:
      return try checkoutComponentsSDK.create(Self.paymentMethodProvider(for: selectedComponentType),
                                              showPayButton: showAPMPayButton)
    #endif
    }
  }

  /// Sample-app case names match the backend payment method type once lowercased
  /// (`mobilePay` -> `mobilepay`, `stcPay` -> `stcpay`).
  private static func paymentMethodTypeID(_ option: some Hashable) -> String {
    String(describing: option).lowercased()
  }

  #if canImport(CheckoutPaymentMethods)
  /// The plugin provider for a standalone APM picked in settings.
  private static func paymentMethodProvider(
    for component: CheckoutComponent
  ) -> any CheckoutComponents.PaymentMethodProvider {
    let typeID = paymentMethodTypeID(component)
    guard let provider = CheckoutPaymentOptions.Provider.all.first(where: { $0.paymentMethodTypeIDs.contains(typeID) }) else {
      preconditionFailure("No CheckoutPaymentOptions.Provider handles \(typeID)")
    }
    return provider
  }
  #endif

  // Step 4: Render the created component to get the view to be shown
  func render(component: Any) -> AnyView? {
    // Check if component is available first

    guard let component = component as? any CheckoutComponents.Renderable else {
      return nil
    }

    if component.isAvailable {
      return component.render()
    } else {
      return nil
    }
  }
}

extension MainViewModel {
  var selectedPaymentMethodsTitle: String {
    let titles = PaymentMethodType.allCases
      .filter(selectedPaymentMethodTypes.contains)
      .map(\.rawValue)
    return titles.isEmpty ? "Payment Methods" : titles.joined(separator: ", ")
  }

  // Computed property to get actual payment methods with current configuration
  var selectedPaymentMethods: Set<CheckoutComponents.PaymentMethod> {
    var methods: Set<CheckoutComponents.PaymentMethod> = []

    if selectedPaymentMethodTypes.contains(.card) {
      methods.insert(getCardPaymentMethod())
    }

    if selectedPaymentMethodTypes.contains(.applePay) {
      methods.insert(getApplePayPaymentMethod())
    }

    methods.insert(getStoredCardPaymentMethod())

    return methods
  }
  
  var phoneModel: CheckoutComponents.Phone? {
    guard !userPhoneNumber.isEmpty else {
      return nil
    }
    return .init(countryCode: userCountryCode, number: userPhoneNumber)
  }
  
  /// Remember Me configuration shared by the card and standalone stored-card methods, so a
  /// standalone stored card prefills email/phone from the same source as the card component.
  var rememberMeConfiguration: CheckoutComponents.RememberMeConfiguration? {
    guard passRememberMeConfiguration else {
      return nil
    }
    let data = CheckoutComponents.RememberMeConfiguration.Data(
      email: userEmail.isEmpty ? nil : userEmail,
      phone: phoneModel
    )
    return .init(data: data,
                 showPayButton: showRememberMePayButton,
                 acceptedCardSchemes: rememberMeAcceptedCardSchemes,
                 acceptedCardTypes: rememberMeAcceptedCardTypes)
  }

  func getCardPaymentMethod() -> CheckoutComponents.PaymentMethod {
    return .card(showPayButton: showCardPayButton,
                 paymentButtonAction: paymentButtonAction,
                 cardConfiguration: .init(displayCardHolderName: displayCardHolderName,
                                          acceptedCardSchemes: cardAcceptedCardSchemes,
                                          acceptedCardTypes: cardAcceptedCardTypes,
                                          hideSecurityCode: hideSecurityCode,
                                          cardholderNameMaxLength: cardHolderNameMaxLength,
                                          cardholderName: cardholderNameToPrefill,
                                          includeRiskDataInTokenization: includeRiskDataInTokenization),
                 addressConfiguration: selectedAddressConfiguration.addressConfiguration,
                 rememberMeConfiguration: rememberMeConfiguration)
  }

  func getStoredCardPaymentMethod() -> CheckoutComponents.PaymentMethod {
    let storedCardConfiguration = CheckoutComponents.StoredCardConfiguration(
      showPayButton: showStoredCardPayButton,
      paymentButtonAction: storedCardPaymentButtonAction,
      captureCVV: storedCardCaptureCVV,
      displayMode: storedCardDisplayMode,
      acceptedCardSchemes: storedCardAcceptedCardSchemes,
      acceptedCardTypes: storedCardAcceptedCardTypes,
      rememberMeConfiguration: rememberMeConfiguration,
      allowRemoveInstrument: storedCardAllowRemoveInstrument
    )

    return .storedCard(storedCardConfiguration: storedCardConfiguration,
                       cardConfiguration: .init(displayCardHolderName: displayCardHolderName,
                                                acceptedCardSchemes: cardAcceptedCardSchemes,
                                                acceptedCardTypes: cardAcceptedCardTypes,
                                                hideSecurityCode: hideSecurityCode,
                                                cardholderNameMaxLength: cardHolderNameMaxLength,
                                                cardholderName: cardholderNameToPrefill,
                                                includeRiskDataInTokenization: includeRiskDataInTokenization))
  }
  
  func getApplePayPaymentMethod() -> CheckoutComponents.PaymentMethod {
    .applePay(merchantIdentifier: "merchant.com.ios.mobile.flow.sandbox",
              showPayButton: showApplePayButton,
              applePayConfiguration: .init(acceptedCardSchemes: applePayAcceptedCardSchemes,
                                           acceptedCardTypes: applePayAcceptedCardTypes,
                                           buttonStyle: applePayButtonStyle,
                                           buttonType: applePayButtonType,
                                           paymentButtonAction: applePayPaymentButtonAction))
  }
  
  func resetToDefaultConfiguration() {
    checkoutComponentsView = nil
    cvvTokenizationResult = nil
    selectedComponentType = .flow
    selectedPaymentMethodTypes = Set(PaymentMethodType.allCases)
    showCardPayButton = true
    paymentButtonAction = .payment
    applePayPaymentButtonAction = .payment
    selectedLocale = .locale(.en_GB)
    selectedEnvironment = .sandbox
    #if INTERNAL_SAMPLE_APP
    selectedMerchantKey = availableMerchantKeys.first
    selectedAPMPreset = nil
    #endif
    selectedAddressConfiguration = .prefillCustomized
    isDefaultAppearance = true
    updatedAmount = ""
    amount = 10500
    isThreeDSEnabled = true
  }

  /// The `3ds` object of the session request, from the 3DS toggle.
  var paymentSessionThreeDS: ThreeDS {
    ThreeDS(enabled: isThreeDSEnabled, attemptN3D: isThreeDSEnabled)
  }
  
  func getLocales() -> [String] {
    CheckoutComponents.Locale.allCases.map(\.rawValue)
  }
  
  func getTranslation() -> [String: [CheckoutComponents.TranslationKey: String]] {
    guard selectedLocale == .customised else {
      return [:]
    }
    
    return [
      selectedLocale.displayName: [
        .card: "😂",
        .cardHolderName: "🤷🏻‍♂️",
        .cardNumber: "🔢",
        .storedCardRemove: "🗑️ Delete card",
        .storedCardRemoveConfirmTitle: "🗑️ Delete card %@?",
        .storedCardRemoveConfirmDescription: "⌨️ Re-enter your card to pay",
        .storedCardRemoveKeep: "✋ Keep card",
        .storedCardRemoveDeleting: "⏳ Deleting…",
        .storedCardRemoveError: "💥 Couldn’t remove this card"
      ]
    ]
  }
}

extension MainViewModel {
  // Tokenization is only operational for the card component to tokenize the card details input by the user
  func merchantTokenizationTapped() {
    guard let component = component as? any CheckoutComponents.Tokenizable else {
      print("Component does not conform to Tokenizable. e.g. It might be an Address Component or alike")
      return
    }
    component.tokenize()
  }
  
  func cvvTokenizationTapped() {
    guard let component = component as? CheckoutComponents.ActionableComponent else {
      print("Component does not conform to Tokenizable. e.g. It might be an Address Component or alike")
      return
    }

    cvvTokenizationResult = nil

    Task {
      let cvvTokenResult = await component.tokenize()

      switch cvvTokenResult {
      case .success(let cvvToken):
        print(cvvToken.token)
        cvvTokenizationResult = .token(cvvToken.token)
      case .failure(let failure):
        print(failure)
        
        if case .componentInvalid = failure.errorCode {
          return
        }
        cvvTokenizationResult = .failure(failure.errorCode.description)
      case .none:
        break
      }
    }
  }
}

extension MainViewModel {
  // `submit()` function is useful for the cases where you want a central control for payment submission, orchestrated by your own payment button
  func submit() {
    guard let component = component as? any CheckoutComponents.Submittable else {
      print("Component does not conform to Submittable. e.g. It might be an Address Component or alike")
      return
    }

    // Check the validity of the component before calling the submit function.
    guard component.isValid else {
      let debugString =
      """
      Component did not pass the validation checks. Input fields might be wrongly filled in.
      If you want to display the validation error texts, call `submit()` function without calling `component.isValid`.
      Components without any input fields are always marked isValid as true.
      """
      print(debugString)
      return
    }

    component.submit()
  }
}

extension MainViewModel {
  // Calling .update(with:) function just updates the UI,
  // for updating the payment session you have to provide handleSubmit callback.
  func updatePaymentAmount() {
    guard let amount = Int(updatedAmount) else {
      return
    }
    
    do {
      let updateDetails = CheckoutComponents.UpdateDetails(amount: amount)
      try createdCheckoutComponentsSDK?.update(with: updateDetails)
    } catch {
      errorMessage = error.localizedDescription
      print("Update amount error: \(error.localizedDescription).\nCheck if your input is correct.")
    }
  }
  
  func submitPaymentSession(with submitData: String) async throws -> CheckoutComponents.PaymentSessionSubmissionResult {
    let submitPaymentRequest = SubmitPaymentSessionRequest(sessionData: submitData,
                                                           amount: 10500,
                                                           threeDS: ThreeDS(enabled: false,
                                                                            attemptN3D: false))
    
    return try await networkLayer.submitPaymentSession(paymentSessionId: paymentSessionId,
                                                       request: submitPaymentRequest,
                                                       environment: selectedEnvironment,
                                                       secretKey: resolvedSecretKey)
  }
}

// MARK: Private

extension MainViewModel {
  
  private var paymentSessionPhoneModel: Phone? {
    let countryCode = paymentSessionCountryCode.isEmpty ? nil : paymentSessionCountryCode
    let number = paymentSessionPhoneNumber.isEmpty ? nil : paymentSessionPhoneNumber

    guard countryCode != nil || number != nil else {
      return nil
    }

    return Phone(countryCode: countryCode, number: number)
  }
}

#if !INTERNAL_SAMPLE_APP
extension MainViewModel {
  var resolvedPublicKey: String {
    selectedEnvironment == .sandbox ? EnvironmentVars.sandboxPublicKey : EnvironmentVars.productionPublicKey
  }

  var resolvedSecretKey: String {
    selectedEnvironment == .sandbox ? EnvironmentVars.sandboxSecretKey : EnvironmentVars.productionSecretKey
  }

  var resolvedProcessingChannelID: String? {
    selectedEnvironment == .sandbox ? EnvironmentVars.sandboxProcessingChannelID : nil
  }
}
#endif
