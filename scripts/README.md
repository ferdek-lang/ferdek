# scripts/

Instalacja:

- `install.sh` - po `make`: binarka `ferdek` do `~/.local/bin` (jako root do `/usr/local/bin`), źródła
  kompilatora (runtime, debugger) i KLAMOTY do `../share/ferdek` obok.
- `install-full.sh` - instalacja jednym poleceniem: gotowa binarka z wydania `latest` albo budowanie ze źródeł
  (`FERDEK_ZE_ZRODEL=1`):

  ```bash
  curl -fsSL https://raw.githubusercontent.com/ferdek-lang/ferdek/main/scripts/install-full.sh | bash
  ```

- `uninstall.sh` - usuwa to, co zainstalowały powyższe.

Generowanie i testy (wołane z `Makefile`):

- `gen_keywords.py` - słownik `docs/JEZYK.md` i opisy słów dla `ferdek --lsp` z leksera; `--check` w `make test-docs`.
- `test_dap.py`, `test_lsp.py` - rozmowa z `ferdek --dap` / `ferdek --lsp` jak edytor.
- `test_patterns.py` - losowe wzorce `ZNAJDŹ NA KANAPIE` porównane z Pythonowym `re`.
- `test_tutorial.py` - każdy przykład z `docs/SAMOUCZEK.md` daje wypisany pod nim wynik.
- `test_playground.js` - plac zabaw w przeglądarce (stary interpreter OCaml, `make test-playground`).
