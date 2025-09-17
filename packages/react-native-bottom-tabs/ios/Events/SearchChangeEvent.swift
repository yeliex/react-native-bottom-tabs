import React

@objcMembers
public class SearchChangeEvent: NSObject, RCTEvent {
  private var text: NSString
  public var viewTag: NSNumber

  public var eventName: String {
    "onSearchChange"
  }

  public init(reactTag: NSNumber, text: NSString) {
    self.viewTag = reactTag
    self.text = text
    super.init()
  }

  public class func moduleDotMethod() -> String {
    "RCTEventEmitter.receiveEvent"
  }

  public func canCoalesce() -> Bool {
      false
  }

  public func arguments() -> [Any] {
    [
      viewTag,
      RCTNormalizeInputEventName(eventName) ?? eventName,
      [
        "text": text
      ]
    ]
  }
}
