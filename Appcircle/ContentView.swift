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

/// Build-time environment values, exposed through Info.plist. See Environments.xcconfig for where they come from.
struct AppEnvironment {
    static let keys = ["APP_ENVIRONMENT", "API_URL", "WEB_URL", "API_KEY", "APP_LOG_LEVEL", "REQUEST_TIMEOUT", "ANALYTICS_ENABLED"]

    var info: [String: Any] = Bundle.main.infoDictionary ?? [:]

    /// The value to show on screen: "-" when unset, and only the last 4 characters of the API key.
    func displayValue(for key: String) -> String {
        guard let value = info[key] as? String, !value.isEmpty else { return "-" }
        guard key == "API_KEY" else { return value }
        let visible = value.count > 4 ? 4 : 0
        return String(repeating: "•", count: value.count - visible) + value.suffix(visible)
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
                ForEach(AppEnvironment.keys, id: \.self) { key in
                    LabeledContent(key, value: environment.displayValue(for: key))
                        .accessibilityIdentifier("env.\(key)")
                }
            }
        }

    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
