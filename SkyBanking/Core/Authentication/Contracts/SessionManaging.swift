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



@MainActor
protocol SessionManaging : AnyObject{
    var state : SessionState {get}
    func startSession(for user : AuthenticatedUser)throws
    func lock(reason: LockReason)
    func unlock() throws
    func expire()
    func endSession()
    
}







