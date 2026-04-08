//
//  ScoreCounterRouter.swift
//  ExoCombine
//
//  Created by Rob on 08/04/2026.
//

import UIKit

final class ScoreCounterRouter {
    
    static func build() -> UIViewController {
        let view = ScoreCounterViewController()
        return UINavigationController(rootViewController: view)
    }
}
