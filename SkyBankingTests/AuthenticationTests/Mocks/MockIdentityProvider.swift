//
//  MockIdentityProvider.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//

import Foundation
@testable import SkyBanking


enum MockIdentityBehavior: Sendable {
    case success(AuthenticationResult)
    case failure(AuthenticationFailure)
}

enum MockRefreshBehaviour : Sendable{
    case success(TokenSet)
    case failure(AuthenticationFailure)
}

actor MockIdentityProvider : IdentityAuthenticating{
    
    private let behavior: MockIdentityBehavior
    private let refreshBehavior: MockRefreshBehaviour
    
    init(behavior: MockIdentityBehavior, refreshBehavior: MockRefreshBehaviour) {
        self.behavior = behavior
        self.refreshBehavior = refreshBehavior
    }
    
    func authenticate() async throws -> SkyBanking.AuthenticationResult {
        switch behavior{
        case .success(let result):
            return result
        case .failure(let error):
            throw error
        }
    }
    
    func refresh(using refreshToken: String) async throws -> TokenSet {
        switch refreshBehavior{
        case .success(let tokens):
            return tokens
        case .failure(let error):
            throw error
        }
    }
    
    func revoke(refreshToken: String) async throws {
        
    }
    
    
    
}



