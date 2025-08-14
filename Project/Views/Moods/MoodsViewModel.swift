//
//  MoodsViewModel.swift
//  RooMood
//
//  Created by IGOR on 13/08/2025.
//

import SwiftUI
import CoreData

final class MoodsViewModel: ObservableObject {
    
    @AppStorage("TotalDiaries") var TotalDiaries: Int = 0

    @AppStorage("TotalMoods") var TotalMoods: Int = 0

    @AppStorage("totGood") var totGood: Int = 0

    @AppStorage("totOkay") var totOkay: Int = 0

    @AppStorage("totGreat") var totGreat: Int = 0

    @AppStorage("totBad") var totBad: Int = 0

    @AppStorage("totTerrible") var totTerrible: Int = 0

    @Published var picMoods: [String] = ["Good", "Okay", "Bad", "Great", "Terrible"]
    @Published var cur_MoodPic: String = ""

    @Published var isAdd: Bool = false
    @Published var isAddSale: Bool = false
    @Published var isDelete: Bool = false
    
    @Published var isSettings: Bool = false
    @Published var isDetail: Bool = false
    @Published var isBack: Bool = false

    @Published var moPic: String = ""
    @Published var moTx: String = ""
    @Published var moDate: Date = Date()

    @Published var moods: [MoodModel] = []
    @Published var selectedMood: MoodModel?

    func addMood() {

        let context = CoreDataStack.shared.persistentContainer.viewContext
        let loan = NSEntityDescription.insertNewObject(forEntityName: "MoodModel", into: context) as! MoodModel

        loan.moPic = moPic
        loan.moTx = moTx
        loan.moDate = moDate

        CoreDataStack.shared.saveContext()
    }

    func fetchMoods() {

        let context = CoreDataStack.shared.persistentContainer.viewContext
        let fetchRequest = NSFetchRequest<MoodModel>(entityName: "MoodModel")

        do {

            let result = try context.fetch(fetchRequest)

            self.moods = result

        } catch let error as NSError {

            print("catch")

            print("Error fetching persons: \(error), \(error.userInfo)")

            self.moods = []
        }
    }

}
