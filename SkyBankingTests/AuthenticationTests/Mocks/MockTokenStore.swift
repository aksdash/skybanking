//
//  MockTokenStore.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//


import Foundation
@testable import SkyBanking
enum MockTokenStoreError: Error {
    case saveFailed
    case loadFailed
    case clearFailed
}


actor MockTokenStore : SecureTokenStoring{
    
    private var storedTokens : TokenSet?
    private var failure : MockTokenStoreError?
    
    init(storedTokens: TokenSet? = nil, failure: MockTokenStoreError? = nil) {
        self.storedTokens = storedTokens
        self.failure = failure
    }
    
    func save(_ tokens: SkyBanking.TokenSet) async throws {
        if let failure, case .saveFailed = failure {
            throw failure
        }

        storedTokens = tokens
    }
    
    func load() async throws -> SkyBanking.TokenSet? {
        if let failure, case .loadFailed = failure {
            throw failure
        }
        return storedTokens

    }
    
    func clear() async throws {
        if let failure, case .clearFailed = failure {
            throw failure
        }

        storedTokens = nil
    }
    
    
}
