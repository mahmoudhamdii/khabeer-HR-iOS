//
//  Untitled.swift
//  PrimeCareHR
//
//  Created by Mahmoud Hamdi on 11/03/2026.
//

import UIKit

import UIKit

class AppUpdateManager {

    static let shared = AppUpdateManager()

    func checkForUpdate(container: UIViewController) {

        guard let bundleId = Bundle.main.bundleIdentifier else { return }

        let urlString = "https://itunes.apple.com/lookup?bundleId=\(bundleId)"

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in

            guard let data = data else { return }

            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let results = json["results"] as? [[String: Any]],
               let storeVersion = results.first?["version"] as? String,
               let trackUrl = results.first?["trackViewUrl"] as? String {

                let currentVersion =
                Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0"

                let currentBuild =
                Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "0"

                //
                print("Current App Version: \(currentVersion)")
                print("Current App Build: \(currentBuild)")
                print("App Store Version: \(storeVersion)")

                let needUpdate =
                currentVersion.compare(storeVersion, options: .numeric) == .orderedAscending

                print("Need Update: \(needUpdate)")

                if needUpdate {

                    DispatchQueue.main.async {

                        OPEN_HINT_POPUP(
                            container: container,
                            message: "يرجى تحديث التطبيق لمتابعة الاستخدام",
                            dismiss: false
                        ) {

                            let fixedUrl =
                            trackUrl.replacingOccurrences(of: "https://", with: "itms-apps://")

                            if let url = URL(string: fixedUrl) {
                                UIApplication.shared.open(url)
                            }

                        }

                    }
                }
            }

        }.resume()
    }
}
