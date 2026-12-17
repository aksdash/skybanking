//
//  AuthenticatedUser.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation

struct AuthenticatedUser: Equatable, Sendable {
    let userID: String
    let displayName: String
}
