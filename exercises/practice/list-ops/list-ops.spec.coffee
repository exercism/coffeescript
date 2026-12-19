# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/list-ops/canonical-data.json
# File last updated on 2026-12-19T19:26:18+00:00

ListOps = require './list-ops'

describe "List Ops", ->
  it "append -> empty lists", ->
    result = ListOps.append [], []
    expect(result).toEqual []

  xit "append -> list to empty list", ->
    result = ListOps.append [], [1, 2, 3, 4]
    expect(result).toEqual [1, 2, 3, 4]

  xit "append -> empty list to list", ->
    result = ListOps.append [1, 2, 3, 4], []
    expect(result).toEqual [1, 2, 3, 4]

  xit "append -> non-empty lists", ->
    result = ListOps.append [1, 2], [2, 3, 4, 5]
    expect(result).toEqual [1, 2, 2, 3, 4, 5]

  xit "concat -> empty list", ->
    result = ListOps.concat []
    expect(result).toEqual []

  xit "concat -> list of lists", ->
    result = ListOps.concat [[1, 2], [3], [], [4, 5, 6]]
    expect(result).toEqual [1, 2, 3, 4, 5, 6]

  xit "concat -> list of nested lists", ->
    result = ListOps.concat [[[1], [2]], [[3]], [[]], [[4, 5, 6]]]
    expect(result).toEqual [[1], [2], [3], [], [4, 5, 6]]

  xit "filter -> empty list", ->
    fn = (x) -> x % 2 == 1
    result = ListOps.filter [], fn
    expect(result).toEqual []

  xit "filter -> non-empty list", ->
    fn = (x) -> x % 2 == 1
    result = ListOps.filter [1, 2, 3, 5], fn
    expect(result).toEqual [1, 3, 5]

  xit "length -> empty list", ->
    result = ListOps.mylength []
    expect(result).toEqual 0

  xit "length -> non-empty list", ->
    result = ListOps.mylength [1, 2, 3, 4]
    expect(result).toEqual 4

  xit "map -> empty list", ->
    fn = (x) -> x + 1
    result = ListOps.map [], fn
    expect(result).toEqual []

  xit "map -> non-empty list", ->
    fn = (x) -> x + 1
    result = ListOps.map [1, 3, 5, 7], fn
    expect(result).toEqual [2, 4, 6, 8]

  xit "foldl -> empty list", ->
    fn = (acc, el) -> el * acc
    result = ListOps.foldl [], fn, 2
    expect(result).toEqual 2

  xit "foldl -> direction independent function applied to non-empty list", ->
    fn = (acc, el) -> el + acc
    result = ListOps.foldl [1, 2, 3, 4], fn, 5
    expect(result).toEqual 15

  xit "foldl -> direction dependent function applied to non-empty list", ->
    fn = (acc, el) -> el / acc
    result = ListOps.foldl [1, 2, 3, 4], fn, 24
    expect(result).toEqual 64

  xit "foldr -> empty list", ->
    fn = (acc, el) -> el * acc
    result = ListOps.foldr [], fn, 2
    expect(result).toEqual 2

  xit "foldr -> direction independent function applied to non-empty list", ->
    fn = (acc, el) -> el + acc
    result = ListOps.foldr [1, 2, 3, 4], fn, 5
    expect(result).toEqual 15

  xit "foldr -> direction dependent function applied to non-empty list", ->
    fn = (acc, el) -> el / acc
    result = ListOps.foldr [1, 2, 3, 4], fn, 24
    expect(result).toEqual 9

  xit "reverse -> empty list", ->
    result = ListOps.reverse []
    expect(result).toEqual []

  xit "reverse -> non-empty even-length list", ->
    result = ListOps.reverse [1, 3, 5, 7]
    expect(result).toEqual [7, 5, 3, 1]

  xit "reverse -> non-empty odd-length list", ->
    result = ListOps.reverse [1, 3, 5, 7, 9, 11, 13]
    expect(result).toEqual [13, 11, 9, 7, 5, 3, 1]

  xit "reverse -> list of lists is not flattened", ->
    result = ListOps.reverse [[1, 2], [3], [], [4, 5, 6]]
    expect(result).toEqual [[4, 5, 6], [], [3], [1, 2]]
