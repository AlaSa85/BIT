-- Sporto Klubo „Geležinė Jėga“ Verslo Aprašymas

  1. Verslo idėja ir tikslas
  
„Geležinė Jėga“ – tai modernus sporto klubas, teikiantis individualias ir grupines 
treniruotes bei narystės paslaugas. Verslo modelis orientuotas į personalizuotą
klientų aptarnavimą ir efektyvų sporto erdvių bei trenerių darbo laiko valdymą.

Pagrindinis tikslas: skaitmenizuoti klubo veiklą, siekiant sekti narių lankomumą, 
įmokų istoriją ir optimizuoti užsiėmimų tvarkaraštį pagal jų trukmę bei populiarumą. 
Duomenų bazė leidžia klubo vadovybei realiu laiku matyti pajamas, narių amžiaus pasiskirstymą ir trenerių darbo krūvį.


2. Lentelių struktūros paaiškinimas

Mano sukurta duomenų bazė sportoklubas_db susideda iš šešių pagrindinių lentelių, kurios atspindi kritinius verslo procesus:

* nariai: Tai klientų registras. Čia saugomi pagrindiniai duomenys (vardas, pavardė, amžius),
 kurie leidžia vykdyti demografinę analizę ir personalizuotą rinkodarą.

* narystėstipai: Verslo paslaugų krepšelis. Lentelė apibrėžia kainodarą ir 
paslaugų trukmę (pvz., mėnesinis ar metinis abonementas).

* treneriai: Klubo darbuotojų sąrašas, atsakingas už užsiėmimų vedimą.

* uzsiemimai: Sporto klubo tvarkaraštis. Čia fiksuojama užsiėmimo rūšis, 
laikas ir trukmė minutėmis (trukme_min), kas leidžia skaičiuoti salių užimtumą.

* registracija: Jungiamoji grandis tarp narių ir užsiėmimų, 
rodanti realų klientų srautą konkrečiose treniruotėse.

* mokėjimai: Finansinė apskaita. Kiekvienas įrašas rodo, 
kuris narys ir kada sumokėjo už paslaugas.


3. Ryšių schema ir dokumentacija (ERD)

Duomenų bazė sukurta naudojant reliacinį modelį, kur lentelės yra susietos loginiais ryšiais
 per pirminius (Primary Key) ir svetimus (Foreign Key) raktus:

* Nariai -> Mokėjimai (1:M): Vienas narys gali atlikti daug mokėjimų bėgant laikui. Ryšys per narys_id.

* Narystės Tipai -> Nariai (1:M): Kiekvienas narys turi priskirtą vieną narystės tipą,
 tačiau tas pats tipas gali priklausyti daugeliui narių. Ryšys per narystės_tipas_id.

* Treneriai -> Užsiėmimai (1:M): Vienas treneris gali vesti daug užsiėmimų, 
bet užsiėmimą veda konkretus specialistas. Ryšys per treneris_id.

* Nariai -> Užsiėmimai (M:M): Nariai lanko daug užsiėmimų, o užsiėmimuose dalyvauja daug narių. 
Šis ryšys realizuotas per tarpinę lentelę registracija, kurioje fiksuojamos unikalių dalyvių poros (narys_id ir uzsiemimas_id).