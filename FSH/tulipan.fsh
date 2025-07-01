ALIAS Tulipan = "http://example.org/fsh/tulipan"

Ruleset: FasteElementersomskalmed

Profil: Tulipan
Parent: Patient
Title: "Tulipan Patient Profile"
*url = http://example.org/fsh/tulipan
*gender 0..0
*name 1..
*name.given 1..1
*extention contains Tulipanvariant named "TulipanVariant" 1..

*extention Tulipanvariant
*value(x) only string

Codesystem Tulipanvariant = "http://example.org/fsh/tulipanvariant"
*Parent: "Parrot"


Instance: TulipanPatient1
InstanceOf: Tulipan
*name.given = "Tulipan1"
*extention Tulipanvariant. valuestring = "Variant1"