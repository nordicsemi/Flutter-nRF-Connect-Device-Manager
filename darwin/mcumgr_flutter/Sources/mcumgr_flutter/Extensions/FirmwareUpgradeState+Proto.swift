//
//  FirmwareUpgradeState+Proto.swift
//  mcumgr_flutter
//
//  Created by Mykola Kibysh on 13/12/2020.
//

import Foundation
import iOSMcuManagerLibrary
#if os(iOS)
import Flutter
import UIKit
#elseif os(macOS)
import FlutterMacOS
import AppKit
#endif

extension FirmwareUpgradeState {
    func toProto() -> ProtoUpdateStateChanges.FirmwareUpgradeState {
        switch self {
        case .confirm: return .confirm
        case .none: return .none
        case .reset: return .reset
        case .success: return .success
        case .test: return .test
        case .upload: return .upload
        case .validate: return .validate
        case .requestMcuMgrParameters: return .requestMcuMgrParameters
        case .eraseAppSettings: return .eraseAppSettings
        case .bootloaderInfo: return .bootloaderInfo
        case .resetIntoFirmwareLoader: return .resetIntoFirmwareLoader
        // No proto counterpart; cancellation is reported via `canceled` in upgradeDidCancel.
        case .cancelled: return .none
        }
    }
}
