import Foundation
import React

@objc(RNFeedbackFormModule)
class RNFeedbackFormModule: RCTEventEmitter {
    
    private var feedbackViewController: UIViewController?
    private var hasListeners = false
    
    override init() {
        super.init()
    }
    
    override static func requiresMainQueueSetup() -> Bool {
        return true
    }
    
    override func supportedEvents() -> [String]! {
        return ["onFeedbackSubmitted", "onFeedbackDismissed"]
    }
    
    override func startObserving() {
        hasListeners = true
    }
    
    override func stopObserving() {
        hasListeners = false
    }
    
    @objc func showFeedbackForm(_ config: NSDictionary,
                                resolver resolve: @escaping RCTPromiseResolveBlock,
                                rejecter reject: @escaping RCTPromiseRejectBlock) {
        DispatchQueue.main.async {
            guard let rootViewController = self.getRootViewController() else {
                reject("ERROR", "Unable to find root view controller", nil)
                return
            }
            
            // Create React Native view
            guard let bridge = self.bridge else {
                reject("ERROR", "React Native bridge not available", nil)
                return
            }
            
            let feedbackVC = RNFeedbackViewController(bridge: bridge, config: config)
            feedbackVC.modalPresentationStyle = .formSheet
            
            feedbackVC.onDismiss = { [weak self] in
                self?.sendEvent(withName: "onFeedbackDismissed", body: [:])
            }
            
            feedbackVC.onSubmit = { [weak self] feedbackData in
                self?.sendEvent(withName: "onFeedbackSubmitted", body: feedbackData)
            }
            
            self.feedbackViewController = feedbackVC
            rootViewController.present(feedbackVC, animated: true) {
                resolve(nil)
            }
        }
    }
    
    @objc func dismissFeedbackForm(_ resolve: @escaping RCTPromiseResolveBlock,
                                   rejecter reject: @escaping RCTPromiseRejectBlock) {
        DispatchQueue.main.async {
            if let feedbackVC = self.feedbackViewController {
                feedbackVC.dismiss(animated: true) {
                    self.feedbackViewController = nil
                    resolve(nil)
                }
            } else {
                resolve(nil)
            }
        }
    }
    
    private func getRootViewController() -> UIViewController? {
        var rootViewController: UIViewController?
        
        if #available(iOS 13.0, *) {
            let scenes = UIApplication.shared.connectedScenes
            let windowScene = scenes.first as? UIWindowScene
            rootViewController = windowScene?.windows.first?.rootViewController
        } else {
            rootViewController = UIApplication.shared.keyWindow?.rootViewController
        }
        
        // Get the top-most presented view controller
        while let presented = rootViewController?.presentedViewController {
            rootViewController = presented
        }
        
        return rootViewController
    }
}

// View Controller to host the React Native feedback form
class RNFeedbackViewController: UIViewController {
    
    private var reactView: RCTRootView?
    private let bridge: RCTBridge
    private let config: NSDictionary
    
    var onDismiss: (() -> Void)?
    var onSubmit: (([String: Any]) -> Void)?
    
    init(bridge: RCTBridge, config: NSDictionary) {
        self.bridge = bridge
        self.config = config
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        
        // Prepare initial props
        var initialProps: [String: Any] = [:]
        
        if let primaryColor = config["primaryColor"] as? String {
            initialProps["primaryColor"] = primaryColor
        }
        
        // Add callbacks
        initialProps["onSubmit"] = RCTResponseSenderBlock { [weak self] args in
            if let feedbackData = args.first as? [String: Any] {
                self?.onSubmit?(feedbackData)
            }
        }
        
        initialProps["onCancel"] = RCTResponseSenderBlock { [weak self] _ in
            self?.dismissForm()
        }
        
        // Create React Native view
        reactView = RCTRootView(
            bridge: bridge,
            moduleName: "FeedbackForm",
            initialProperties: initialProps
        )
        
        if let reactView = reactView {
            reactView.frame = view.bounds
            reactView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            view.addSubview(reactView)
        }
        
        // Add close button
        setupCloseButton()
    }
    
    private func setupCloseButton() {
        let closeButton = UIButton(type: .system)
        closeButton.setTitle("✕", for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 24)
        closeButton.addTarget(self, action: #selector(dismissForm), for: .touchUpInside)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(closeButton)
        
        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            closeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            closeButton.widthAnchor.constraint(equalToConstant: 44),
            closeButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    @objc private func dismissForm() {
        dismiss(animated: true) { [weak self] in
            self?.onDismiss?()
        }
    }
}
