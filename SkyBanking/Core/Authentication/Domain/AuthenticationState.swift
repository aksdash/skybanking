//
//  AuthenticationState.swift
//  SkyBanking
//
//  Created by Akash Deep on 19/11/26.
//

enum AuthenticationState: Equatable{
    case initialising
    case unauthenticated
    case authenticating
    case authenticated(AuthenticatedUser)
    case failed(AuthenticationFailure)
    
    
}


enum AuthenticationFailure: Error, Equatable, Sendable {
    case invalidCredentials
    case accountLocked
    case networkUnavailable
    case serviceUnavailable
    case cancelled
    case unexpected
}


