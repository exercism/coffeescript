# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/palindrome-products/canonical-data.json
# File last updated on 2026-12-30T02:22:48+00:00

PalindromeProducts = require './palindrome-products'

describe "Palindrome Products", ->
  it "find the smallest palindrome from single digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 9
    result = palindromes.smallest()
    expect(result.value).toEqual 1
    expect(result.factors).toEqual [[1, 1]]

  xit "find the largest palindrome from single digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 9
    result = palindromes.largest()
    expect(result.value).toEqual 9
    sorted = result.factors.slice().sort()
    expect(sorted).toEqual [[1, 9], [3, 3]]

  xit "find the smallest palindrome from double digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 99, minFactor: 10
    result = palindromes.smallest()
    expect(result.value).toEqual 121
    expect(result.factors).toEqual [[11, 11]]

  xit "find the largest palindrome from double digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 99, minFactor: 10
    result = palindromes.largest()
    expect(result.value).toEqual 9009
    expect(result.factors).toEqual [[91, 99]]

  xit "find the smallest palindrome from triple digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 999, minFactor: 100
    result = palindromes.smallest()
    expect(result.value).toEqual 10201
    expect(result.factors).toEqual [[101, 101]]

  xit "find the largest palindrome from triple digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 999, minFactor: 100
    result = palindromes.largest()
    expect(result.value).toEqual 906609
    expect(result.factors).toEqual [[913, 993]]

  xit "find the smallest palindrome from four digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 9999, minFactor: 1000
    result = palindromes.smallest()
    expect(result.value).toEqual 1002001
    expect(result.factors).toEqual [[1001, 1001]]

  xit "find the largest palindrome from four digit factors", ->
    palindromes = new PalindromeProducts maxFactor: 9999, minFactor: 1000
    result = palindromes.largest()
    expect(result.value).toEqual 99000099
    expect(result.factors).toEqual [[9901, 9999]]

  xit "empty result for smallest if no palindrome in the range", ->
    palindromes = new PalindromeProducts maxFactor: 1003, minFactor: 1002
    result = palindromes.smallest()
    expect(result.value).toEqual null
    expect(result.factors).toEqual []

  xit "empty result for largest if no palindrome in the range", ->
    palindromes = new PalindromeProducts maxFactor: 15, minFactor: 15
    result = palindromes.largest()
    expect(result.value).toEqual null
    expect(result.factors).toEqual []

  xit "error result for smallest if min is more than max", ->
    palindromes = new PalindromeProducts maxFactor: 1, minFactor: 10000
    expect ->
      palindromes.smallest()
    .toThrow "min must be <= max"

  xit "error result for largest if min is more than max", ->
    palindromes = new PalindromeProducts maxFactor: 1, minFactor: 2
    expect ->
      palindromes.largest()
    .toThrow "min must be <= max"

  xit "smallest product does not use the smallest factor", ->
    palindromes = new PalindromeProducts maxFactor: 4000, minFactor: 3215
    result = palindromes.smallest()
    expect(result.value).toEqual 10988901
    expect(result.factors).toEqual [[3297, 3333]]
