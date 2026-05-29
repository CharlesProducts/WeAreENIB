//
//  Main_page.swift
//  WeLoveS4P
//
//  Created by Charles on 07/05/2024.
//

import SwiftUI
import CoreData

struct Main_page: View {
    
    //MARK: Data properties
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: []) private var idScanned: FetchedResults<IdScanned>
    @State private var viewPath = NavigationPath()
    private var peopleListSorted : [[Person]] {
        
        let idScannedList = idScanned.map({$0.id ?? ""})
        
        let personsInIds = People.allPeople.filter { idScannedList.contains($0.id) }
        let personsNotInIds = People.allPeople.filter { !idScannedList.contains($0.id) }
        let personsListSortedById = personsInIds + personsNotInIds
        
        let peopleList = personsListSortedById.sorted(by: {$0.department < $1.department})
        
        var finalList = [[Person]]()
        var temporaryList = [Person]()
        
        for index in peopleList.indices {
            if index > 0 {
                if peopleList[index].department != peopleList[index-1].department {
                    finalList.append(temporaryList)
                    temporaryList = [peopleList[index]]
                } else {
                    temporaryList.append(peopleList[index])
                }
            } else {
                temporaryList.append(peopleList[index])
            }
        }
        
        if temporaryList.count > 0 {
            finalList.append(temporaryList)
        }
        
        return finalList
    }
    
//    let defaultPerson = Person(profilePictureName: "", posterName: "", firstName: "Dupond", name: "Dupont", department: "Service recherche", jobName: "Détectives", location: "ENIB1", seniority: "92", quote: "Parfois présentés comme membres de la Sûreté ou de la police judiciaire, ces deux détectives sont indissociables. Physiquement semblables en tous points, ils partagent également les mêmes traits de caractères mais ne sont a priori pas jumeaux, comme le suggère la différence d'orthographe de leur patronyme. Toujours vêtus d'un costume noir, d'une cravate et d'un chapeau melon de la même couleur, les Dupondt ne se déplacent pas sans leur canne et portent fièrement la moustache, qui est le seul moyen de les distinguer physiquement.")
    
    //MARK: View properties
    @State private var isShowingScanner = false
    private let gridItems : [GridItem] = [
            .init(.flexible(), spacing: 30),
            .init(.flexible(), spacing: 30)
        ]
    
    //MARK: Functions
    private func deleteAllData() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "IdScanned")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try viewContext.execute(deleteRequest)
            try viewContext.save()
        } catch let error as NSError {
            print("Erreur lors de la suppression des données : \(error), \(error.userInfo)")
        }
    }

    var body: some View {
        NavigationStack(path: $viewPath) {
            ScrollView(.vertical) {
                header()
                
                
//                Button(action: {
//                    deleteAllData()
//                }, label: {
//                    RoundedRectangle(cornerRadius: 15.0)
//                        .frame(width: 200, height: 40)
//                        .foregroundStyle(Color.app_black)
//                        .overlay {
//                            Text("Delete data")
//                                .foregroundStyle(Color.white)
//                        }
//                })
                
                
                ForEach(Array(peopleListSorted.enumerated()), id:\.1) { index, personList in
                    
                    var color : Color {
                        
                        let indexCalculate = index % 4
                        
                        switch indexCalculate {
                        case 0:
                            return .app_pink
                        case 1:
                            return .app_red
                        case 2:
                            return .app_orange
                        case 3:
                            return .app_blue
                        default:
                            return .app_black
                        }
                    }
                    
                    VStack {
                        Text(personList.first?.department ?? "")
                            .font(.appFont(size: 20))
                            .foregroundStyle(Color.app_black)
                            .hAlign(.leading)
                        
                        LazyVGrid(columns: gridItems, spacing: 10) {
                            ForEach(personList, id: \.self) { person in
                                showPerson(person: person)
                            }
                        }
                    }
                    .padding()
                    .padding(.horizontal, 5)
                    .background {
                        RoundedRectangle(cornerRadius: 15.0)
                            .foregroundStyle(color)
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                }
            }
            .overlay {
                qrButton()
            }
            .navigationDestination(for: Person.self) { person in
                People_information(person: person)
            }
        }
        
        .sheet(isPresented: $isShowingScanner) {
            Scanner(viewPath: $viewPath)
                .presentationDetents([.fraction(0.6)])
        }
    }
    
    @ViewBuilder
    private func header() -> some View {
        
        VStack {
            VStack(spacing: 10) {
                Text("NOUS SOMMES l'")
                    .font(.appFont(size: 30))
                
                Image(uiImage: UIImage(named: "logo.png")!)
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 40)
            }
            .padding(.vertical)
        }
    }
    
    @ViewBuilder
    private func qrButton() -> some View {
        Button(action: {
            Haptics.shared.notify(.warning)
            isShowingScanner = true
        }, label: {
            Circle()
                .frame(width: 60, height: 60)
                .foregroundStyle(Color.black)
                .overlay {
                    GeometryReader { proxy in
                        let size = proxy.size
                        Image(systemName: "qrcode.viewfinder")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(Color.white)
                            .frame(width: size.width * 0.6)
                            .hAlign(.center)
                            .vAlign(.center)
                    }
                }
        })
        .padding()
        .vAlign(.bottom)
        .hAlign(.trailing)
    }
    
    @ViewBuilder
    private func showPerson(person: Person) -> some View {
        if idScanned.contains(where: {$0.id == person.id}) {
            NavigationLink(value: person) {
                VStack {
                    RoundedRectangle(cornerRadius: 25.0)
                        .frame(height: 135)
                        .overlay {
                            Image(uiImage: UIImage(named: person.profilePictureName) ?? UIImage(named: "ProfilePictureMissing")!)
                                .resizable()
                                .scaledToFill()
                        }
                        .cornerRadius(10.0)
                    
                    Text(person.firstName)
                        .font(.appFont(size: 20))
                        .foregroundStyle(Color.white)
                }
            }
        } else {
            VStack {
                RoundedRectangle(cornerRadius: 25.0)
                    .frame(height: 130)
                    .foregroundStyle(Color.app_black)
                    .overlay {
                        Text("?")
                            .font(.appFont(size: 60))
                            .foregroundStyle(Color.white)
                            .shadow(radius: 10)
                    }
                    .cornerRadius(10.0)
                
                Text("? ? ?")
                    .font(.appFont(size: 20))
                    .foregroundStyle(Color.app_black)
            }
        }
    }
}

#Preview {
    Main_page()
}
