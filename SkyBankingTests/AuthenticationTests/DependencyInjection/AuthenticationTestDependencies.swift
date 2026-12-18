//
//  AuthenticationTestDependencies.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//

import Foundation

@testable import SkyBanking

@MainActor
struct  AuthenticationTestDependencies {
    let identityProvider : any IdentityAuthenticating
    let tokenStore : any SecureTokenStoring
    let sessionManager : any SessionManaging
    let biometricAuthenticator : any BiometricAuthenticating
    
    static func makeDefault() -> AuthenticationTestDependencies{
        let result = AuthenticationFixtures.authenticationResult
        let tokens = AuthenticationFixtures.tokens
        
        return AuthenticationTestDependencies(identityProvider: MockIdentityProvider(behavior: .success(result), refreshBehavior: .success(tokens)), tokenStore: MockTokenStore(), sessionManager: MockSessionManager(), biometricAuthenticator: MockBiometricAuthenticator())
    }
}
