//
//  QuizViewModel.swift
//  ManenoUI_Example
//
//  Created by Evgeniya on 18.02.2022.
//  Copyright © 2022 CocoaPods. All rights reserved.
//

import UIKit
import ManenoUI


//don't cop BaseVM - needs only for easier moving to main project
internal class BaseVM {
    var headerFont: UIFont {
        return ManenoTextStyle.heading1.font
    }

    var headerColor: UIColor {
        return UIColor.v2_manenoBlueDark
    }
    
    var onShowErrorMessage: ((_ title: String?, _ body: String) -> Void)?
    var onShowHud: (() -> Void)?
    var onDismissHud: (() -> Void)?
    var onDismissKeyboard: (() -> Void)?
}

class QuizViewModel: BaseVM {
    //move to Model
    private let items  = ["Amy", "Amy", "Amy", "Amy", "Amy", "Amy", "Amy"]
    private var selected = [Int]()
    private let indexesOfCorrectAnswer = [4]//change number of correct answers for multiselection
    let questionText = "What was the name of the main character?"
    var descriptionText: String {
        if indexesOfCorrectAnswer.count <= 1 {
            return "Select one option."
        } else {
            return "Select multiply options."
        }
    }
    
    private(set) var currentStep = 1
    let maxNumberOfSteps = 5
    let duration: CGFloat = 30.0

    override var headerFont: UIFont {
        return ManenoTextStyle.heading3.font
    }
    
    override var headerColor: UIColor {
        return UIColor.v2_manenoTextPrimary
    }
    
    var isContinueEnabled: Bool {
        return selected.count > 0
    }
    
    var progressBarPrefix: String {
        return "Question"
    }
    
    var timerPrefix: String {
        return "Time"
    }
    
    var headerText: String {
        return "".localized
    }
    
    var continueButtonText: String {
        return "Select an answer".localized
    }

    var continueButtonConfig: BaseShapeButtonConfiguration {
        return .v2_default
    }
    

//    func update(_ model: ReadingPlanDetails?) {
//        guard let model = model else { return }
//        readingModel.plan = model.plan
//    }
//
//    func updatePlan(by rawValue: Int) {
//        if let newPlan = ReadingPlanDetails.Plan(rawValue: rawValue) {
//            readingModel.plan = newPlan
//        }
//    }
    
    func onNext() {
        selected.removeAll()
        if currentStep <= maxNumberOfSteps {
            currentStep += 1
        } else {
            ManenoLog("Quiz finished")
        }
    }
    
    func numberOfItems() -> Int {
        return items.count
    }
    
    func didSelect(at index: Int) {
        if indexesOfCorrectAnswer.count <= 1 {
            selected.removeAll()
            selected.append(index)
        } else {
            if selected.contains(index) {
               if let indexOfIndex = selected.firstIndex(of: index) {
                   selected.remove(at: indexOfIndex)
               }
           } else {
               selected.append(index)
           }
        }
    }
    
    func isSelected(at index: Int) -> Bool {
        return selected.contains(index)
    }
    
    func title(for index: Int) -> String {
        return items[index]
    }
}

