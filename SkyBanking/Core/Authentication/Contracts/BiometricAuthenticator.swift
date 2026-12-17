//
//  BiometricAuthenticator.swift
//  SkyBanking
//
//  Created by Akash Deep on 20/11/26.
//

enum BiometricError: Error {
    case cancelled
    case unavailable
    case lockedOut
}

protocol BiometricAuthenticating{
    func authenticate (reason : String) async throws
    func isAvailable() -> Bool
}



