//
//  DiaryViewModel.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI
import CoreData

final class DiaryViewModel: ObservableObject {
    
    @AppStorage("TotalDiaries") var TotalDiaries: Int = 0
    
    @Published var picMoods: [String] = ["Good", "Okay", "Bad", "Great", "Terrible"]
    @Published var cur_MoodPic: String = ""

    @Published var isAdd: Bool = false
    @Published var isAddSale: Bool = false
    @Published var isDelete: Bool = false
    
    @Published var isSettings: Bool = false
    @Published var isDetail: Bool = false
    @Published var isBack: Bool = false

    @Published var diName: String = ""
    @Published var diEntry: String = ""
    @Published var diDate: Date = Date()

    @Published var diaries: [DiaryModel] = []
    @Published var selectedDiary: DiaryModel?

    func addDiary() {

        let context = CoreDataStack.shared.persistentContainer.viewContext
        let loan = NSEntityDescription.insertNewObject(forEntityName: "DiaryModel", into: context) as! DiaryModel

        loan.diName = diName
        loan.diEntry = diEntry
        loan.diDate = diDate

        CoreDataStack.shared.saveContext()
    }

    func fetchDiaries() {

        let context = CoreDataStack.shared.persistentContainer.viewContext
        let fetchRequest = NSFetchRequest<DiaryModel>(entityName: "DiaryModel")

        do {

            let result = try context.fetch(fetchRequest)

            self.diaries = result

        } catch let error as NSError {

            print("catch")

            print("Error fetching persons: \(error), \(error.userInfo)")

            self.diaries = []
        }
    }

}
