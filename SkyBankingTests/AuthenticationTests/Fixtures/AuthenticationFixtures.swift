//
//  AuthenticationFixtures.swift
//  SkyBankingTests
//
//  Created by Akash Deep on 18/12/26.
//

import Foundation

@testable import SkyBanking

enum AuthenticationFixtures{
    static let user = AuthenticatedUser(
           userID: "SKY1001",
           displayName: "Alex Morgan"
    )
    
    static let tokens = TokenSet(
           accessToken: "mock-access-token",
           refreshToken: "mock-refresh-token",
           expiresAt: Date(timeIntervalSince1970: 1_800_000_000),
           tokenType: "Bearer"
    )
    
    static let authenticationResult = AuthenticationResult(
            user: user,
            tokens: tokens
    )

}
