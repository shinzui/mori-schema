-- A named recipe is resolved by the worker from its approved configuration.
-- Without a project reference the action validates the triggering repository.
let KoteiActionType = { recipe : Text, target : Text, project : Optional Text }

let KoteiActionInput = { recipe : Text, target : Text }

let default = { project = None Text }

let mk = \(input : KoteiActionInput) -> default // input : KoteiActionType

in  { Type = KoteiActionType, Input = KoteiActionInput, default, mk }
