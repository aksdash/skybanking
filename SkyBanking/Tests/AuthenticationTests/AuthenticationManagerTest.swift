//
//  AuthenticationManagerTest.swift
//  SkyBanking
//
//  Created by Akash Deep on 20/11/26.
//

struct MockSessionAuthenenticator : SessionManaging{
    var decision : SessionDecision

    func confirmLocalUnlock() async {
    }
    
    func lockSession() {
        
    }
    
    func endSession() async {
        
    }
    
    func evaluateSession() async throws -> SessionDecision {
        decision
    }
}


