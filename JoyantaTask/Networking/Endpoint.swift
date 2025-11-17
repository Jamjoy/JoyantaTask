//
//  Endpoint.swift
//  JoyantaTask
//
//  Created by Joyanta Mondal on 16/11/25.
//

import Foundation

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}

protocol Endpoint {
    var baseURL: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
}

enum APIEndpoints: Endpoint {
    case landingPage

    var baseURL: String {
        "https://35dee773a9ec441e9f38d5fc249406ce.api.mockbin.io/"
    }

    var path: String {
        switch self {
        case .landingPage:
            return ""
        }
    }

    var method: HTTPMethod {
        switch self {
        case .landingPage:
            return  .get
        }
    }
}
