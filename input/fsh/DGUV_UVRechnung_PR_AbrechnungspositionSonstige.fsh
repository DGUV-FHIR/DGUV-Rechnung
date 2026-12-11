Profile: DGUV_DGUVRechnung_PR_AbrechnungspositionSonstige
Parent: ChargeItem
Id: DGUV-DGUVRechnung-PR-AbrechnungspositionSonstige
Title: "Abrechnungsposition Sonstige"
Description: "ChargeItem-Profil für eine sonstige UV-Rechnungsposition."

* ^url = "http://fhir.dguv.de/DGUVRechnung/ChargeItem/DGUV-DGUVRechnung-PR-AbrechnungspositionSonstige"

* code 1..1
* code.coding 1..1
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "code"
* code.coding ^slicing.rules = #closed
* code.coding contains
    Sonstiges 1..1

* code.coding[Sonstiges].system 1..1
* code.coding[Sonstiges].system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Abrechnungspositionstyp" (exactly)
* code.coding[Sonstiges].code 1..1
* code.coding[Sonstiges].code = #sonstiges
