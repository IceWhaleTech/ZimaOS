## [1.8.1]

### Security
- Ažurirano je spremište pouzdanih certifikata sustava radi sigurnijih HTTPS veza i pouzdanije provjere certifikata pri pristupu mrežnim uslugama
- Ispravljene su ranjivosti CVE-2025-31133, CVE-2025-52881, CVE-2025-52565, CVE-2026-46300, CVE-2026-23111, CVE-2026-123158, CVE-2026-74580, CVE-2026-98260 i CVE-2026-98432, čime je dodatno poboljšana sigurnost sustava

### New
- Dodano vanjsko dijeljenje datoteka, što olakšava dijeljenje datoteka pohranjenih na uređaju s vanjskim korisnicima
- Dodana višejezična podrška za Photos, s jezičnim resursima za inteligentno pretraživanje pripremljenim na zahtjev
- Dodano prepoznavanje jezika za upite za pretraživanje fotografija i višejezično pretraživanje ključnih riječi za uobičajene objekte, poboljšavajući iskustvo pronalaženja fotografija na različitim jezicima
- Dodano problematično upravljanje datotekama u Photos, dopuštajući korisnicima da vide datoteke koje nisu obrađene i razloge neuspjeha, a zatim odaberu ponovni pokušaj ili ih ignoriraju
- Dodana podrška za prilagodbu brzine sinkronizacije RAID

### Fixed
- Riješen je problem koji je sprječavao neke USB tvrde diskove da ispravno uđu u stanje mirovanja
- Riješen je problem koji je sprječavao deinstalaciju aplikacija s nevažećim YAML konfiguracijama, osiguravajući da se pogođene aplikacije i dalje mogu ukloniti
- Riješen je problem gdje se Docker spremnici nisu mogli povezati kroz prilagođene mreže pod određenim uvjetima
- Riješen je problem pri kojem su pogreške analize u određenim konfiguracijama aplikacija mogle uzrokovati rušenje usluge upravljanja aplikacijama i spriječiti učitavanje popisa aplikacija
- Riješen je problem u kojem su imenovani volumeni netočno pretvoreni u nosače vezanja
- Riješen je problem gdje se USB tvrdi diskovi nisu montirali automatski nakon povezivanja u određenim scenarijima
- Riješen je problem pri kojem se uvoz fotografija ili AI obrada mogli netočno pojaviti potpuno dovršeni unatoč tome što neke datoteke nisu uspjele, s jasnijim razlikama između skeniranja, obrade, čekanja i neuspjelih stanja
- Riješen je problem pri kojem je Photos opetovano pokušavao neuspješne datoteke bez ikakvih promjena u uvjetima obrade, smanjujući korištenje resursa zbog nepotrebne obrade
- Riješeni problemi s kompatibilnošću s otkrivanjem vrste datoteke, generiranjem minijatura i obradom pregleda za HEIF/HEIC slike, određene RAW formate fotoaparata i video formate kao što je MOV
- Popravljeno netočno otkrivanje trajanja i nestabilnost vremenske trake za određene progresivne videozapise, poboljšavajući iskustvo pregledavanja videozapisa
- Ispravljen je problem s vremenskim usklađivanjem pokretanja DLNA i montiranja pogona s medijskim sadržajem
- Ispravljen je problem zbog kojeg se novododane dijeljene SMB mape nisu prikazivale ako je postojao nevaljan SMB direktorij

### Optimized
- Optimizirano sučelje Files za poboljšano vizualno iskustvo i iskustvo pregledavanja
- Poboljšano iskustvo mirovanja diska smanjenjem nepotrebnog pristupa disku tijekom pozadinskog praćenja i osvježavanja popisa diskova, smanjujući vjerojatnost nenamjernog buđenja pogona u stanju mirovanja
- Poboljšana PeerDrop stabilnost prijenosa podataka, smanjujući prekide i kvarove tijekom prijenosa datoteka
- Optimizirano sučelje PeerDrop kako bi se omogućio jasniji tijek rada koji je lakši za korištenje
- Optimizirano rukovanje licencama sustava tako da se postojeći status licence zadržava nakon resetiranja sustava
- Poboljšana je točnost prikaza postojećih pogona kada polje RAID nedostaje u stanju
- Optimizirana medijska predmemorija i upravljanje privremenim datotekama u Photos kako bi se izbjeglo zapisivanje datoteka pregleda u privremeni datotečni sustav koji podržava RAM prema zadanim postavkama, smanjujući pritisak na memoriju zbog velikih biblioteka fotografija
- Optimizirano vraćanje resursa u stanju mirovanja za AI modele u Photos, dopuštajući izlaz upravljanih procesa prepoznavanja kada su u stanju mirovanja i ponovno pokretanje na zahtjev kada stignu novi zadaci
- Optimizirana je dodjela procesorskih i memorijskih resursa pozadinskim zadacima u aplikaciji Photos. Obrada fotografija može osloboditi resurse kada je sustav opterećen i nastaviti kada resursi ponovno postanu dostupni
- Povećano je ograničenje rukovanja datotekama za tražilicu Photos, smanjujući rizik od kvarova usluge uzrokovanih previše otvorenih datoteka u velikim bibliotekama fotografija
- Optimiziran oporavak i priprema pohrane u Photos tijekom ponovnog pokretanja AI radnika, migracije podataka aplikacije i početnog pokretanja, poboljšavajući stabilnost pokretanja i oporavka
- Optimizirano održavanje baze podataka i upravljanje kontrolnim točkama dnevnika u Photos, smanjujući nepotrebna buđenja, suvišno održavanje i opterećenje pisanja
- Optimizirano skeniranje uvoza fotografija i umetanje skupne baze podataka, smanjujući čekanje prije početka obrade i postupno prikazujući uvezeni sadržaj
- Optimizirano generiranje pregleda pozadinske fotografije kako bi se smanjilo produljeno blokiranje zadataka indeksiranja temeljenih na CPU i poboljšana obrada propuštenih zadataka i nastavak zadatka nakon ponovnog pokretanja
- Optimizirano vizualno spajanje, korištenje memorije tijekom obrade i radni tijek učitavanja za panoramske fotografije i videozapise, poboljšavajući iskustvo panoramskog pregledavanja
- Optimizirani su fototeka, raspored pločica različitih visina, zumiranje pregleda i prikazi bez sadržaja radi lakšeg pregledavanja i rada s fotografijama

### Note
- Ako pronađete bilo kakve probleme sa softverom, pridružite se našoj Discord zajednici kako biste se povezali s 43.000 članova zajednice Zima i dobili podršku
- <a href="https://zimaboard.com/discord" target="_blank" style="color:blue">https://zimaboard.com/discord</a>
