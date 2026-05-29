//
//  People.swift
//  WeLoveS4P
//
//  Created by Charles on 14/05/2024.
//

import SwiftUI

struct People {
    static var allPeople : [Person] =
    [
        Person(id: "HarryP1", profilePictureName: "HarryP1.png", posterName: "HarryP1_p.png", firstName: "Harry ", name: "POTTER", department: "Magie Appliquée", jobName: "Professeur de Défense", location: "ENIB3", seniority: "7", quote: "Ancien élève de Poudlard, Harry Potter a rejoint l'ENIB pour enseigner la résolution de problèmes complexes. Son approche : foncer tête baissée et trouver une solution en chemin. On l'entend souvent dire : \"Ce n'est pas la baguette qui fait l'ingénieur, c'est l'intention.\""),

        Person(id: "HermioneG1", profilePictureName: "HermioneG1.png", posterName: "HermioneG1_p.png", firstName: "Hermione ", name: "GRANGER", department: "Recherche & Innovation", jobName: "Chercheuse principale", location: "Lab2", seniority: "4", quote: "Première de sa promotion à Poudlard, Hermione Granger est aujourd'hui l'une des chercheuses les plus brillantes de l'ENIB. Elle a lu tous les livres de la bibliothèque... deux fois. Son mantra : \"Rien ne vaut une bonne préparation.\""),

        Person(id: "LukeS1", profilePictureName: "LukeS1.png", posterName: "LukeS1_p.png", firstName: "Luke ", name: "SKYWALKER", department: "Électronique", jobName: "Ingénieur systèmes embarqués", location: "ENIB2", seniority: "3", quote: "Formé par les meilleurs maîtres de la galaxie, Luke Skywalker apporte une vision unique à l'ENIB. Spécialiste des systèmes temps réel, il répète souvent : \"La force, c'est ce qui lie tout système ensemble.\""),

        Person(id: "LeiaO1", profilePictureName: "LeiaO1.png", posterName: "LeiaO1_p.png", firstName: "Leia ", name: "ORGANA", department: "Relations Internationales", jobName: "Directrice des partenariats", location: "ENIB1", seniority: "9", quote: "Diplomate de talent et leader naturelle, Leia Organa dirige les relations internationales de l'ENIB avec brio. Elle a noué des partenariats avec des universités de 12 pays. Sa devise : \"L'espoir est une arme aussi puissante que n'importe quelle technologie.\""),

        Person(id: "TonyS1", profilePictureName: "TonyS1.png", posterName: "TonyS1_p.png", firstName: "Tony ", name: "STARK", department: "Mécatronique", jobName: "Chef de laboratoire", location: "Lab1", seniority: "11", quote: "Génie et ancien PDG de Stark Industries, Tony Stark dirige le laboratoire de mécatronique de l'ENIB. Il a déjà construit trois robots et un exosquelette lors de son premier semestre. Il aime dire : \"Je suis Iron Man... et maintenant ingénieur pédagogue.\""),

        Person(id: "BruceW1", profilePictureName: "BruceW1.png", posterName: "BruceW1_p.png", firstName: "Bruce ", name: "WAYNE", department: "Administration", jobName: "Responsable financier", location: "ENIB1", seniority: "6", quote: "Philanthrope et homme d'affaires aguerri, Bruce Wayne gère les finances de l'ENIB avec une rigueur toute particulière. Il arrive souvent épuisé le matin mais ne donne jamais d'explications. Son credo : \"Ce n'est pas ce que nous sommes qui nous définit, c'est ce que nous faisons.\""),

        Person(id: "SherlockH1", profilePictureName: "SherlockH1.png", posterName: "SherlockH1_p.png", firstName: "Sherlock ", name: "HOLMES", department: "Informatique", jobName: "Expert en analyse de données", location: "Lab3", seniority: "8", quote: "Détective de génie reconverti en data scientist, Sherlock Holmes a rejoint l'ENIB après avoir résolu les problèmes algorithmiques les plus complexes d'Europe. Il peut lire votre code source et savoir si vous avez dormi trois heures. Il dit souvent : \"Élémentaire, mon cher étudiant.\""),

        Person(id: "JamesB1", profilePictureName: "JamesB1.png", posterName: "JamesB1_p.png", firstName: "James ", name: "BOND", department: "Sécurité informatique", jobName: "Expert en cybersécurité", location: "ENIB2", seniority: "5", quote: "Agent secret de son état, James Bond s'est reconverti dans la cybersécurité après une mission à Brest. Il enseigne l'éthique du hacking et les protocoles de sécurité réseau. Il se présente toujours de la même façon : \"Bond. James Bond.\""),

        Person(id: "IndianaJ1", profilePictureName: "IndianaJ1.png", posterName: "IndianaJ1_p.png", firstName: "Indiana ", name: "JONES", department: "Sciences Humaines", jobName: "Professeur d'histoire des sciences", location: "ENIB3", seniority: "14", quote: "Archéologue de renommée mondiale et professeur charismatique, Indiana Jones enseigne l'histoire des grandes découvertes scientifiques à l'ENIB. Son bureau est un véritable musée. Il répète à ses étudiants : \"Ça appartient à un musée... comme votre créativité.\""),

        Person(id: "GandalfG1", profilePictureName: "GandalfG1.png", posterName: "GandalfG1_p.png", firstName: "Gandalf ", name: "LE GRIS", department: "Direction", jobName: "Conseiller stratégique", location: "ENIB1", seniority: "23", quote: "Sage parmi les sages, Gandalf le Gris conseille la direction de l'ENIB depuis plus de deux décennies. Sa vision à long terme guide les grandes décisions de l'école. Il aime rappeler aux étudiants : \"Un sage n'est jamais en retard, il arrive précisément quand il le décide.\""),

        Person(id: "ElizabethB1", profilePictureName: "ElizabethB1.png", posterName: "ElizabethB1_p.png", firstName: "Elizabeth ", name: "BENNET", department: "Langues & Communication", jobName: "Professeure d'anglais", location: "ENIB2", seniority: "2", quote: "Esprit vif et indépendant, Elizabeth Bennet enseigne l'anglais technique à l'ENIB avec une énergie communicative. Elle est connue pour ses cours dynamiques et ses anecdotes littéraires inattendues. Son adage favori : \"Il est de vanité de vouloir maîtriser une langue sans en comprendre la culture.\""),

        Person(id: "KatnissE1", profilePictureName: "KatnissE1.png", posterName: "KatnissE1_p.png", firstName: "Katniss ", name: "EVERDEEN", department: "Physique", jobName: "Maître de conférences", location: "Lab2", seniority: "3", quote: "Ancienne championne et symbole de résistance, Katniss Everdeen enseigne la physique expérimentale à l'ENIB. Ses cours de mécanique des fluides sont réputés pour leurs expériences spectaculaires. Elle dit à ses étudiants : \"Les meilleures solutions naissent sous pression.\""),

        Person(id: "FrodoB1", profilePictureName: "FrodoB1.png", posterName: "FrodoB1_p.png", firstName: "Frodo ", name: "BAGGINS", department: "Bibliothèque", jobName: "Bibliothécaire en chef", location: "ENIB3", seniority: "6", quote: "Petit de taille mais grand de cœur, Frodo Baggins gère la bibliothèque de l'ENIB avec passion. Il connaît chaque livre par son titre, son auteur et son étagère. Il murmure parfois : \"Même les petits peuvent changer le cours des grandes choses.\""),

        Person(id: "PeterP1", profilePictureName: "PeterP1.png", posterName: "PeterP1_p.png", firstName: "Peter ", name: "PARKER", department: "Mécatronique", jobName: "Doctorant en robotique", location: "Lab1", seniority: "1", quote: "Étudiant en thèse le jour et mystérieusement absent la nuit, Peter Parker est le doctorant le plus énigmatique de l'ENIB. Ses travaux sur les matériaux bio-inspirés font sensation. Son directeur de thèse dit de lui : \"Un génie, si seulement il était plus ponctuel.\""),

        Person(id: "DaenerysT1", profilePictureName: "DaenerysT1.png", posterName: "DaenerysT1_p.png", firstName: "Daenerys ", name: "TARGARYEN", department: "Vie étudiante", jobName: "Présidente du bureau des étudiants", location: "ENIB1", seniority: "2", quote: "Leader charismatique et visionnaire, Daenerys Targaryen préside le bureau des étudiants de l'ENIB avec une ambition hors du commun. Elle a réformé l'intégralité des clubs en un semestre. On la surnomme affectueusement \"la Mère des projets\"."),

        Person(id: "JonS1", profilePictureName: "JonS1.png", posterName: "JonS1_p.png", firstName: "Jon ", name: "SNOW", department: "Génie Civil", jobName: "Chef de projet travaux", location: "ENIB2", seniority: "4", quote: "Homme de terrain et de devoir, Jon Snow supervise tous les travaux du campus de l'ENIB. Il est connu pour son sérieux et sa loyauté indéfectible envers ses équipes. Ses collègues disent souvent qu'il \"ne sait rien\"... mais ses résultats prouvent le contraire."),

        Person(id: "MulanF1", profilePictureName: "MulanF1.png", posterName: "MulanF1_p.png", firstName: "Mulan ", name: "FA", department: "Sports & Vie étudiante", jobName: "Responsable des activités sportives", location: "ENIB3", seniority: "3", quote: "Courageuse et déterminée, Mulan Fa anime les activités sportives de l'ENIB avec une énergie débordante. Elle a mis en place un programme d'arts martiaux très populaire sur le campus. Elle répète à ses étudiants : \"La valeur d'une personne ne se mesure pas à son apparence, mais à ses actes.\""),

        Person(id: "AragornE1", profilePictureName: "AragornE1.png", posterName: "AragornE1_p.png", firstName: "Aragorn ", name: "ELFSTONE", department: "Gestion du campus", jobName: "Directeur des infrastructures", location: "ENIB1", seniority: "15", quote: "Héritier d'une longue lignée de bâtisseurs, Aragorn gère les infrastructures de l'ENIB avec maîtrise et sérénité. Aucune panne ne lui résiste, aucun chantier ne l'effraie. Il dit sobrement : \"Ce n'est pas le titre qui fait le chef, c'est la responsabilité assumée.\""),

        Person(id: "AlbusD1", profilePictureName: "AlbusD1.png", posterName: "AlbusD1_p.png", firstName: "Albus ", name: "DUMBLEDORE", department: "Direction", jobName: "Doyen honoraire", location: "ENIB1", seniority: "42", quote: "Doyen honoraire et figure tutélaire de l'ENIB, Albus Dumbledore veille sur l'institution depuis des décennies. Sa sagesse inspire des générations d'ingénieurs. Il rappelle à chaque rentrée : \"Le bonheur peut être trouvé même dans les moments les plus sombres, si l'on pense à allumer la lumière.\""),

        Person(id: "MerlinA1", profilePictureName: "MerlinA1.png", posterName: "MerlinA1_p.png", firstName: "Merlin ", name: "AMBROSIUS", department: "Informatique", jobName: "Professeur émérite d'algorithmique", location: "Lab3", seniority: "30", quote: "Légende vivante de l'informatique théorique, Merlin enseigne l'algorithmique à l'ENIB depuis si longtemps que personne ne se souvient vraiment quand il a commencé. Ses étudiants jurent qu'il prédit les bugs avant même que le code soit écrit. Sa réponse habituelle : \"Ce n'est pas de la magie, c'est de la logique... ou les deux.\""),
    ]
}

struct Person : Identifiable, Hashable {
    
    var id = UUID().uuidString
    
    let profilePictureName : String
    let posterName : String
    
    let firstName : String
    let name : String
    
    let department : String
    let jobName : String
    let location : String
    let seniority : String
    
    let quote : String
}
