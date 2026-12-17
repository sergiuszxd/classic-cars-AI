# System Ekspercki: Wybór Klasycznego Samochodu

Regułowy system ekspercki wspomagający wybór modelu klasycznego samochodu na podstawie preferencji użytkownika, 
inspirowany schematem decyzyjnym *"What Classic Car Should I Buy?"*.

## Autorzy
* Sergiusz Korbanek 164058
* Piotr Wiśniowski 164035

## Środowisko i wersje bibliotek
* **Python:** 3.13.18
* **Kluczowe biblioteki:**
    * `clipsy` 1.0.6
    * `tkinter`

## Architektura projektu
Projekt został podzielony na trzy niezależne warstwy z separacją bazy wiedzy od interfejsu i sterowania
* `knowledge_base/` - baza wiedzy zawierająca reguły dialogowe (`templates.clp`) oraz reguły wnioskujące w język CLIPS
* `recources/` - pliki zasobowe w formacie JSON zawierające pytania (`questions_pl.json`), modele samochodów (`cars_pl.json`) oraz elementy interfejsu użytkownika (`ui_pl.json`) w wersji polskiej
* `src/classic_cars_ai` - warstwa interfejsu użytkownika oraz komunikacji z silnikiem wnioskującym:
    * `engine.py` - obsługa środowiska `clipspy`, ładowanie bazy wiedzy, odczyt stanu wnioskowania i assercja faktów,
    * `resources.py` - pobieranie i udostępnianie zasobów zawartych w plikach JSON,
    * `gui.py` - interfejs graficzny (`tkinter`) generujący ekran z informacjami oraz przyciski do wyboru odpowiedzi na pytania,
    * `main.py` - główny plik aplikacji.

## Uruchomienie projektu

### 1. Plik wykonywalny (bez instalowania Pythona oraz bibliotek)
Skompilowany program znajduje się w katalogu `dist/`.
1. Pobranie całej zawartości folderu `dist/` (plik wykonywalny musi znajdować się w jednym katalogu z foldermi `knowledge_base` oraz `resources`).
2. Uruchamianie:
    * **Linux:**
    ```bash
    cd dist 
    chmod +x classic-cars-ai
    ./classic-cars-ai
    ```
    * **Windows:** kliknij dwukrotnie plik `classic-cars-ai`

### 2. Wersja źródłowa (przy użyciu `uv`)
```bash
uv sync
uv run python -m classic_cars_ai.main
```

### 3. Wersja źródłowa (przy użyciu `pip` i `requirements.txt`)
```bash
python -m venv .venv
#Linux: source .venv/bin/activate
#Windows: .venv\Scripts\Activate.ps1

pip install -r requirements.txt
PYTHONPATH=src python -m classic_cars_ai.main
```
