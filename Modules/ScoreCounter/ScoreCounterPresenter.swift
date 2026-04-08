//
//  ScoreCounterPresenter.swift
//  ExoCombine
//
//  Created by Rob on 08/04/2026.
//

import Foundation

protocol ScoreCounterPresenter: AnyObject {
    func viewDidLoad()
    func didTapIncrement()
    func didTapReset()
}

final class ScoreCounterPresenterImpl {
    
    weak var view: ScoreCounterView?
    let interactor: ScoreCounterInteractor
    
    init(view: ScoreCounterView, interactor: ScoreCounterInteractor) {
        self.view = view
        self.interactor = interactor
    }
}
