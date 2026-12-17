//
//  AuthenticationResult.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation

struct AuthenticationResult: Sendable {
    let user: AuthenticatedUser
    let tokens: TokenSet
}
