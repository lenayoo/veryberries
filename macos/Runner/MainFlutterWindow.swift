import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
    contentMinSize = NSSize(width: 320, height: 360)
    if !setFrameUsingName("PlannerWindow"), let available = screen?.visibleFrame {
      setContentSize(NSSize(width: min(1180, available.width * 0.9),
                            height: min(800, available.height * 0.85)))
      center()
    }
    setFrameAutosaveName("PlannerWindow")
  }
}
