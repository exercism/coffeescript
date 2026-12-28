# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/two-bucket/canonical-data.json
# File last updated on 2026-12-28T16:04:32+00:00

TwoBucket = require './two-bucket'

describe "Two Bucket", ->
  it "Measure using bucket one of size 3 and bucket two of size 5 - start with bucket one", ->
    input = { "bucketOne": 3, "bucketTwo": 5, "goal": 1, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 4, "goalBucket": "one", "otherBucket": 5 }

  xit "Measure using bucket one of size 3 and bucket two of size 5 - start with bucket two", ->
    input = { "bucketOne": 3, "bucketTwo": 5, "goal": 1, "startBucket": "two" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 8, "goalBucket": "two", "otherBucket": 3 }

  xit "Measure using bucket one of size 7 and bucket two of size 11 - start with bucket one", ->
    input = { "bucketOne": 7, "bucketTwo": 11, "goal": 2, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 14, "goalBucket": "one", "otherBucket": 11 }

  xit "Measure using bucket one of size 7 and bucket two of size 11 - start with bucket two", ->
    input = { "bucketOne": 7, "bucketTwo": 11, "goal": 2, "startBucket": "two" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 18, "goalBucket": "two", "otherBucket": 7 }

  xit "Measure one step using bucket one of size 1 and bucket two of size 3 - start with bucket two", ->
    input = { "bucketOne": 1, "bucketTwo": 3, "goal": 3, "startBucket": "two" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 1, "goalBucket": "two", "otherBucket": 0 }

  xit "Measure using bucket one of size 2 and bucket two of size 3 - start with bucket one and end with bucket two", ->
    input = { "bucketOne": 2, "bucketTwo": 3, "goal": 3, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 2, "goalBucket": "two", "otherBucket": 2 }

  xit "Measure using bucket one much bigger than bucket two", ->
    input = { "bucketOne": 5, "bucketTwo": 1, "goal": 2, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 6, "goalBucket": "one", "otherBucket": 1 }

  xit "Measure using bucket one much smaller than bucket two", ->
    input = { "bucketOne": 3, "bucketTwo": 15, "goal": 9, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 6, "goalBucket": "two", "otherBucket": 0 }

  xit "Not possible to reach the goal", ->
    input = { "bucketOne": 6, "bucketTwo": 15, "goal": 5, "startBucket": "one" }
    expect(-> new TwoBucket input).toThrow "impossible"

  xit "With the same buckets but a different goal, then it is possible", ->
    input = { "bucketOne": 6, "bucketTwo": 15, "goal": 9, "startBucket": "one" }
    twoBucket = new TwoBucket input
    expect(twoBucket.measure()).toEqual { "moves": 10, "goalBucket": "two", "otherBucket": 0 }

  xit "Goal larger than both buckets is impossible", ->
    input = { "bucketOne": 5, "bucketTwo": 7, "goal": 8, "startBucket": "one" }
    expect(-> new TwoBucket input).toThrow "impossible"
