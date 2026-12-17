//
//  AuthenticationManager.swift
//  SkyBanking
//
//  Created by Akash Deep on 19/11/26.
//

import Observation
@Observable
@MainActor

final class AuthenticationManager{
    private(set) var state : AuthenticationState = .unauthenticated
    private let sessionManager: any  SessionManaging
    private let biometricAuthenticator: any BiometricAuthenticating
    private let identityAuthenticator: any IdentityAuthenticating
    
    init(sessionManager: any SessionManaging, biometricAuthenticator: any BiometricAuthenticating, identityAuthenticator: any IdentityAuthenticating) {
        self.sessionManager = sessionManager
        self.biometricAuthenticator = biometricAuthenticator
        self.identityAuthenticator = identityAuthenticator
    }
    
}

extension AuthenticationManager{
   /* func restoreSession() async {
        do {
            let decision = try await sessionManager.evaluateSession()
            switch decision {

                case .noSession:
                    state = .unauthenticated

                case .sessionValid:
                    state = .authenticated

                case .requiresBiometric:
                    state = .locked

                case .requiresReauthentication:
                    state = .unauthenticated
                }

        }catch{
            state = .locked
        }
    }*/
}

extension AuthenticationManager {

    /*func unlockWithBiometrics() async {

        guard state == .locked else { return }

        do {
            try await biometricAuthenticator.authenticate()

            await sessionManager.confirmLocalUnlock()

            state = .authenticated

        } catch {
            // Cancellation or failure does not destroy
            // an otherwise valid server session.
            state = .locked
        }
    }*/
}

extension AuthenticationManager {

    func signInAnotherWay() async {

       /* guard state == .locked ||
              state == .unauthenticated else { return }

        state = .reauthenticating

        do {
            try await identityAuthenticator.signIn()

            state = .authenticated

        } catch {
            state = .locked
        }*/
    }
        
}

extension AuthenticationManager {

   /* func logout() async {

        state = .loggingOut

        // Clear local application access immediately.
        await sessionManager.endSession()

        // Remote sign-out/revocation is handled by the
        // identity integration, with offline failure handling.
        await identityAuthenticator.logout()

        state = .unauthenticated
    }*/
}
