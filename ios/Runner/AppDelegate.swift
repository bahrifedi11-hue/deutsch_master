import AVFoundation
import AudioToolbox
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let screenGuard = ScreenGuard()
  private let playback = VoicePlayback()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "ScreenGuard") {
      screenGuard.attach(messenger: registrar.messenger())
    }
    // أصوات المكافآت (playSfx في Dart): أصوات النظام القصيرة.
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "RewardSound") {
      FlutterMethodChannel(name: "deutsch_master/sfx", binaryMessenger: registrar.messenger())
        .setMethodCallHandler { call, result in
          guard call.method == "play" else { return result(FlutterMethodNotImplemented) }
          AudioServicesPlaySystemSound(call.arguments as? String == "win" ? 1025 : 1057)
          result(nil)
        }
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "VoicePlayback") {
      playback.attach(messenger: registrar.messenger())
    }
  }
}

/// يسمّع تسجيل الطالب (WAV) من الذاكرة. الجواب يرجع كي يوفى التسجيل.
final class VoicePlayback: NSObject, AVAudioPlayerDelegate {
  private var player: AVAudioPlayer?
  private var pending: FlutterResult?

  func attach(messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "deutsch_master/playback", binaryMessenger: messenger)
      .setMethodCallHandler { [weak self] call, result in
        guard let self else { return }
        switch call.method {
        case "play":
          self.finish(true)
          guard let wav = call.arguments as? FlutterStandardTypedData,
            let player = try? AVAudioPlayer(data: wav.data)
          else { return result(false) }
          self.player = player
          self.pending = result
          player.delegate = self
          if !player.play() { self.finish(false) }
        case "stop":
          self.finish(true)
          result(nil)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
  }

  func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
    finish(flag)
  }

  private func finish(_ ok: Bool) {
    player?.stop()
    player = nil
    pending?(ok)
    pending = nil
  }
}

/// iOS ما يسمحش بمنع لقطة الشاشة، أما نجمو نعرفو كي يتسجّل الشاشة
/// (`isCaptured`) ونغطّيوها، ما دامت شاشة درس ولا امتحان مفتوحة.
final class ScreenGuard {
  private var channel: FlutterMethodChannel?
  private var enabled = false
  private var cover: UIView?

  func attach(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "deutsch_master/screen_guard", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return }
      switch call.method {
      case "enable":
        self.enabled = true
        self.update()
        result(nil)
      case "disable":
        self.enabled = false
        self.update()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    self.channel = channel
    NotificationCenter.default.addObserver(
      forName: UIScreen.capturedDidChangeNotification, object: nil, queue: .main
    ) { [weak self] _ in self?.update() }
  }

  private var window: UIWindow? {
    UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
      .first { $0.isKeyWindow }
  }

  private func update() {
    guard let window else { return }
    let captured = window.windowScene?.screen.isCaptured ?? false
    if enabled && captured {
      if cover == nil {
        let view = UIView(frame: window.bounds)
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.backgroundColor = .black
        let label = UILabel()
        label.text = ScreenRecordingText.current
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
          label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
          label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
          label.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
          label.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -24),
        ])
        window.addSubview(view)
        cover = view
      }
    } else {
      cover?.removeFromSuperview()
      cover = nil
    }
  }
}

/// بلغة الشرح اللي اختارها الطالب (`settings.explanationLanguage` في
/// `ProgressStore`؛ shared_preferences يزيد `flutter.`)، وإلا بالعربية.
private enum ScreenRecordingText {
  static var current: String {
    switch UserDefaults.standard.string(forKey: "flutter.settings.explanationLanguage") {
    case "fr":
      return "L’enregistrement de l’écran n’est pas autorisé pendant les leçons et les examens."
    case "en":
      return "Screen recording is not allowed during lessons and exams."
    default:
      return "تسجيل الشاشة غير مسموح أثناء الدروس والامتحانات."
    }
  }
}
