# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/largest-series-product/canonical-data.json
# File last updated on 2026-12-30T02:22:48+00:00

LargestSeriesProduct = require './largest-series-product'

describe "Largest Series Product", ->
  it "finds the largest product if span equals length", ->
    result = LargestSeriesProduct.largestProduct "29", 2
    expect(result).toEqual 18

  xit "can find the largest product of 2 with numbers in order", ->
    result = LargestSeriesProduct.largestProduct "0123456789", 2
    expect(result).toEqual 72

  xit "can find the largest product of 2", ->
    result = LargestSeriesProduct.largestProduct "576802143", 2
    expect(result).toEqual 48

  xit "can find the largest product of 3 with numbers in order", ->
    result = LargestSeriesProduct.largestProduct "0123456789", 3
    expect(result).toEqual 504

  xit "can find the largest product of 3", ->
    result = LargestSeriesProduct.largestProduct "1027839564", 3
    expect(result).toEqual 270

  xit "can find the largest product of 5 with numbers in order", ->
    result = LargestSeriesProduct.largestProduct "0123456789", 5
    expect(result).toEqual 15120

  xit "can get the largest product of a big number", ->
    result = LargestSeriesProduct.largestProduct "73167176531330624919225119674426574742355349194934", 6
    expect(result).toEqual 23520

  xit "reports zero if the only digits are zero", ->
    result = LargestSeriesProduct.largestProduct "0000", 2
    expect(result).toEqual 0

  xit "reports zero if all spans include zero", ->
    result = LargestSeriesProduct.largestProduct "99099", 3
    expect(result).toEqual 0

  xit "rejects span longer than string length", ->
    expect ->
      LargestSeriesProduct.largestProduct "123", 4
    .toThrow "span must not exceed string length"

  xit "reports 1 for empty string and empty product (0 span)", ->
    result = LargestSeriesProduct.largestProduct "", 0
    expect(result).toEqual 1

  xit "reports 1 for nonempty string and empty product (0 span)", ->
    result = LargestSeriesProduct.largestProduct "123", 0
    expect(result).toEqual 1

  xit "rejects empty string and nonzero span", ->
    expect ->
      LargestSeriesProduct.largestProduct "", 1
    .toThrow "span must not exceed string length"

  xit "rejects invalid character in digits", ->
    expect ->
      LargestSeriesProduct.largestProduct "1234a5", 2
    .toThrow "digits input must only contain digits"

  xit "rejects negative span", ->
    expect ->
      LargestSeriesProduct.largestProduct "12345", -1
    .toThrow "span must not be negative"
