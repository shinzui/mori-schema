let Artifact = ./SeihouArtifact.dhall

let CatalogType =
      { documentationBundle : Optional Text, artifacts : List Artifact.Type }

let Input = {}

let default =
      { documentationBundle = None Text, artifacts = [] : List Artifact.Type }

let mk = \(input : Input) -> default // input : CatalogType

in  { Type = CatalogType, Input, default, mk }
