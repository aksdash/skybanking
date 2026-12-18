//
//  SecurerTokenStoring.swift
//  SkyBanking
//
//  Created by Akash Deep on 17/12/26.
//

import Foundation
protocol SecureTokenStoring{
    func save(_ tokens: TokenSet) async throws

      func load() async throws -> TokenSet?

       func clear() async throws
}
