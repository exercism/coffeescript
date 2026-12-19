# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/simple-linked-list/canonical-data.json
# File last updated on 2026-12-19T19:05:00+00:00

{ Element, LinkedList } = require './simple-linked-list'

describe "Simple Linked List", ->
  describe 'Element class', ->
    it 'stores the value passed to the constructor', ->
      element = new Element 1
      expect(element.value).toEqual 1

    xit 'has null for next by default', ->
      element = new Element 1
      expect(element.next).toEqual null

  describe 'List class', ->
    xit 'starts empty without constructor arguments', ->
      list = new LinkedList
      expect(list.length()).toEqual 0
      expect(list.head).toEqual null

    xit 'links a new head to the previous head', ->
      list = new LinkedList
      list.add new Element 1
      list.add new Element 3
      expect(list.head.value).toEqual 3
      expect(list.head.next.value).toEqual 1

  describe "count", ->
    xit "Empty list has length of zero", ->
      list = new LinkedList []
      expect(list.length()).toEqual 0

    xit "Singleton list has length of one", ->
      list = new LinkedList [1]
      expect(list.length()).toEqual 1

    xit "Non-empty list has correct length", ->
      list = new LinkedList [1, 2, 3]
      expect(list.length()).toEqual 3

  describe "push", ->
    xit "Can push to an empty list", ->
      list = new LinkedList []
      list.add new Element 1
      expect(list.head.value).toEqual 1

    xit "Can push to a non-empty list", ->
      list = new LinkedList [1, 2]
      list.add new Element 3
      expect(list.head.value).toEqual 3

    xit "Push updates count", ->
      list = new LinkedList [1, 2]
      list.add new Element 3
      expect(list.head.value).toEqual 3
      expect(list.length()).toEqual 3

  describe "peek", ->
    xit "Can peek on singleton list", ->
      list = new LinkedList [1]
      expect(list.head.value).toEqual 1

    xit "Can peek on non-empty list", ->
      list = new LinkedList [1, 2]
      expect(list.head.value).toEqual 2

    xit "Peek does not change the count", ->
      list = new LinkedList [1, 2]
      expect(list.head.value).toEqual 2
      expect(list.length()).toEqual 2

  describe "toArray", ->
    xit "Empty linked list to list is empty", ->
      list = new LinkedList []
      expect(list.toArray()).toEqual []

    xit "To list with multiple values", ->
      list = new LinkedList [1, 2, 3]
      expect(list.toArray()).toEqual [3, 2, 1]

  describe "reverse", ->
    xit "Reversed singleton list is same list", ->
      list = new LinkedList [1]
      list = list.reverse()
      expect(list.toArray()).toEqual [1]

    xit "Reversed non-empty list is reversed", ->
      list = new LinkedList [1, 2, 3]
      list = list.reverse()
      expect(list.length()).toEqual 3
      expect(list.toArray()).toEqual [1, 2, 3]

    xit "Double reverse", ->
      list = new LinkedList [1, 2, 3]
      list = list.reverse()
      list = list.reverse()
      expect(list.toArray()).toEqual [3, 2, 1]
