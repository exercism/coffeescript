# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/gigasecond/canonical-data.json
# File last updated on 2026-12-30T02:22:47+00:00

Gigasecond = require './gigasecond'

describe "Gigasecond", ->
  it "date only specification of time", ->
    moment = new Date Date.UTC 2011, 3, 25
    results = Gigasecond.add moment
    expected = new Date Date.UTC 2043, 0, 1, 1, 46, 40
    expect(results).toEqual expected

  xit "second test for date only specification of time", ->
    moment = new Date Date.UTC 1977, 5, 13
    results = Gigasecond.add moment
    expected = new Date Date.UTC 2009, 1, 19, 1, 46, 40
    expect(results).toEqual expected

  xit "third test for date only specification of time", ->
    moment = new Date Date.UTC 1959, 6, 19
    results = Gigasecond.add moment
    expected = new Date Date.UTC 1991, 2, 27, 1, 46, 40
    expect(results).toEqual expected

  xit "full time specified", ->
    moment = new Date Date.UTC 2015, 0, 24, 22, 0, 0
    results = Gigasecond.add moment
    expected = new Date Date.UTC 2046, 9, 2, 23, 46, 40
    expect(results).toEqual expected

  xit "full time with day roll-over", ->
    moment = new Date Date.UTC 2015, 0, 24, 23, 59, 59
    results = Gigasecond.add moment
    expected = new Date Date.UTC 2046, 9, 3, 1, 46, 39
    expect(results).toEqual expected

  xit "does not mutate the input", ->
    moment = new Date Date.UTC 2015, 0, 24, 23, 59, 59
    Gigasecond.add moment
    expect(moment).toEqual new Date Date.UTC 2015, 0, 24, 23, 59, 59
