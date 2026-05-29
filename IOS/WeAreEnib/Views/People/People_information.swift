//
//  People_information.swift
//  WeLoveS4P
//
//  Created by Charles on 14/05/2024.
//

import SwiftUI
import UIKit

struct People_information: View {
    
    //MARK: Data properties
    @AppStorage("userFinished") private var userFinished = false
    @FetchRequest(sortDescriptors: []) private var idScanned: FetchedResults<IdScanned>
    let person : Person
    
    //MARK: View properties
    @Environment(\.dismiss) private var dismissSheet
    @State private var showAlertView = false
    @State private var pseudo: String = ""
    @State private var showPoster : Bool = false
    
    //MARK: Functions
    private func checkIsUserFoundEveryBody() {
        let idScannedList = Set(idScanned.map({$0.id ?? ""}))
        let idPeopleList = Set(People.allPeople.map({$0.id }))
        
        if idPeopleList.allSatisfy({idScannedList.contains($0)}) && !userFinished {
            showAlertView = true
        }
    }

    var body: some View {
        ScrollView(.vertical) {
            VStack {
                posterView()
                    .padding(.top, -250)
                    .overlay {
                        header()
                            .vAlign(.top)
                            .padding(.top, 40)
                    }
                
                VStack(spacing: 20) {
                    Text("\(person.firstName) \(person.name)")
                        .font(.appFont(size: 28))
                        .multilineTextAlignment(.center)
                        .hAlign(.center)
                    
                    if person.jobName != "" {
                        jobInformation()
                    }
                    
                    HStack(spacing: 15) {
                        
                        if person.seniority != "" {
                            seniority()
                        }
                        
                        if person.location != "" {
                            location()
                        }
                    }
                    
                    if person.department != "" {
                        department()
                    }
                        
                    if person.quote != "" {
                        quote()
                    }
                }
                .padding()
                .padding(.bottom, 50)
                
                Spacer()
            }
        }
        .ignoresSafeArea()
        .onAppear {
            Haptics.shared.play(.soft)
            checkIsUserFoundEveryBody()
        }
        .sheet(isPresented: $showPoster) {
            VStack {
                Image(uiImage: UIImage(named: person.posterName) ?? UIImage(named: "PosterMissing")!)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(20)
                    .padding(.horizontal, 5)
                    .padding(.bottom, 10)
            }
            .padding(.top, 30)
            .presentationDetents([.medium, .fraction(0.7)])
        }
        .blur(radius: showAlertView ? 3.0 : 0.0)
        .overlay {
            if showAlertView {
                VStack {
                    inputView()
                }
            }
        }
    }
    
    @ViewBuilder
    private func header() -> some View {
        HStack {
            Button(action: {
                Haptics.shared.play(.soft)
                dismissSheet()
            }, label: {
                Image(systemName: "arrow.backward.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40)
                    .foregroundStyle(Color.white)
                    .hAlign(.leading)
            })
            
            Button(action: {
                Haptics.shared.play(.light)
                showPoster = true
            }, label: {
                Image(systemName: "eye.circle")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundStyle(Color.white)
            })
        }
        .toolbar(.hidden, for: .automatic)
        .padding()
    }
    
    @ViewBuilder
    private func posterView() -> some View {
        Image(uiImage: UIImage(named: person.posterName) ?? UIImage(named: "PosterMissing")!)
            .resizable()
            .scaledToFit()
            .cornerRadius(25.0)
            .blur(radius: 5.0)
            .padding(.bottom, 5)
            .background {
                RoundedRectangle(cornerRadius: 20.0)
                    .foregroundStyle(Color.app_black)
            }
            .overlay {
                VStack {
                    Image(uiImage: UIImage(named: person.profilePictureName) ?? UIImage(named: "ProfilePictureMissing")!)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150, height: 150)
                        .cornerRadius(20)
                        .shadow(radius: 10, y: 8)
                        .vAlign(.bottom)
                        .padding(.bottom, 50)
                }
            }
            
    }
    
