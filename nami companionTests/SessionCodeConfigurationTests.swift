// Copyright (c) nami.ai

import XCTest
@testable import nami_companion

/// Verifies the topology switches used to configure a demo session before activation.
final class SessionCodeConfigurationTests: XCTestCase {
    /// The demo starts with zone support enabled, matching the SDK's compatible default.
    func testInitialConfigurationSupportsZones() -> Void {
        let state = SessionCodeViewModel.State()

        XCTAssertTrue(state.topologyZonesSupported)
        XCTAssertTrue(state.sdkConfig.topologyZonesSupported)
        XCTAssertFalse(state.sdkConfig.topologyRoomsSupported)
    }

    /// The initialized SDK preserves all independent topology switch combinations.
    func testTopologySwitchesConfigureSDKIndependently() -> Void {
        for zonesSupported in [true, false] {
            for roomsSupported in [true, false] {
                var state = SessionCodeViewModel.State()
                state.topologyZonesSupported = zonesSupported
                state.topologyRoomsSupported = roomsSupported
                let config = state.sdkConfig

                XCTAssertEqual(config.topologyZonesSupported, zonesSupported)
                XCTAssertEqual(config.topologyRoomsSupported, roomsSupported)
            }
        }
    }

    /// Turning zones off leaves the room switch enabled and unchanged.
    func testDisablingZonesPreservesRooms() -> Void {
        var state = SessionCodeViewModel.State()
        state.topologyRoomsSupported = true
        state.topologyZonesSupported = false
        XCTAssertTrue(state.topologyRoomsSupported)

        state.topologyRoomsSupported = false
        XCTAssertFalse(state.topologyRoomsSupported)
    }

    /// Changing either switch does not alter the other topology choice.
    func testTopologySwitchesDoNotAlterEachOther() -> Void {
        for roomsSupported in [false, true] {
            var state = SessionCodeViewModel.State()
            state.topologyRoomsSupported = roomsSupported
            state.topologyZonesSupported.toggle()
            XCTAssertEqual(state.topologyRoomsSupported, roomsSupported)
        }
    }
}
