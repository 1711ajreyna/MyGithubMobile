//
//  GithubUser.swift
//  MyGithubMobile
//
//  Created by Andrew Reyna on 7/15/26.
//

import Foundation

struct GithubUser: Codable{
    
    let login: String
    let avatarUrl: String
    
    let name: String?
    let bio: String?
    let followers: Int
    let following: Int
    let publicRepos: Int
    let location: String?
    
    enum CodingKeys: String, CodingKey {
        case login
        case avatarUrl = "avatar_url"
        
        case name
        case bio
        case followers
        case following
        case publicRepos = "public_repos"
        case location
    }
    
}
