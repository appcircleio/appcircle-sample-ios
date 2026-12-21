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

/// Values set in Config.xcconfig (or by Appcircle's environment.sh) and exposed through Info.plist.
struct AppEnvironment {
    let name: String
    let apiURL: String
    let apiKey: String

    init(info: [String: Any] = Bundle.main.infoDictionary ?? [:]) {
        name = info["APP_ENVIRONMENT"] as? String ?? "-"
        apiURL = info["API_URL"] as? String ?? "-"
        apiKey = info["API_KEY"] as? String ?? "-"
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
