//
//  ContentView.swift
//  Appcircle
//
//  Created by Mustafa on 29.12.2021.
//

import SwiftUI
import FizzBuzzKit

struct FizzBuzzView: View {
    var number: Int
    let fbkit = FizzBuzzKit()
    var body: some View {
        HStack {
            Text("Result: ")
            Text(fbkit.handle(number: number))
                .accessibilityIdentifier("result")
        }
    }
}

/// Values from the build environment (Appcircle environment variable group). xcodebuild exposes
/// environment variables as build settings, so Info.plist's $(APP_ENVIRONMENT), $(API_URL) and $(API_KEY)
/// are filled in at build time; API_URL is picked from Environments.xcconfig by APP_ENVIRONMENT (Dev, Prep, Prod).
/// An unset value expands to "", which falls back to the local default here.
struct AppEnvironment {
    let name: String
    let apiURL: String
    let apiKey: String

    init(info: [String: Any] = Bundle.main.infoDictionary ?? [:]) {
        func value(_ key: String, default fallback: String) -> String {
            let value = info[key] as? String ?? ""
            return value.isEmpty ? fallback : value
        }
        name = value("APP_ENVIRONMENT", default: "Local")
        apiURL = value("API_URL", default: "https://api.appcircle.io")
        apiKey = value("API_KEY", default: "-")
    }

    /// The key is a secret: show only its last 4 characters.
    var maskedAPIKey: String {
        apiKey.count > 4 ? String(repeating: "•", count: apiKey.count - 4) + apiKey.suffix(4) : String(repeating: "•", count: apiKey.count)
    }
}

struct ContentView: View {
    @State var numberString: String = ""
    let environment = AppEnvironment()
    var body: some View {

        Text("Appcircle")
        Image("Logo")
            .resizable()
            .frame(width: 64, height: 64)

        Form {
            TextField(text: $numberString, prompt: Text("Enter a number")) {
                Text("Number")
            }
            FizzBuzzView(number: Int(numberString) ?? 0)

            Section("Environment") {
                LabeledContent("Environment", value: environment.name)
                    .accessibilityIdentifier("env.name")
                LabeledContent("API URL", value: environment.apiURL)
                    .accessibilityIdentifier("env.apiURL")
                LabeledContent("API Key", value: environment.maskedAPIKey)
                    .accessibilityIdentifier("env.apiKey")
            }
        }

    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
