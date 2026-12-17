//
//  BiometrricAuthenticatorTests.swift
//  SkyBanking
//
//  Created by Akash Deep on 20/11/26.
//

//
//  BiometricAuthenticatorTest.swift
//  SkyBanking
//
//  Created by Akash Deep on 20/11/26.
//

@testable import SkyBanking

struct MockBiometricAuthenticator : BiometricAuthenticating{
    var shouldSucced = false
    func authenticate() async throws {
        
    }
}

struct  MockIdentityAuthenticator : IdentityAuthenticating{
    func signIn() async throws {
        
    }
    
    func refreshSession() async throws {
        
    }
    
    func logout() async {
        
    }
    
    
}