    @ViewBuilder
    private func jobInformation() -> some View {
        Text(person.jobName)
            .font(.appFont(size: 18))
            .foregroundStyle(.white)
            .frame(maxWidth: 300)
            .multilineTextAlignment(.center)
            .padding(.vertical, 5)
            .padding(.horizontal, 10)
            .background {
                Image(uiImage: UIImage(named: "bandeau.png")!)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: 300, maxHeight: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 20.0))
            }
    }
    
    @ViewBuilder
    private func seniority() -> some View {
        RoundedRectangle(cornerRadius: 15.0)
            .frame(height: 75)
            .foregroundStyle(Color.app_blue)
            .overlay {
                HStack {
                    
                    Image(systemName: "clock")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 44)
                    
                    if person.location != "" {
                        Text(person.seniority)
                            .font(.appFont(size: person.seniority.count >= 2 ? 35 : 60))
                            .hAlign(.trailing)
                    } else {
                        Text(person.seniority)
                            .font(.appFont(size: person.seniority.count >= 2 ? 35 : 60))
                    }
                    
                    VStack (spacing: -4) {
                        Text("A")
                        Text("N")
                        Text("S")
                    }
                    .font(.appFont(size: 20))
                }
                .padding(.vertical, 5)
                .padding(.horizontal, 15)
                .foregroundStyle(Color.app_black)
            }
        
    }
    
    @ViewBuilder
    private func location() -> some View {
        RoundedRectangle(cornerRadius: 15.0)
            .frame(height: 75)
            .foregroundStyle(Color.app_red)
            .overlay {
                HStack {
                    
                    HStack (spacing: 0) {
                        Text(person.location.dropLast(person.location.count - 1))
                            .font(.appFont(size: 48))
                        
                        Text(person.location.dropFirst(1))
                            .font(.appFont(size: 24))
                            .offset(y: 8)
                    }
                    
                    Image(systemName: "mappin.and.ellipse.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 44)
                }
                .foregroundStyle(Color.app_black)
            }
    }
    
    @ViewBuilder
    private func department() -> some View {
        RoundedRectangle(cornerRadius: 15.0)
            .frame(height: 75)
            .foregroundStyle(Color.app_orange)
            .overlay {
                HStack {
                    Image(systemName: "briefcase")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50)
                    
                    VStack(alignment: .leading) {
                        Text("Service")
                            .font(.appFont(size: 27))
                        
                        Text(person.department)
                            .font(.appFont(size: 16))
                    }
                    .padding(.leading, 5)
                    .hAlign(.leading)
                }
                .padding(.vertical, 5)
                .padding(.horizontal, 15)
                .foregroundStyle(Color.app_black)
            }
    }
    
    @ViewBuilder
    private func quote() -> some View {
        VStack {
            Text("          \(person.quote)     ")
                .font(.appFont(size: 15))
                .lineSpacing(3)
                .foregroundStyle(Color.white)
                .hAlign(.center)
                .padding(5)
                .overlay {
                    ZStack {
                        Image(systemName: "quote.opening")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 33)
                            .foregroundStyle(Color.app_black)
                            .hAlign(.leading)
                            .vAlign(.top)
                        
                        Image(systemName: "quote.closing")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 33)
                            .foregroundStyle(Color.app_black)
                            .hAlign(.trailing)
                            .vAlign(.bottom)
                    }
                }
        }
        .padding(10)
        .background {
            RoundedRectangle(cornerRadius: 15.0)
                .foregroundStyle(Color.app_pink)
        }
    }
    
    @ViewBuilder
    private func inputView() -> some View {
        VStack(spacing: 20) {
            Text("Félicitation")
                .font(.appFont(size: 25))
                .multilineTextAlignment(.center)
            
            Text("Vous avez trouvé toutes les affiches ! ")
                .multilineTextAlignment(.center)
                .font(.headline)
                .fontWeight(.bold)
            
            Divider()
            
            Text("Entrez votre nom et prénom pour tenter de gagner une récompense !!")
                .multilineTextAlignment(.center)
                .font(.headline)
            
            TextField("Nom et Prénom", text: $pseudo)
                .foregroundStyle(Color.app_black)
                .padding(10)
                .background {
                    RoundedRectangle(cornerRadius: 15.0)
                        .foregroundStyle(Color.white)
                }
                .padding(.horizontal)
            
            HStack {
                Button("Valider") {
                    FireDataManager.shared.userAsFoundEverybody(userName: pseudo)
                    UserDefaults.standard.set(true, forKey: "userFinished")
                    withAnimation(.easeInOut) {
                        showAlertView = false
                    }
                }
                .padding(.horizontal)
                .disabled(pseudo == "" ? true : false)
            }
            .font(.title3)
            .fontWeight(.heavy)
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
        .foregroundStyle(Color.white)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 20.0)
                .foregroundStyle(LinearGradient(colors: [.app_red, .app_pink, .app_orange,.app_blue, .app_blue], startPoint: .topLeading, endPoint: .bottomTrailing))
        }
        .padding(.horizontal)
    }
}

#Preview {
//    let person = Person(profilePicture: UIImage(named: "profile.png")!, poster: UIImage(named: "poster.png")!, firstName: "Sébastien", name: "Chambres", department: "Relations Internationales", jobName: "Assistante de direction patrimoine", location: "A104", seniority: "4", quote: "J’aime mon métier car je peut J’aime mon métier car je ")
    
    let person = Person(id: "VeroniqueQ", profilePictureName: "profile.png", posterName: "poster.png.png", firstName: "Véronique", name: "Quintard", department: "Education / Recherche", jobName: "Enseignante/ Chercheuse", location: "ENIB1", seniority: "20", quote: " Véronique Quintard, l'électronicienne éclairée de l'ENIB ! Entre ses cours d'électronique et ses recherches sur la fibre optique, elle jongle comme funambule sur un câble de cuivre. Sans café, elle préfère se revigorer avec une bonne séance de natation. Malgré son emploi du temps chargé, elle trouve toujours le temps d'aider les étudiants à allumer la lampe de la connaissance. Avec Véronique, l'électronique n'est pas qu'une affaire de circuits, c'est aussi une histoire pleine de filaments lumineux et de zéniths technologiques !")
    return People_information(person: person)
}
