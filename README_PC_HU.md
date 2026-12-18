# ATHLETE AI – PC-s folytatás

**Cél:** natív SwiftUI iPhone-alkalmazás, felhőben fordítva, ingyenes személyes aláírással/7 napos telepítéssel, amennyiben a felhős build és az újraaláírás együtt működik.

## Projekt
- Xcode projekt: `ATHLETE_AI/ATHLETE_AI.xcodeproj`
- Scheme: `ATHLETE_AI`
- Bundle ID: `hu.wolfypcszerviz.athleteai`
- iOS minimum: 17.0

## Funkciók a jelenlegi MVP-ben
- magyar, sötét/neon SwiftUI felület
- kalória- és makróbecslés Mifflin–St Jeor képlettel
- profil és helyi mentés
- étkezési napló
- edzésjavaslatok és edzésnapló
- előtérben működő GPS futás, térkép, táv, idő, tempó
- HealthKit olvasási engedélykérő alap

## Őszinte státusz
Ez forrásprojekt, nem kész IPA. A HealthKit tényleges adatlekérése még nincs a felületre kötve, a GPS háttérkövetése nincs beállítva. Build és valódi iPhone-teszt szükséges. A HealthKit entitlement az első ingyenes telepíthető MVP-ből ki van kapcsolva, mert a Personal Team jogosultságai korlátozottak lehetnek. A HealthKit tényleges bekötése későbbi külön lépés.

## Következő PC-s művelet
1. Csomagold ki a ZIP-et.
2. Hozz létre egy privát GitHub repositoryt `ATHLETE-AI-iOS` néven.
3. Töltsd fel a ZIP tartalmát (a `README_PC_HU.md` és az `ATHLETE_AI` mappa legyen a repository gyökerében).
4. Appcircle-ben GitHub forrást csatlakoztass, válaszd ki ezt a repositoryt.
5. Xcode project: `ATHLETE_AI/ATHLETE_AI.xcodeproj`, scheme: `ATHLETE_AI`.
6. Ne adj meg fizetős Apple Developer tanúsítványt és ne vásárolj csomagot.
7. Ha a build elkészült, töltsd le az IPA-t. A telepítéshez Windowsos AltServer/AltStore és ingyenes Apple ID-s újraaláírás szükséges lehet. A 7 napos lejárat normális.

**Biztonság:** Apple ID jelszót, kétfaktoros kódot vagy személyes hozzáférési tokent ne küldj ChatGPT-be és ne írd be nem hivatalos oldalon.

## Automatikus ételbecslés
Az Étkezés lapon add meg az étel nevét és a mennyiséget (például `csirkemell` és `150 g`, vagy `tojás` és `2 db`), majd válaszd a Kalória és makrók becslése gombot. A beépített magyar élelmiszer-adatbázis átlagos 100 g-os értékekből számol, a tojás/banán/alma/narancs esetén darabos becsléssel is. Az eredmény mentés előtt ellenőrizhető. Ez offline becslés, nem képfelismerés vagy mesterséges intelligenciás adatbázis; ismeretlen, összetett vagy márkás ételnél kézi pontosítás szükséges.

## Natív ételkeresés – online kalória és makróbecslés
Az Étkezés fülön add meg az étel nevét és mennyiségét, majd nyomd meg a „Kalória és makrók kiszámítása” gombot. Az alkalmazás az Open Food Facts nyilvános adatbázisából keres terméket, és a 100 g-ra megadott kcal/fehérje/szénhidrát/zsír értékeket átszámolja a megadott adagra. A keresés internetkapcsolatot igényel. A db mennyiség átlagos darabtömeggel becsül; mérlegen mért gramm pontosabb. A találat nevét/márkáját ellenőrizd mentés előtt, mert a kereső hasonló terméket is adhat.


## Natív iPhone verzió – v3 javítás
Az online ételkereső két hivatalos Open Food Facts címet próbál meg egymás után: `world.openfoodfacts.net`, majd `world.openfoodfacts.org`. Sikertelen hálózati kérésnél automatikusan megpróbálja a másik címet is. A keresés internetkapcsolatot igényel. A becsült adag db/ml esetén átlagos tömeggel számol; mérlegen mért gramm pontosabb. A találatot és a márkát mentés előtt ellenőrizd.
