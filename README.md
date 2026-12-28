# OpenTTD – mapa Česka

Hotová mapa Česka pro **OpenTTD 16.0** se skutečnou polohou měst, dálnicemi, železnicí a tramvajovými sítěmi.

![Praha](obrazky/praha.png)

## Co na mapě je

- **Města** na skutečných místech. Města s tramvajemi jsou zvětšená, aby se do nich síť vešla.
- **Tramvaje** v Praze, Brně, Ostravě, Plzni, Olomouci, Liberci a Mostě: tratě, zastávky, smyčky a vozovny podle skutečnosti. Pankrác je úvrať.
- **Dálnice** jako dva jednosměrné pásy, se sjezdy a mosty.
- **Železnice** s hlavními tratěmi a nádražími.
- **Mosty a památky**, například Karlův most, Negrelliho viadukt, Dvorecký most, Pražský hrad, Karlštejn nebo Ještěd.
- **Průmysl**: pivovary, mlékárny, automobilky, autosalony a další.

## Dvě verze mapy

| Soubor | Co v ní je | Začátek hry |
|---|---|---|
| `cesko.sav` | bez vozidel, všechno si koupíš sám | 1. 1. 2027 |
| `cesko-linky.sav` | navíc 69 tramvajových linek v 7 městech, 250 vozů | 19. 2. 2027 |

Vozy se jmenují `LINKA_město číslo/pořadí`, například `LINKA_Praha 9/1`. Trasy jsou z OpenStreetMap. V Praze typy vozů odpovídají tomu, co na linkách jezdilo 28. 12. 2026. V ostatních městech vycházejí ze skutečných vozových parků, ale rozdělení na linky je odhad, stejně jako přiřazení linek k vozovnám. Typy, které hra nemá nebo jsou v ní moc drahé, zastupují příbuzné (39T a 40T → 52T, 13T → 14T).

## Instalace

1. Nainstaluj si [OpenTTD 16.0](https://www.openttd.org). Jednou ho zapni a zase vypni.
2. V [Releases](../../releases/latest) si stáhni **OpenTTD_CR.zip** a rozbal ho.
3. Nainstaluj mapu a pluginy:
   - **Mac:** pravým tlačítkem na `Nainstalovat.command` a **Otevřít**. Když to Mac nedovolí: Nastavení systému → Soukromí a zabezpečení → **Přesto otevřít**.
   - **Windows:** dvojklik na `Nainstalovat-Windows.bat`. Když se ukáže modré okno: **Další informace** → **Přesto spustit**.
   - **Linux:** zkopíruj obsah `newgrf/` do `~/.local/share/openttd/newgrf/` a obsah `mapa/` do `~/.local/share/openttd/save/`.
4. Zapni OpenTTD, dej **Nahrát hru** a vyber **cesko** nebo **cesko-linky**.

> Nestahuj jen zdrojový kód přes „Code → Download ZIP“. Chybí v něm CZTR Tram Set, který má 141 MB a GitHub tak velký soubor v repozitáři nedovolí. V `OpenTTD_CR.zip` je všechno.

## Pluginy (NewGRF)

Vlastní, vytvořené pro tuhle mapu:

| Soubor | Co přidává |
|---|---|
| `cz_domy.grf` | domy |
| `cz_mosty.grf` | historické mosty |
| `cz_nadrazi.grf` | nádraží |
| `cz_pamatky.grf` | památky |
| `cz_prumysl.grf`, `cz_prumysl2.grf` | průmysl a náklady |
| `cz_tramvaje.grf` | moderní tramvaje (Škoda 52T) |
| `cz_vagony.grf` | vagony a cisterny |

Od jiných autorů, beze změny (licence je u každého v `license.txt`):

| Plugin | Licence |
|---|---|
| CZTR Tram Set 2.2.0 (jen v Releases) | GPL v2 |
| CZTR Bus Set 1.1.0 | CC BY-SA 3.0 |
| CZTR Road Set 2.3.1 | CC BY-SA 3.0 |
| Czech Railways 2.0 | GPL v3 |
| Czech Railways EXTRA set 1.1 | GPL v3 |
| ČSD Signal Set 2.01 | GPL v2 |
| CZOS Czech Object Set BETA 0.1.1 | GPL v2 |
| SHARK 1.0 | GPL v2 |

Autory a zdrojové soubory najdeš na [BaNaNaS](https://bananas.openttd.org/package/newgrf), oficiálním úložišti obsahu pro OpenTTD.

## Zdroj dat

Tratě, zastávky a smyčky vycházejí z dat © [přispěvatelé OpenStreetMap](https://www.openstreetmap.org/copyright) (licence ODbL).
