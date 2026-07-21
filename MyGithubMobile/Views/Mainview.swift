//
//  MainView.swift
//  MyGithubMobile
//
//  Created by Andrew Reyna on 7/15/26.
//

import SwiftUI

@MainActor
struct MainView: View {

    @StateObject private var viewModel = GithubViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                Text("GitHub Profile View")
                    .font(.title)
                    .bold()

                TextField(
                    "Enter GitHub Username",
                    text: $viewModel.username
                )
                .padding()
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                Button {
                    viewModel.fetchUser(
                        username: viewModel.username
                    )
                } label: {
                    Text("Search")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(.green)
                        .cornerRadius(10)
                }

                if viewModel.isLoading {
                    ProgressView()
                }

                if !viewModel.errorMessage.isEmpty {
                    Text("ERROR: \(viewModel.errorMessage)")
                        .foregroundColor(.red)
                }

                if let user = viewModel.user {
                    VStack(spacing: 15) {

                        AsyncImage(
                            url: URL(string: user.avatarUrl)
                        ) { image in
                            image
                                .resizable()
                                .scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())

                        Text(user.name ?? "No name available")
                            .font(.title2)
                            .bold()

                        Text("@\(user.login)")
                            .foregroundColor(.secondary)

                        Text(user.bio ?? "No bio available")
                            .multilineTextAlignment(.center)

                        Text("Followers: \(user.followers)")

                        Text("Following: \(user.following)")

                        Text("Public Repositories: \(user.publicRepos)")

                        Text(
                            "Location: \(user.location ?? "No location available")"
                        )
                    }
                    .padding()
                }
            }
            .padding()
        }
    }
}

#Preview {
    MainView()
}
