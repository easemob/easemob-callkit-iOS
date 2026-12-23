import XCTest
@testable import EaseCallUIKit

final class CallMediaOptionsTests: XCTestCase {
    func testSingleAudioUsesOnlyMicrophoneAndRemoteAudio() {
        XCTAssertFalse(CallType.singleAudio.usesVideo)
        let options = CallKitManager.channelMediaOptions(for: .singleAudio)
        XCTAssertTrue(options.publishMicrophoneTrack)
        XCTAssertTrue(options.autoSubscribeAudio)
        XCTAssertFalse(options.publishCameraTrack)
        XCTAssertFalse(options.autoSubscribeVideo)
    }

    func testVideoAndGroupCallsKeepVideoEnabled() {
        for type in [CallType.singleVideo, .groupCall] {
            XCTAssertTrue(type.usesVideo)
            let options = CallKitManager.channelMediaOptions(for: type)
            XCTAssertTrue(options.publishCameraTrack)
            XCTAssertTrue(options.autoSubscribeVideo)
            XCTAssertTrue(options.publishMicrophoneTrack)
            XCTAssertTrue(options.autoSubscribeAudio)
        }
    }
}
