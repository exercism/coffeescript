EliudsEggs = require './eliuds-eggs'

describe "Eliud's Eggs", ->
  it "0 eggs", ->
    expect(EliudsEggs.eggCount 0).toEqual 0

  xit "1 egg", ->
    expect(EliudsEggs.eggCount 16).toEqual 1

  xit "4 eggs", ->
    expect(EliudsEggs.eggCount 89).toEqual 4

  xit "13 eggs", ->
    expect(EliudsEggs.eggCount 2000000000).toEqual 13
