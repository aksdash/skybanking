//
//  MockBiometricAuthenticator.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//

import Foundation
@testable import SkyBanking

enum MockBiometricError: Error {
    case unavailable
    case authenticationFailed
    case cancelled
}

@MainActor
final class MockBiometricAuthenticator : BiometricAuthenticating{
    var available = true
    var shouldSucceed = true
    
    func authenticate(reason: String) async throws {
        guard available else {
            throw MockBiometricError.unavailable
        }
        
        guard shouldSucceed else {
            throw MockBiometricError.authenticationFailed
        }

    }
    
    func isAvailable() -> Bool {
        available
    }
}
