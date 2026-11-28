//
//  SessionManaging.swift
//  SkyBanking
//
//  Created by Akash Deep on 19/11/26.
//

enum SessionDecision : Equatable{
    case noSession
    case sessionValid
    case requiresBiometric
    case requiresReauthentication
}



protocol SessionManaging{
    func evaluateSession () async throws -> SessionDecision
    func confirmLocalUnlock () async
    func lockSession() async
    func endSession() async
}



protocol IdentityAuthenticating{
    func signIn () async throws
    func refreshSession () async throws
    func logout() async
}

protocol SecureTokenStoring{
    func saveTokens () throws
    func retrivetokens () throws -> AnyObject
}

