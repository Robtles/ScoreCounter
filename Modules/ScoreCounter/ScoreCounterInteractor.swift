//
//  ScoreCounterInteractor.swift
//  ExoCombine
//
//  Created by Rob on 08/04/2026.
//

import Foundation

protocol ScoreCounterInteractor: AnyObject {
    var state: ScoreCounter.State { get }
    
    func start()
    func increment()
    func reset()
}

final class ScoreCounterInteractorImpl {}
