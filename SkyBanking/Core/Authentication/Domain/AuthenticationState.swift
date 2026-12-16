//
//  AuthenticationState.swift
//  SkyBanking
//
//  Created by Akash Deep on 19/11/26.
//

enum AuthenticationState: Equatable{
    case unauthenticated
    case authenticating
    case authenticated
    case locked
    case reauthenticating
    case loggingOut
    
}
