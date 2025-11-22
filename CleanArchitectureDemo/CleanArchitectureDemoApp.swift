//
//  CleanArchitectureDemoApp.swift
//  CleanArchitectureDemo
//
//  Created by AAIT on 22/11/2025.
//

import SwiftUI

@main
struct CleanArchitectureDemoApp: App {
    var body: some Scene {
        WindowGroup {
            let di = ProductsDIContainer()
            di.makeProductsListView()
            
        }
    }
}
