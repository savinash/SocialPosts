//
//  SplashView.swift
//  SocialPosts
//
//  Created by Vishakha Gaikwad on 01/01/2027.
//

import SwiftUI

struct SplashView: View {
    @State private var animate = false
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "text.bubble.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
            Text("SocialPosts")
                .font(.largeTitle.bold())
            Text("Discover. Read. Connect.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .scaleEffect(animate ? 1.0 : 0.8)
        .opacity(animate ? 1.0 : 0.0)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                animate = true
            }
        }
    }
}

#Preview {
    SplashView()
}
