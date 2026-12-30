# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/run-length-encoding/canonical-data.json
# File last updated on 2026-12-30T02:22:50+00:00

RunLengthEncoding = require './run-length-encoding'

describe "Run-Length Encoding", ->
  describe "run-length encode a string", ->
    it "empty string", ->
      input = ""
      expected = ""
      expect(RunLengthEncoding.encode input).toEqual expected

    xit "single characters only are encoded without count", ->
      input = "XYZ"
      expected = "XYZ"
      expect(RunLengthEncoding.encode input).toEqual expected

    xit "string with no single characters", ->
      input = "AABBBCCCC"
      expected = "2A3B4C"
      expect(RunLengthEncoding.encode input).toEqual expected

    xit "single characters mixed with repeated characters", ->
      input = "WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB"
      expected = "12WB12W3B24WB"
      expect(RunLengthEncoding.encode input).toEqual expected

    xit "multiple whitespace mixed in string", ->
      input = "  hsqq qww  "
      expected = "2 hs2q q2w2 "
      expect(RunLengthEncoding.encode input).toEqual expected

    xit "lowercase characters", ->
      input = "aabbbcccc"
      expected = "2a3b4c"
      expect(RunLengthEncoding.encode input).toEqual expected

  describe "run-length decode a string", ->
    xit "empty string", ->
      input = ""
      expected = ""
      expect(RunLengthEncoding.decode input).toEqual expected

    xit "single characters only", ->
      input = "XYZ"
      expected = "XYZ"
      expect(RunLengthEncoding.decode input).toEqual expected

    xit "string with no single characters", ->
      input = "2A3B4C"
      expected = "AABBBCCCC"
      expect(RunLengthEncoding.decode input).toEqual expected

    xit "single characters with repeated characters", ->
      input = "12WB12W3B24WB"
      expected = "WWWWWWWWWWWWBWWWWWWWWWWWWBBBWWWWWWWWWWWWWWWWWWWWWWWWB"
      expect(RunLengthEncoding.decode input).toEqual expected

    xit "multiple whitespace mixed in string", ->
      input = "2 hs2q q2w2 "
      expected = "  hsqq qww  "
      expect(RunLengthEncoding.decode input).toEqual expected

    xit "lowercase string", ->
      input = "2a3b4c"
      expected = "aabbbcccc"
      expect(RunLengthEncoding.decode input).toEqual expected

  describe "encode and then decode", ->
    xit "encode followed by decode gives original string", ->
      plainText = "zzz ZZ  zZ"
      input = RunLengthEncoding.encode plainText
      expected = "zzz ZZ  zZ"
      expect(RunLengthEncoding.decode input).toEqual expected
