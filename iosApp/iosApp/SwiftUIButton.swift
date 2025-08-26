//
//  SwiftUIButton.swift
//  iosApp
//
//  Created by Darren Thiores on 03/03/25.
//  Copyright © 2025 orgName. All rights reserved.
//

import SwiftUI
import ComposeApp

class IOSNativeViewFactory: NativeViewFactory {
    static let shared = IOSNativeViewFactory()
    private init() {  }
    
    func createButtonView(
        label: String,
        onClick: @escaping () -> Void
    ) -> UIViewController {
        let view = SwiftUIButton(
            label: label,
            onClick: onClick
        )
        
        return UIHostingController(rootView: view)
    }
}

struct SwiftUIButton: View {
    let label: String
    let onClick: () -> Void
    
    var body: some View {
        Button(action: onClick) {
            Text(label)
                .font(.headline)
        }
        .controlSize(.regular)
    }
}

#Preview {
    SwiftUIButton(
        label: "Click me",
        onClick: {  }
    )
}
