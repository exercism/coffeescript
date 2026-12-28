# These tests are auto-generated with test data from:
# https://github.com/exercism/problem-specifications/blob/main/exercises/protein-translation/canonical-data.json
# File last updated on 2026-12-28T16:04:32+00:00

ProteinTranslation = require './protein-translation'

describe "Protein Translation", ->
  it "Empty RNA sequence results in no proteins", ->
    strand = ""
    expect(ProteinTranslation.proteins strand).toEqual []

  xit "Methionine RNA sequence", ->
    strand = "AUG"
    expect(ProteinTranslation.proteins strand).toEqual ["Methionine"]

  xit "Phenylalanine RNA sequence 1", ->
    strand = "UUU"
    expect(ProteinTranslation.proteins strand).toEqual ["Phenylalanine"]

  xit "Phenylalanine RNA sequence 2", ->
    strand = "UUC"
    expect(ProteinTranslation.proteins strand).toEqual ["Phenylalanine"]

  xit "Leucine RNA sequence 1", ->
    strand = "UUA"
    expect(ProteinTranslation.proteins strand).toEqual ["Leucine"]

  xit "Leucine RNA sequence 2", ->
    strand = "UUG"
    expect(ProteinTranslation.proteins strand).toEqual ["Leucine"]

  xit "Serine RNA sequence 1", ->
    strand = "UCU"
    expect(ProteinTranslation.proteins strand).toEqual ["Serine"]

  xit "Serine RNA sequence 2", ->
    strand = "UCC"
    expect(ProteinTranslation.proteins strand).toEqual ["Serine"]

  xit "Serine RNA sequence 3", ->
    strand = "UCA"
    expect(ProteinTranslation.proteins strand).toEqual ["Serine"]

  xit "Serine RNA sequence 4", ->
    strand = "UCG"
    expect(ProteinTranslation.proteins strand).toEqual ["Serine"]

  xit "Tyrosine RNA sequence 1", ->
    strand = "UAU"
    expect(ProteinTranslation.proteins strand).toEqual ["Tyrosine"]

  xit "Tyrosine RNA sequence 2", ->
    strand = "UAC"
    expect(ProteinTranslation.proteins strand).toEqual ["Tyrosine"]

  xit "Cysteine RNA sequence 1", ->
    strand = "UGU"
    expect(ProteinTranslation.proteins strand).toEqual ["Cysteine"]

  xit "Cysteine RNA sequence 2", ->
    strand = "UGC"
    expect(ProteinTranslation.proteins strand).toEqual ["Cysteine"]

  xit "Tryptophan RNA sequence", ->
    strand = "UGG"
    expect(ProteinTranslation.proteins strand).toEqual ["Tryptophan"]

  xit "STOP codon RNA sequence 1", ->
    strand = "UAA"
    expect(ProteinTranslation.proteins strand).toEqual []

  xit "STOP codon RNA sequence 2", ->
    strand = "UAG"
    expect(ProteinTranslation.proteins strand).toEqual []

  xit "STOP codon RNA sequence 3", ->
    strand = "UGA"
    expect(ProteinTranslation.proteins strand).toEqual []

  xit "Sequence of two protein codons translates into proteins", ->
    strand = "UUUUUU"
    expect(ProteinTranslation.proteins strand).toEqual ["Phenylalanine", "Phenylalanine"]

  xit "Sequence of two different protein codons translates into proteins", ->
    strand = "UUAUUG"
    expect(ProteinTranslation.proteins strand).toEqual ["Leucine", "Leucine"]

  xit "Translate RNA strand into correct protein list", ->
    strand = "AUGUUUUGG"
    expect(ProteinTranslation.proteins strand).toEqual ["Methionine", "Phenylalanine", "Tryptophan"]

  xit "Translation stops if STOP codon at beginning of sequence", ->
    strand = "UAGUGG"
    expect(ProteinTranslation.proteins strand).toEqual []

  xit "Translation stops if STOP codon at end of two-codon sequence", ->
    strand = "UGGUAG"
    expect(ProteinTranslation.proteins strand).toEqual ["Tryptophan"]

  xit "Translation stops if STOP codon at end of three-codon sequence", ->
    strand = "AUGUUUUAA"
    expect(ProteinTranslation.proteins strand).toEqual ["Methionine", "Phenylalanine"]

  xit "Translation stops if STOP codon in middle of three-codon sequence", ->
    strand = "UGGUAGUGG"
    expect(ProteinTranslation.proteins strand).toEqual ["Tryptophan"]

  xit "Translation stops if STOP codon in middle of six-codon sequence", ->
    strand = "UGGUGUUAUUAAUGGUUU"
    expect(ProteinTranslation.proteins strand).toEqual ["Tryptophan", "Cysteine", "Tyrosine"]

  xit "Sequence of two non-STOP codons does not translate to a STOP codon", ->
    strand = "AUGAUG"
    expect(ProteinTranslation.proteins strand).toEqual ["Methionine", "Methionine"]

  xit "Unknown nucleotides, not part of a codon, can't translate", ->
    strand = "XYZ"
    expect(-> ProteinTranslation.proteins strand).toThrow "Invalid codon"

  xit "Incomplete RNA sequence can't translate", ->
    strand = "AUGU"
    expect(-> ProteinTranslation.proteins strand).toThrow "Invalid codon"

  xit "Incomplete RNA sequence can translate if valid until a STOP codon", ->
    strand = "UUCUUCUAAUGGU"
    expect(ProteinTranslation.proteins strand).toEqual ["Phenylalanine", "Phenylalanine"]
