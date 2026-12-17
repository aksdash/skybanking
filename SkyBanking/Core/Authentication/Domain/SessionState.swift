//
//  SessionState.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation

enum SessionState: Equatable {
    case inactive
    case active
    case locked(LockReason)
    case expired
}

enum LockReason: Equatable, Sendable {
    case inactivity
    case backgroundTimeout
    case userRequested
}

