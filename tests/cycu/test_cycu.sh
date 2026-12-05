#!/bin/sh
# ferdek cycu: zależność z lokalnego repozytorium gita - instalacja wersji z tagu, import modułu
# pakietu, zamknięta wersja w Cycufile.lock, aktualizacja. Użycie: tests/cycu/test_cycu.sh <ferdek>
set -e
FERDEK=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
T=$(mktemp -d "${TMPDIR:-/tmp}/cycu.XXXXXX")
trap 'rm -rf "$T"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
zle() { echo "--- ferdek cycu: FAIL - $1"; exit 1; }

# biblioteka "piwko": v1, v2 i nowszy commit na gałęzi
mkdir "$T/piwko" && cd "$T/piwko" && git init -q -b main
modul() { printf 'CO JEST KURDE\nALE WIE PAN JA ZASADNICZO piwko_wersja\nNO DOBRZE ALE CO JA Z TEGO BĘDĘ MIAŁ\n    I JA INFORMUJĘ ŻE WYCHODZĘ "%s"\nDO WIDZENIA PANU\nMOJA NOGA JUŻ TUTAJ NIE POSTANIE\n' "$1" > piwko.ferdek; }
modul v1 && git add . && git commit -qm 1 && git tag v1
modul v2 && git commit -qam 2 && git tag v2
modul main && git commit -qam 3

# projekt
mkdir "$T/projekt" && cd "$T/projekt"
printf 'CO JEST KURDE\nO KOGO MOJE PIĘKNE OCZY WIDZĄ piwko\nPANIE SENSACJA REWELACJA W MORDĘ JEŻA piwko_wersja()\nMOJA NOGA JUŻ TUTAJ NIE POSTANIE\n' > main.ferdek
printf '# zależności\npiwko %s/piwko v1\n' "$T" > Cycufile
"$FERDEK" cycu > out.txt || zle "instalacja: $(cat out.txt)"
grep -q "Cycu przyniósł: piwko" out.txt || zle "brak komunikatu"
[ "$("$FERDEK" main.ferdek | head -1)" = v1 ] || zle "import z .cycu nie daje v1"
v1=$(git -C "$T/piwko" rev-parse v1)
grep -q "^piwko $T/piwko $v1\$" Cycufile.lock || zle "zły Cycufile.lock: $(cat Cycufile.lock)"

# zmiana wersji w Cycufile nie rusza zamka; aktualizuj tak
printf 'piwko %s/piwko v2\n' "$T" > Cycufile
"$FERDEK" cycu > /dev/null && [ "$("$FERDEK" main.ferdek | head -1)" = v1 ] || zle "zamek nie trzyma v1"
"$FERDEK" cycu aktualizuj > /dev/null && [ "$("$FERDEK" main.ferdek | head -1)" = v2 ] || zle "aktualizuj nie daje v2"

# bez wersji: domyślna gałąź; świeży klon (bez .cycu) z zamka
printf 'piwko %s/piwko\n' "$T" > Cycufile
"$FERDEK" cycu aktualizuj piwko > /dev/null && [ "$("$FERDEK" main.ferdek | head -1)" = main ] || zle "domyślna gałąź"
rm -rf .cycu && "$FERDEK" cycu > /dev/null && [ "$("$FERDEK" main.ferdek | head -1)" = main ] || zle "odtworzenie z zamka"

# zła zależność: kod błędu, komunikat
printf 'nie_ma %s/nie_ma\n' "$T" > Cycufile
! "$FERDEK" cycu > out.txt 2>&1 && grep -q "nie przyniósł nie_ma" out.txt || zle "zła zależność bez błędu"
echo "--- ferdek cycu: OK"
