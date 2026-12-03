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

enum PaymentMethodType: CaseIterable {
  case card
  case applePay
  case tabby
  case tamara
  case ideal
  case knet
  case eps
  case alma
  case benefit
  case vipps
  case mobilePay
  case multibanco
  case p24
  case qpay
  case stablecoin
  case stcPay
  case klarna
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
  @Published var selectedComponentType: CheckoutComponent = .flow
  @Published var selectedPaymentMethodTypes: Set<PaymentMethodType> = []
  @Published var selectedLocale: LocaleOption = .locale(.en_GB)
  @Published var paymentSessionSelectedLocale: LocaleOption = .locale(.en_GB)
  @Published var selectedCountry: CountryOption = .gb
  @Published var selectedCurrency: CurrencyOption = .gbp
  @Published var amount: Int = 10500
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

  //Saved Card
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
    selectedPaymentMethodTypes = [.card, .applePay, .tabby, .tamara, .ideal, .knet, .eps, .alma, .benefit, .vipps, .mobilePay, .multibanco, .p24, .qpay, .stablecoin]
    merchantKeyPresetsLoading = Task { await loadMerchantKeyPresets() }
  }

  func waitForMerchantKeyPresets() async {
    await merchantKeyPresetsLoading?.value
  }
  #else
  init() {
    selectedPaymentMethodTypes = [.card, .applePay, .tabby, .tamara, .ideal, .knet, .eps, .alma, .benefit, .vipps, .mobilePay, .multibanco, .p24, .qpay, .stablecoin, .stcPay, .klarna]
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
      threeDS: .init(enabled: true, attemptN3D: true),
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
  var isCardSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.card) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.card)
      } else {
        selectedPaymentMethodTypes.remove(.card)
      }
    }
  }
  
  var isApplePaySelected: Bool {
    get { selectedPaymentMethodTypes.contains(.applePay) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.applePay)
      } else {
        selectedPaymentMethodTypes.remove(.applePay)
      }
    }
  }

  var isTabbySelected: Bool {
    get { selectedPaymentMethodTypes.contains(.tabby) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.tabby)
      } else {
        selectedPaymentMethodTypes.remove(.tabby)
      }
    }
  }

  var isTamaraSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.tamara) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.tamara)
      } else {
        selectedPaymentMethodTypes.remove(.tamara)
      }
    }
  }

  var isIdealSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.ideal) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.ideal)
      } else {
        selectedPaymentMethodTypes.remove(.ideal)
      }
    }
  }

  var isKnetSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.knet) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.knet)
      } else {
        selectedPaymentMethodTypes.remove(.knet)
      }
    }
  }

  var isEpsSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.eps) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.eps)
      } else {
        selectedPaymentMethodTypes.remove(.eps)
      }
    }
  }

  var isAlmaSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.alma) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.alma)
      } else {
        selectedPaymentMethodTypes.remove(.alma)
      }
    }
  }

  var isBenefitSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.benefit) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.benefit)
      } else {
        selectedPaymentMethodTypes.remove(.benefit)
      }
    }
  }

  var isVippsSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.vipps) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.vipps)
      } else {
        selectedPaymentMethodTypes.remove(.vipps)
      }
    }
  }

  var isMobilePaySelected: Bool {
    get { selectedPaymentMethodTypes.contains(.mobilePay) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.mobilePay)
      } else {
        selectedPaymentMethodTypes.remove(.mobilePay)
      }
    }
  }

  var isMultibancoSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.multibanco) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.multibanco)
      } else {
        selectedPaymentMethodTypes.remove(.multibanco)
      }
    }
  }

  var isP24Selected: Bool {
    get { selectedPaymentMethodTypes.contains(.p24) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.p24)
      } else {
        selectedPaymentMethodTypes.remove(.p24)
      }
    }
  }

  var isQPaySelected: Bool {
    get { selectedPaymentMethodTypes.contains(.qpay) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.qpay)
      } else {
        selectedPaymentMethodTypes.remove(.qpay)
      }
    }
  }

  var isStablecoinSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.stablecoin) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.stablecoin)
      } else {
        selectedPaymentMethodTypes.remove(.stablecoin)
      }
    }
  }

  var isSTCPaySelected: Bool {
    get { selectedPaymentMethodTypes.contains(.stcPay) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.stcPay)
      } else {
        selectedPaymentMethodTypes.remove(.stcPay)
      }
    }
  }

  var isKlarnaSelected: Bool {
    get { selectedPaymentMethodTypes.contains(.klarna) }
    set {
      if newValue {
        selectedPaymentMethodTypes.insert(.klarna)
      } else {
        selectedPaymentMethodTypes.remove(.klarna)
      }
    }
  }

  var selectedPaymentMethodsTitle: String {
    var selectedMethods: [String] = []

    if isCardSelected {
      selectedMethods.append("Card")
    }

    if isApplePaySelected {
      selectedMethods.append("Apple Pay")
    }

    if isTabbySelected {
      selectedMethods.append("Tabby")
    }

    if isTamaraSelected {
      selectedMethods.append("Tamara")
    }

    if isIdealSelected {
      selectedMethods.append("iDEAL")
    }

    if isKnetSelected {
      selectedMethods.append("KNET")
    }

    if isEpsSelected {
      selectedMethods.append("EPS")
    }

    if isAlmaSelected {
      selectedMethods.append("Alma")
    }

    if isBenefitSelected {
      selectedMethods.append("Benefit")
    }

    if isVippsSelected {
      selectedMethods.append("Vipps")
    }

    if isMobilePaySelected {
      selectedMethods.append("MobilePay")
    }

    if isMultibancoSelected {
      selectedMethods.append("Multibanco")
    }

    if isP24Selected {
      selectedMethods.append("Przelewy24")
    }

    if isQPaySelected {
      selectedMethods.append("QPay")
    }

    if isStablecoinSelected {
      selectedMethods.append("Stablecoin")
    }

    if isSTCPaySelected {
      selectedMethods.append("STC Pay")
    }

    if isKlarnaSelected {
      selectedMethods.append("Klarna")
    }

    if selectedMethods.isEmpty {
      return "Payment Methods"
    } else {
      return selectedMethods.joined(separator: ", ")
    }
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
    guard !userPhoneNumber.isEmpty else { return nil }
    return .init(countryCode: userCountryCode, number: userPhoneNumber)
  }
  
  /// Remember Me configuration shared by the card and standalone stored-card methods, so a
  /// standalone stored card prefills email/phone from the same source as the card component.
  var rememberMeConfiguration: CheckoutComponents.RememberMeConfiguration? {
    guard passRememberMeConfiguration else { return nil }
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
                                           buttonType: applePayButtonType))
  }
  
  func resetToDefaultConfiguration() {
    checkoutComponentsView = nil
    cvvTokenizationResult = nil
    selectedComponentType = .flow
    selectedPaymentMethodTypes = [.card, .applePay, .tabby, .tamara, .ideal, .knet, .eps, .alma, .benefit, .vipps, .mobilePay, .multibanco, .p24, .qpay, .stablecoin, .stcPay, .klarna]
    showCardPayButton = true
    paymentButtonAction = .payment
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
  }
  
  func getLocales() -> [String] {
    CheckoutComponents.Locale.allCases.map(\.rawValue)
  }
  
  func getTranslation() -> [String: [CheckoutComponents.TranslationKey : String]] {
    guard selectedLocale == .customised else { return [:] }
    
    return [selectedLocale.displayName: [
      .card: "😂",
      .cardHolderName: "🤷🏻‍♂️",
      .cardNumber: "🔢",
      .storedCardRemove: "🗑️ Delete card",
      .storedCardRemoveConfirmTitle: "🗑️ Delete card %@?",
      .storedCardRemoveConfirmDescription: "⌨️ Re-enter your card to pay",
      .storedCardRemoveKeep: "✋ Keep card",
      .storedCardRemoveDeleting: "⏳ Deleting…",
      .storedCardRemoveError: "💥 Couldn’t remove this card"
    ]]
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
        
        if case .componentInvalid = failure.errorCode { return }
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
    guard let amount = Int(updatedAmount) else { return }
    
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
