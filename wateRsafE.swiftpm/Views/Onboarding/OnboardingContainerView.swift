// OnboardingContainerView.swift
// WaterSafe

import SwiftUI

struct OnboardingContainerView: View {
    @State private var currentPage: Int = 0
    @AppStorage(UserDefaultsKeys.hasCompletedOnboarding)
    private var hasCompletedOnboarding = false
    
    private let totalPages = 4
    
    var body: some View {
        VStack(spacing: 0) {
            // Skip button
            HStack {
                Spacer()
                if currentPage < totalPages - 1 {
                    Button("Skip") {
                        withAnimation {
                            currentPage = totalPages - 1
                        }
                    }
                    .foregroundColor(.secondaryText)
                    .padding(.trailing, 20)
                    .padding(.top, 10)
                    .accessibilityHint("Skip to language selection")
                }
            }
            .frame(height: 44)
            
            // Page content
            TabView(selection: $currentPage) {
                OnboardingPage1View()
                    .tag(0)
                
                OnboardingPage2View()
                    .tag(1)
                
                OnboardingPage3View()
                    .tag(2)
                
                OnboardingPage4View(onComplete: completeOnboarding)
                    .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentPage)
            
            // Page indicator and navigation
            VStack(spacing: 20) {
                // Page dots
                HStack(spacing: 8) {
                    ForEach(0..<totalPages, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.appBlue : Color.appBlue.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .accessibilityHidden(true)
                    }
                }
                .accessibilityElement()
                .accessibilityLabel("Page \(currentPage + 1) of \(totalPages)")
                
                // Navigation buttons
                HStack(spacing: 16) {
                    if currentPage > 0 {
                        Button(action: {
                            withAnimation {
                                currentPage -= 1
                            }
                        }) {
                            HStack {
                                Image(systemName: "chevron.left")
                                Text("Back")
                            }
                            .foregroundColor(.appBlue)
                        }
                        .accessibilityLabel("Go back")
                    }
                    
                    Spacer()
                    
                    if currentPage < totalPages - 1 {
                        Button(action: {
                            withAnimation {
                                currentPage += 1
                            }
                        }) {
                            HStack {
                                Text("Next")
                                Image(systemName: "chevron.right")
                            }
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.appBlue)
                            .cornerRadius(10)
                        }
                        .accessibilityLabel("Continue to next page")
                    }
                }
                .padding(.horizontal, 20)
            }
            .padding(.bottom, 30)
        }
        .background(Color.appBackground)
    }
    
    private func completeOnboarding() {
        hasCompletedOnboarding = true
    }
}

// MARK: - Page 1: Welcome

struct OnboardingPage1View: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "drop.fill")
                .font(.system(size: 80))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.appBlue, .appBlue.opacity(0.6)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .accessibilityHidden(true)
            
            Text("Water safety, in your hands")
                .font(.title.bold())
                .foregroundColor(.primaryText)
                .multilineTextAlignment(.center)
            
            Text("WaterSafe teaches you how to purify water, spot contamination, and prevent disease — even with no internet.")
                .font(.body)
                .foregroundColor(.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            
            Spacer()
            Spacer()
        }
        .padding()
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Welcome. Water safety, in your hands. WaterSafe teaches you how to purify water, spot contamination, and prevent disease, even with no internet.")
    }
}

// MARK: - Page 2: How It Works

struct OnboardingPage2View: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            Text("How It Works")
                .font(.title.bold())
                .foregroundColor(.primaryText)
            
            VStack(spacing: 24) {
                FeatureRow(
                    icon: "drop.fill",
                    text: "Learn to purify water with what you have"
                )
                
                FeatureRow(
                    icon: "eye.fill",
                    text: "Recognize contamination by sight and smell"
                )
                
                FeatureRow(
                    icon: "checkmark.circle.fill",
                    text: "Build daily habits that keep your family safe"
                )
            }
            .padding(.horizontal, 24)
            
            Spacer()
            Spacer()
        }
        .padding()
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.appBlue)
                .frame(width: 40)
                .accessibilityHidden(true)
            
            Text(text)
                .font(.body)
                .foregroundColor(.primaryText)
                .multilineTextAlignment(.leading)
            
            Spacer()
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Page 3: Works Offline

struct OnboardingPage3View: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(Color.riskLow.opacity(0.15))
                    .frame(width: 140, height: 140)
                
                Image(systemName: "wifi.slash")
                    .font(.system(size: 60))
                    .foregroundColor(.riskLow)
            }
            .accessibilityHidden(true)
            
            Text("No internet? No problem.")
                .font(.title.bold())
                .foregroundColor(.primaryText)
                .multilineTextAlignment(.center)
            
            Text("Every guide, step, and tip is stored on your device. WaterSafe works in the field, during disasters, and anywhere with no connection.")
                .font(.body)
                .foregroundColor(.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            
            Spacer()
            Spacer()
        }
        .padding()
        .accessibilityElement(children: .combine)
        .accessibilityLabel("No internet? No problem. Every guide, step, and tip is stored on your device. WaterSafe works in the field, during disasters, and anywhere with no connection.")
    }
}

// MARK: - Page 4: Language Selection

struct OnboardingPage4View: View {
    let onComplete: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Text("Choose your language")
                .font(.title.bold())
                .foregroundColor(.primaryText)
            
            Text("More languages coming soon")
                .font(.subheadline)
                .foregroundColor(.secondaryText)
            
            // Language options
            VStack(spacing: 12) {
                LanguageRow(
                    flag: "🇬🇧",
                    language: "English",
                    isSelected: true
                )
                
                LanguageRow(
                    flag: "🇫🇷",
                    language: "Français",
                    isSelected: false,
                    isDisabled: true
                )
                
                LanguageRow(
                    flag: "🇪🇸",
                    language: "Español",
                    isSelected: false,
                    isDisabled: true
                )
                
                LanguageRow(
                    flag: "🇸🇦",
                    language: "العربية",
                    isSelected: false,
                    isDisabled: true
                )
                
                LanguageRow(
                    flag: "🇹🇿",
                    language: "Kiswahili",
                    isSelected: false,
                    isDisabled: true
                )
            }
            .padding(.horizontal, 24)
            
            Spacer()
            
            Button(action: onComplete) {
                Text("Get Started")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.appBlue)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 24)
            .accessibilityHint("Complete onboarding and enter the app")
            
            Spacer()
        }
        .padding()
    }
}

struct LanguageRow: View {
    let flag: String
    let language: String
    let isSelected: Bool
    var isDisabled: Bool = false
    
    var body: some View {
        HStack {
            Text(flag)
                .font(.title2)
            
            Text(language)
                .font(.body)
                .foregroundColor(isDisabled ? .tertiaryText : .primaryText)
            
            Spacer()
            
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.appBlue)
            } else if isDisabled {
                Text("Coming soon")
                    .font(.caption)
                    .foregroundColor(.tertiaryText)
            } else {
                Image(systemName: "circle")
                    .foregroundColor(.tertiaryText)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(isSelected ? Color.appBlue.opacity(0.1) : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(isSelected ? Color.appBlue : Color.tertiaryText.opacity(0.3), lineWidth: 1)
                )
        )
        .opacity(isDisabled ? 0.6 : 1)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(language)\(isSelected ? ", selected" : "")\(isDisabled ? ", coming soon" : "")")
    }
}

#Preview {
    OnboardingContainerView()
}
