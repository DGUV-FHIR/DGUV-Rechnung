Extension: DGUV_DGUVRechnung_EX_Versicherungsfall
Id: DGUV-DGUVRechnung-EX-Versicherungsfall
Title: "Versicherungsfall"
Description: "Kennzeichnet, ob die Rechnung aufgrund eines Arbeitsunfalls oder einer Berufskrankheit erstellt wurde."
* ^url = "http://fhir.dguv.de/DGUVRechnung/StructureDefinition/DGUV-DGUVRechnung-EX-Versicherungsfall"
* ^context[0].type = #element
* ^context[0].expression = "Invoice"
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept.coding 1..1
* valueCodeableConcept.coding.system 1..1
* valueCodeableConcept.coding.system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Versicherungsfall" (exactly)
* valueCodeableConcept.coding.code 1..1
* valueCodeableConcept from DGUV_DGUVRechnung_VS_Versicherungsfall (required)
