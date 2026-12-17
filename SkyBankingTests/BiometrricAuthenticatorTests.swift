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

    
import XCTest
@testable import SkyBanking

final class MockBiometricAuthenticator: BiometricAuthenticating {

    var shouldSucceed = false

    private(set) var authenticateCallCount = 0

    func authenticate() async throws {

        authenticateCallCount += 1

        guard shouldSucceed else {
            throw BiometricError.cancelled
        }
    }
}

final class MockSessionManager: SessionManaging {

    var decision: SessionDecision

    private(set) var evaluateCallCount = 0
    private(set) var confirmUnlockCallCount = 0
    private(set) var endSessionCallCount = 0

    init(decision: SessionDecision) {
        self.decision = decision
    }

    func evaluateSession() async throws -> SessionDecision {
        evaluateCallCount += 1
        return decision
    }

    func confirmLocalUnlock() async {
        confirmUnlockCallCount += 1
    }

    func lockSession() async {}

    func endSession() async {
        endSessionCallCount += 1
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


@MainActor
final class AuthenticationManagerTests : XCTestCase{
   
    func testExample(){
        let actual = 10
        XCTAssertEqual(actual,10)
    }
    
    func testBiometricAuthenticatedKeepsAfterBiometricSuccess () async{
        /*let session = MockSessionManager(decision: .sessionValid)
        let biometric = MockBiometricAuthenticator()
        let identity = MockIdentityAuthenticator()
        let manager =  AuthenticationManager.init(sessionManager: session, biometricAuthenticator: biometric, identityAuthenticator: identity)
        
        await manager.restoreSession()
        XCTAssertEqual(manager.state, .authenticated)
        XCTAssertEqual(session.evaluateCallCount, 1)
        XCTAssertEqual(biometric.authenticateCallCount, 0)*/
       
        
    }
    
    func testBiometricCancelledKeepsAppsUnlocked() async {
       /* let session = MockSessionManager(decision: .requiresBiometric)
        let biometric = MockBiometricAuthenticator()
        let identity = MockIdentityAuthenticator()
        
        let manager =  AuthenticationManager.init(sessionManager: session, biometricAuthenticator: biometric, identityAuthenticator: identity)
        
        await manager.restoreSession()
        XCTAssertEqual(manager.state, .locked)
        await manager.unlockWithBiometrics()
        XCTAssertEqual(manager.state, .locked)*/
        
    }
    
    func testLogout() async{
        /*let session = MockSessionManager(decision: .requiresBiometric)
        let biometric = MockBiometricAuthenticator()
        let identity = MockIdentityAuthenticator()
        
        let manager =  AuthenticationManager.init(sessionManager: session, biometricAuthenticator: biometric, identityAuthenticator: identity)
        await manager.logout()
        XCTAssertEqual(manager.state, .unauthenticated)*/
        
    }
    
    
    
}

