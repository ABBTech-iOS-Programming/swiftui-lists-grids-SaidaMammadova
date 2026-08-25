//
//  Author.swift
//  BooksApp
//
//  Created by Saida Mammadova on 13.08.26.
//


import Foundation

struct Author: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let imageName: String
    let category: String
}

extension Author {
    static let samples: [Author] = [
    Author(name: "John Freeman", description: "American writer and literary critic who served as the editor of Granta magazine. He is the founder of the literary annual Freeman's and has published several collections exploring language, poetry, and inequality.", imageName: "freeman", category: "Poets"),
    Author(name: "Adam Dalva", description: "He is the senior fiction editor of Guernica magazine and a graduate of the NYU MFA program. His essays and criticism appear in The New Yorker and The Paris Review, and he teaches creative writing at Rutgers University.", imageName: "dalva", category: "Novelists"),
    Author(name: "Abraham Verghese", description: "He is a professor and the Linda R. Meier and Joan F. Lane Provostial Professor at Stanford University. A physician and bestselling author, his novels blend medicine and storytelling to explore compassion and human connection.", imageName: "verghese", category: "Novelists"),
    Author(name: "Tess Gunty", description: "Gunty was born and raised in South Bend, Indiana, and studied at the University of Notre Dame and NYU. Her debut novel, The Rabbit Hutch, won the National Book Award for Fiction and was praised for its inventive prose.", imageName: "gunty", category: "Playwrights"),
    Author(name: "Ann Napolitano", description: "She is the author of the novels A Good Hard Look, Within Arm's Reach, and the bestseller Dear Edward. Her fiction focuses on family, grief, and resilience, and she has taught writing at Brooklyn College for many years.", imageName: "napolitano", category: "Novelists"),
    Author(name: "Hernan Diaz", description: "Argentine-American writer and translator whose work examines power, wealth, and myth-making in America. His novel Trust won the Pulitzer Prize for Fiction, and his writing has been translated into dozens of languages.", imageName: "diaz", category: "Journalists"),
    Author(name: "Richard Powers", description: "American novelist and author of twelve novels exploring science, technology, and the natural world. His novel The Overstory won the Pulitzer Prize, weaving together the lives of characters bound to trees and forests.", imageName: "powers", category: "Poets"),
    Author(name: "Zadie Smith", description: "English novelist, essayist, and short story writer known for her sharp wit and keen social observation. Her debut, White Teeth, became an instant classic, and she is now a professor of creative writing at NYU.", imageName: "smith", category: "Novelists"),
    Author(name: "Colson Whitehead", description: "American novelist and two-time Pulitzer Prize winner for The Underground Railroad and The Nickel Boys. His work spans genres, from historical fiction to horror, and often confronts race and history in America.", imageName: "whitehead", category: "Novelists"),
    Author(name: "Ocean Vuong", description: "Vietnamese-American poet and novelist celebrated for his lyrical, deeply personal writing. His novel On Earth We're Briefly Gorgeous was a bestseller, and his poetry collection Night Sky with Exit Wounds won wide acclaim.", imageName: "vuong", category: "Poets"),
    Author(name: "Ta-Nehisi Coates", description: "American author and journalist known for his essays on culture, politics, and race. His memoir Between the World and Me won the National Book Award, and he has written acclaimed comics and fiction alike.", imageName: "coates", category: "Journalists"),
    Author(name: "Lin-Manuel Miranda", description: "American playwright, composer, and actor best known for creating the musicals Hamilton and In the Heights. His work fuses hip-hop with musical theater and has earned him Pulitzer, Tony, and Grammy awards.", imageName: "miranda", category: "Playwrights"),
    Author(name: "Louise Glück", description: "American poet and Nobel Prize in Literature laureate whose spare, unflinching verse explores loss, nature, and myth. She served as U.S. Poet Laureate and won the Pulitzer Prize for her collection The Wild Iris.", imageName: "gluck", category: "Poets"),
    Author(name: "Jesmyn Ward", description: "American novelist and two-time National Book Award winner for Salvage the Bones and Sing, Unburied, Sing. Her writing draws on life in the rural South, exploring family, poverty, and endurance with poetic force.", imageName: "ward", category: "Novelists")
    ]
}
