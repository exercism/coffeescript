# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/relative-distance/canonical-data.json
# File last updated on 2026-12-28T16:04:32+00:00

RelativeDistance = require './relative-distance'

describe "Relative Distance", ->
  it "Direct parent-child relation", ->
    familyTree = {
      "Vera": ["Tomoko"]
      "Tomoko": ["Aditi"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Vera", "Tomoko"
    expect(result).toEqual 1

  xit "Sibling relationship", ->
    familyTree = {
      "Dalia": ["Olga", "Yassin"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Olga", "Yassin"
    expect(result).toEqual 1

  xit "Two degrees of separation, grandchild", ->
    familyTree = {
      "Khadija": ["Mateo"]
      "Mateo": ["Rami"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Khadija", "Rami"
    expect(result).toEqual 2

  xit "Unrelated individuals", ->
    familyTree = {
      "Priya": ["Rami"]
      "Kaito": ["Elif"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Priya", "Kaito"
    expect(result).toEqual -1

  xit "Complex graph, cousins", ->
    familyTree = {
      "Aiko": ["Bao", "Carlos"]
      "Bao": ["Dalia", "Elias"]
      "Carlos": ["Fatima", "Gustavo"]
      "Dalia": ["Hassan", "Isla"]
      "Elias": ["Javier"]
      "Fatima": ["Khadija", "Liam"]
      "Gustavo": ["Mina"]
      "Hassan": ["Noah", "Olga"]
      "Isla": ["Pedro"]
      "Javier": ["Quynh", "Ravi"]
      "Khadija": ["Sofia"]
      "Liam": ["Tariq", "Uma"]
      "Mina": ["Viktor", "Wang"]
      "Noah": ["Xiomara"]
      "Olga": ["Yuki"]
      "Pedro": ["Zane", "Aditi"]
      "Quynh": ["Boris"]
      "Ravi": ["Celine"]
      "Sofia": ["Diego", "Elif"]
      "Tariq": ["Farah"]
      "Uma": ["Giorgio"]
      "Viktor": ["Hana", "Ian"]
      "Wang": ["Jing"]
      "Xiomara": ["Kaito"]
      "Yuki": ["Leila"]
      "Zane": ["Mateo"]
      "Aditi": ["Nia"]
      "Boris": ["Oscar"]
      "Celine": ["Priya"]
      "Diego": ["Qi"]
      "Elif": ["Rami"]
      "Farah": ["Sven"]
      "Giorgio": ["Tomoko"]
      "Hana": ["Umar"]
      "Ian": ["Vera"]
      "Jing": ["Wyatt"]
      "Kaito": ["Xia"]
      "Leila": ["Yassin"]
      "Mateo": ["Zara"]
      "Nia": ["Antonio"]
      "Oscar": ["Bianca"]
      "Priya": ["Cai"]
      "Qi": ["Dimitri"]
      "Rami": ["Ewa"]
      "Sven": ["Fabio"]
      "Tomoko": ["Gabriela"]
      "Umar": ["Helena"]
      "Vera": ["Igor"]
      "Wyatt": ["Jun"]
      "Xia": ["Kim"]
      "Yassin": ["Lucia"]
      "Zara": ["Mohammed"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Dimitri", "Fabio"
    expect(result).toEqual 9

  xit "Complex graph, no shortcut, far removed nephew", ->
    familyTree = {
      "Aiko": ["Bao", "Carlos"]
      "Bao": ["Dalia", "Elias"]
      "Carlos": ["Fatima", "Gustavo"]
      "Dalia": ["Hassan", "Isla"]
      "Elias": ["Javier"]
      "Fatima": ["Khadija", "Liam"]
      "Gustavo": ["Mina"]
      "Hassan": ["Noah", "Olga"]
      "Isla": ["Pedro"]
      "Javier": ["Quynh", "Ravi"]
      "Khadija": ["Sofia"]
      "Liam": ["Tariq", "Uma"]
      "Mina": ["Viktor", "Wang"]
      "Noah": ["Xiomara"]
      "Olga": ["Yuki"]
      "Pedro": ["Zane", "Aditi"]
      "Quynh": ["Boris"]
      "Ravi": ["Celine"]
      "Sofia": ["Diego", "Elif"]
      "Tariq": ["Farah"]
      "Uma": ["Giorgio"]
      "Viktor": ["Hana", "Ian"]
      "Wang": ["Jing"]
      "Xiomara": ["Kaito"]
      "Yuki": ["Leila"]
      "Zane": ["Mateo"]
      "Aditi": ["Nia"]
      "Boris": ["Oscar"]
      "Celine": ["Priya"]
      "Diego": ["Qi"]
      "Elif": ["Rami"]
      "Farah": ["Sven"]
      "Giorgio": ["Tomoko"]
      "Hana": ["Umar"]
      "Ian": ["Vera"]
      "Jing": ["Wyatt"]
      "Kaito": ["Xia"]
      "Leila": ["Yassin"]
      "Mateo": ["Zara"]
      "Nia": ["Antonio"]
      "Oscar": ["Bianca"]
      "Priya": ["Cai"]
      "Qi": ["Dimitri"]
      "Rami": ["Ewa"]
      "Sven": ["Fabio"]
      "Tomoko": ["Gabriela"]
      "Umar": ["Helena"]
      "Vera": ["Igor"]
      "Wyatt": ["Jun"]
      "Xia": ["Kim"]
      "Yassin": ["Lucia"]
      "Zara": ["Mohammed"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Lucia", "Jun"
    expect(result).toEqual 14

  xit "Complex graph, some shortcuts, cross-down and cross-up, cousins several times removed, with unrelated family tree", ->
    familyTree = {
      "Aiko": ["Bao", "Carlos"]
      "Bao": ["Dalia"]
      "Carlos": ["Fatima", "Gustavo"]
      "Dalia": ["Hassan", "Isla"]
      "Fatima": ["Khadija", "Liam"]
      "Gustavo": ["Mina"]
      "Hassan": ["Noah", "Olga"]
      "Isla": ["Pedro"]
      "Javier": ["Quynh", "Ravi"]
      "Khadija": ["Sofia"]
      "Liam": ["Tariq", "Uma"]
      "Mina": ["Viktor", "Wang"]
      "Noah": ["Xiomara"]
      "Olga": ["Yuki"]
      "Pedro": ["Zane", "Aditi"]
      "Quynh": ["Boris"]
      "Ravi": ["Celine"]
      "Sofia": ["Diego", "Elif"]
      "Tariq": ["Farah"]
      "Uma": ["Giorgio"]
      "Viktor": ["Hana", "Ian"]
      "Wang": ["Jing"]
      "Xiomara": ["Kaito"]
      "Yuki": ["Leila"]
      "Zane": ["Mateo"]
      "Aditi": ["Nia"]
      "Boris": ["Oscar"]
      "Celine": ["Priya"]
      "Diego": ["Qi"]
      "Elif": ["Rami"]
      "Farah": ["Sven"]
      "Giorgio": ["Tomoko"]
      "Hana": ["Umar"]
      "Ian": ["Vera"]
      "Jing": ["Wyatt"]
      "Kaito": ["Xia"]
      "Leila": ["Yassin"]
      "Mateo": ["Zara"]
      "Nia": ["Antonio"]
      "Oscar": ["Bianca"]
      "Priya": ["Cai"]
      "Qi": ["Dimitri"]
      "Rami": ["Ewa"]
      "Sven": ["Fabio"]
      "Tomoko": ["Gabriela"]
      "Umar": ["Helena"]
      "Vera": ["Igor"]
      "Wyatt": ["Jun"]
      "Xia": ["Kim"]
      "Yassin": ["Lucia"]
      "Zara": ["Mohammed"]
    }
    result = RelativeDistance.degreesOfSeparation familyTree, "Wyatt", "Xia"
    expect(result).toEqual 12
