//
//  TokenSet.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation
struct TokenSet: Sendable {
    let accessToken: String
    let refreshToken: String?
    let expiresAt: Date
    let tokenType: String
}
