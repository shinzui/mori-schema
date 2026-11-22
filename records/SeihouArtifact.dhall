let SeihouKind = ../types/SeihouArtifactKind.dhall

let ArtifactType =
      { kind : SeihouKind
      , name : Text
      , sourcePath : Text
      , description : Optional Text
      , version : Optional Text
      , tags : List Text
      , documentationConcept : Optional Text
      }

let Input = { kind : SeihouKind, name : Text, sourcePath : Text }

let default =
      { description = None Text
      , version = None Text
      , tags = [] : List Text
      , documentationConcept = None Text
      }

let mk = \(input : Input) -> default // input : ArtifactType

in  { Type = ArtifactType, Input, default, mk }
