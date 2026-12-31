HelloWorld = require './hello-world'

describe "Hello World", ->
  it "Say Hi!", ->
    helloWorld = new HelloWorld
    expect(helloWorld.hello()).toEqual "Hello, World!"
