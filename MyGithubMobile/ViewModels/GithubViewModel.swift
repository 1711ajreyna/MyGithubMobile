//
//  GithubViewModel.swift
//  MyGithubMobile
//
//  Created by Andrew Reyna on 7/15/26.
//

import Foundation

// This file is in charge of the logic and networking.
class GithubViewModel: ObservableObject {

    @Published var user: GithubUser?
    @Published var username: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    // Calls the GitHub endpoint using the entered username.
    func fetchUser(username: String) {

        // Prevent an empty search.
        guard !username.isEmpty else {
            errorMessage = "Please enter a username"
            return
        }

        isLoading = true
        errorMessage = ""
        user = nil

        // The username makes the endpoint dynamic.
        let urlString = "https://api.github.com/users/\(username)"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        // Call the GitHub API.
        URLSession.shared.dataTask(with: url) { data, response, error in

            // Handle networking errors.
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                    self.user = nil
                }
                return
            }

            // Check the HTTP response status code.
            guard let httpResponse = response as? HTTPURLResponse else {
                DispatchQueue.main.async {
                    self.errorMessage = "Invalid server response"
                    self.isLoading = false
                    self.user = nil
                }
                return
            }

            guard httpResponse.statusCode == 200 else {
                DispatchQueue.main.async {
                    if httpResponse.statusCode == 404 {
                        self.errorMessage = "GitHub user not found"
                    } else {
                        self.errorMessage =
                            "Request failed with status code \(httpResponse.statusCode)"
                    }

                    self.isLoading = false
                    self.user = nil
                }
                return
            }

            // Make sure GitHub returned data.
            guard let data = data else {
                DispatchQueue.main.async {
                    self.errorMessage = "No data returned"
                    self.isLoading = false
                    self.user = nil
                }
                return
            }

            do {
                // Decode the JSON into a GithubUser.
                let decodedUser = try JSONDecoder().decode(
                    GithubUser.self,
                    from: data
                )

                // Update the UI on the main thread.
                DispatchQueue.main.async {
                    self.user = decodedUser
                    self.errorMessage = ""
                }

            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                    self.user = nil
                }
            }

        }.resume()
    }
}
