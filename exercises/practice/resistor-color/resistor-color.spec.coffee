ResistorColor = require './resistor-color'

describe "Resistor Color", ->
  it "Black", ->
    expect(ResistorColor.colorCode "black").toEqual 0

  xit "White", ->
    expect(ResistorColor.colorCode "white").toEqual 9

  xit "Orange", ->
    expect(ResistorColor.colorCode "orange").toEqual 3

  xit "Colors", ->
    expect(ResistorColor.colors()).toEqual [
      "black"
      "brown"
      "red"
      "orange"
      "yellow"
      "green"
      "blue"
      "violet"
      "grey"
      "white"
    ]
