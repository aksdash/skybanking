//
//  IdentityAuthenticating.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation

protocol IdentityAuthenticating{
    func authenticate() async throws -> AuthenticationResult
    func refresh(using refreshToken: String) async throws -> TokenSet
    func revoke(refreshToken: String) async throws
}
    