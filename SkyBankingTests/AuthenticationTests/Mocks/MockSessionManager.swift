//
//  MockSessionManager.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//

import Foundation

@testable import SkyBanking

@MainActor
final class MockSessionManager : SessionManaging{
    var state: SkyBanking.SessionState = .inactive
    
    func startSession(for user: SkyBanking.AuthenticatedUser) throws {
        self.state = .active
    }
    
    func lock(reason: SkyBanking.LockReason) {
        guard state == .active else { return }
        state = .locked(reason)
    }
    
    func unlock() throws {
        guard case .locked = state else {
            throw MockSessionError.invalidTransition
        }

        state = .active
    }
    
    func expire() {
        state = .expired
    }
    
    func endSession() {
        state = .inactive
    }
    
    
}

enum MockSessionError: Error {
    case invalidTransition
}
