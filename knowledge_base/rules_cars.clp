;;; =========================================================================
;;; ETAP 1: WNIOSKOWANIE POŚREDNIE (budowanie profilu użytkownika)
;;; =========================================================================

(defrule infer-profil-mechaniczny-purysta
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc nuda-niezawodnosci))
   (not (profil (kategoria mechaniczny-purysta)))
   =>
   (assert (profil (kategoria mechaniczny-purysta))))

(defrule infer-profil-indywidualista
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc manifest))
   (not (profil (kategoria indywidualista)))
   =>
   (assert (profil (kategoria indywidualista))))

(defrule infer-profil-esteta
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc styl))
   (not (profil (kategoria esteta)))
   =>
   (assert (profil (kategoria esteta))))

(defrule infer-profil-poszukiwacz-duszy
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (not (profil (kategoria poszukiwacz-duszy)))
   =>
   (assert (profil (kategoria poszukiwacz-duszy))))

(defrule infer-profil-adrenalina
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc prawdziwa-predkosc))
   (not (profil (kategoria adrenalina)))
   =>
   (assert (profil (kategoria adrenalina))))

;;; =========================================================================
;;; ETAP 2: KONKLUZJE KOŃCOWE (85 modeli samochodów)
;;; =========================================================================

;;; --- Gałąź 1: Mechaniczny purysta ---

(defrule car-ford-model-t
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_CZY_PROSTE) (wartosc bardziej-archaiczne))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-model-t))))

(defrule car-ford-model-a
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_CZY_PROSTE) (wartosc nie-az-tak-archaiczne))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-model-a))))

(defrule car-willys-jeep-combo
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc militarny-charakter))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc otwarte-nadwozie))
   (not (konkluzja))
   =>
   (assert (konkluzja (model willys-jeep))))

(defrule car-willys-jeep
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc militarny-charakter))
   (not (konkluzja))
   =>
   (assert (konkluzja (model willys-jeep))))

(defrule car-citroen-2cv
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc francuski-minimalizm))
   (not (konkluzja))
   =>
   (assert (konkluzja (model citroen-2cv))))

(defrule car-vw-thing
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc otwarte-nadwozie))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-thing))))

(defrule car-honda-civic
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PROSTE_PREFERENCJE) (wartosc japonska-prostota))
   (not (konkluzja))
   =>
   (assert (konkluzja (model honda-civic))))

(defrule car-alfa-romeo-giulia-super
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_CZY_SZYBKIE_AWARYJNE) (wartosc szybkie-i-sliczne))
   (not (konkluzja))
   =>
   (assert (konkluzja (model alfa-romeo-giulia-super))))

(defrule car-lotus-elan
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_CZY_SZYBKIE_AWARYJNE) (wartosc tylko-szybkie-lekkie))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lotus-elan))))

(defrule car-ford-falcon
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PORTFEL_OSZCZEDNOSC) (wartosc amerykanski-kompakt-ford))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-falcon))))

(defrule car-plymouth-valiant
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PORTFEL_OSZCZEDNOSC) (wartosc amerykanski-kompakt-plymouth))
   (not (konkluzja))
   =>
   (assert (konkluzja (model plymouth-valiant))))

(defrule car-rambler-american
   (profil (kategoria mechaniczny-purysta))
   (cecha (atrybut Q_PORTFEL_OSZCZEDNOSC) (wartosc maksymalna-nisza))
   (not (konkluzja))
   =>
   (assert (konkluzja (model rambler-american))))

;;; --- Gałąź 2: Indywidualista (Manifest) ---

(defrule car-citroen-sm
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc statek-matka-paryz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model citroen-sm))))

(defrule car-chevy-corvair
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc zyje-niebezpiecznie))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-corvair))))

(defrule car-amc-pacer
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_AMERYKANSKI_DZIWAK_TYP) (wartosc szklane-akwarium))
   (not (konkluzja))
   =>
   (assert (konkluzja (model amc-pacer))))

(defrule car-amc-gremlin
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_AMERYKANSKI_DZIWAK_TYP) (wartosc kompaktowy-buntownik))
   (not (konkluzja))
   =>
   (assert (konkluzja (model amc-gremlin))))

(defrule car-porsche-911-combo
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc silnik-z-tylu))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc ikona-sportu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-911))))

(defrule car-bmw-e30-combo
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc klasyczny-sedan))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc codzienna-uzytecznosc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model bmw-e30))))

(defrule car-porsche-911-rear
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc silnik-z-tylu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-911))))

(defrule car-porsche-911-icon
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc ikona-sportu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-911))))

(defrule car-bmw-e30-sedan
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc klasyczny-sedan))
   (not (konkluzja))
   =>
   (assert (konkluzja (model bmw-e30))))

(defrule car-bmw-e30-daily
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY) (wartosc codzienna-uzytecznosc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model bmw-e30))))

(defrule car-tatra-t87
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc alternatywna-przyszlosc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model tatra-t87))))

(defrule car-sterling-825
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_NIKT_NIE_ZNA_TYP) (wartosc brytyjsko-japonska-limuzyna))
   (not (konkluzja))
   =>
   (assert (konkluzja (model sterling-825))))

(defrule car-mitsubishi-starion
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_NIKT_NIE_ZNA_TYP) (wartosc japonskie-turbo-coupe))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mitsubishi-starion))))

(defrule car-isuzu-i-mark
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_NIKT_NIE_ZNA_TYP) (wartosc totalnie-anonimowy-kompakt))
   (not (konkluzja))
   =>
   (assert (konkluzja (model isuzu-i-mark))))

(defrule car-lotus-7
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc motocykl-bez-rownowagi))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lotus-7))))

(defrule car-vw-type-2-microbus
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc bogaty-hipis))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-type-2-microbus))))

(defrule car-checker-marathon
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc diner-w-vegas))
   (not (konkluzja))
   =>
   (assert (konkluzja (model checker-marathon))))

(defrule car-vw-type-iii
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI) (wartosc nie-wystarczy-vw))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-type-iii))))

(defrule car-porsche-914
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JESZCZE_SZYBSZY) (wartosc nie-wystarczy-porsche))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-914))))

(defrule car-de-tomaso-mangusta
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JESZCZE_SZYBSZY) (wartosc tak-maksymalna-moc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model de-tomaso-mangusta))))

(defrule car-vw-beetle
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc legenda-garbusa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-beetle))))

(defrule car-bmw-2002
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc niemiecki-klasyk-torowy))
   (not (konkluzja))
   =>
   (assert (konkluzja (model bmw-2002))))

(defrule car-mgb
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc brytyjski-roadster))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mgb))))

(defrule car-datsun-240z
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc japonska-legenda-z))
   (not (konkluzja))
   =>
   (assert (konkluzja (model datsun-240z))))

(defrule car-volvo-240
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc szwedzka-cegla))
   (not (konkluzja))
   =>
   (assert (konkluzja (model volvo-240))))

;;; --- Gałąź 3: Esteta (Styl) ---

(defrule car-mercedes-benz-600
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc afrykanski-dyktator))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mercedes-benz-600))))

(defrule car-nsu-prinz
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc corvair-w-skali-3-4))
   (not (konkluzja))
   =>
   (assert (konkluzja (model nsu-prinz))))

(defrule car-cadillac-eldorado-59
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc ojciec-szefa-bucka-rogersa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model cadillac-eldorado-59))))

(defrule car-chevy-bel-air-57
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc chrom-i-krzykliwe-koszule))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-bel-air-57))))

(defrule car-opel-gt
   (profil (kategoria esteta))
   (cecha (atrybut Q_WOLNE_ALE_SZYBKIE_CECHY) (wartosc niemiecki-mini-corvette))
   (not (konkluzja))
   =>
   (assert (konkluzja (model opel-gt))))

(defrule car-vw-karmann-ghia
   (profil (kategoria esteta))
   (cecha (atrybut Q_WOLNE_ALE_SZYBKIE_CECHY) (wartosc wlosko-niemiecki-klasyk))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-karmann-ghia))))

(defrule car-renault-floride
   (profil (kategoria esteta))
   (cecha (atrybut Q_WOLNE_ALE_SZYBKIE_CECHY) (wartosc francuski-kabriolet))
   (not (konkluzja))
   =>
   (assert (konkluzja (model renault-floride))))

(defrule car-anything-pre-wwi
   (profil (kategoria esteta))
   (cecha (atrybut Q_CZY_PACKARD) (wartosc przedwojenny-mosiadz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model anything-pre-wwi))))

(defrule car-cord-812
   (profil (kategoria esteta))
   (cecha (atrybut Q_CZY_PACKARD) (wartosc art-deco-przedni-naped))
   (not (konkluzja))
   =>
   (assert (konkluzja (model cord-812))))

(defrule car-citroen-ds
   (profil (kategoria esteta))
   (cecha (atrybut Q_MUZEUM_TYP) (wartosc kosmiczna-hydropneumatyka))
   (not (konkluzja))
   =>
   (assert (konkluzja (model citroen-ds))))

(defrule car-lamborghini-miura
   (profil (kategoria esteta))
   (cecha (atrybut Q_MUZEUM_TYP) (wartosc pierwszy-supersamochod))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lamborghini-miura))))

(defrule car-ford-mustang
   (profil (kategoria esteta))
   (cecha (atrybut Q_WOLE_PCHAC_CHEVY) (wartosc nie-zostaje-przy-fordzie))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-mustang))))

(defrule car-chevy-camaro
   (profil (kategoria esteta))
   (cecha (atrybut Q_WOLE_PCHAC_CHEVY) (wartosc tak-wole-chevy))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-camaro))))

(defrule car-amc-amx
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc zgubilem-czapke))
   (not (konkluzja))
   =>
   (assert (konkluzja (model amc-amx))))

;;; --- Gałąź 4: Poszukiwacz duszy ---

(defrule car-sunbeam-tiger
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_PRAWDZIWA_PREDKOSC_STYL) (wartosc nienawidze-bezpieczenstwa-v8))
   (not (konkluzja))
   =>
   (assert (konkluzja (model sunbeam-tiger))))

(defrule car-jaguar-e-type
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_JAK_ZGINAC) (wartosc przelacznik-wycieraczek))
   (not (konkluzja))
   =>
   (assert (konkluzja (model jaguar-e-type))))

(defrule car-ferrari-testarossa
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_JAK_ZGINAC) (wartosc w-plomieniach-chwaly))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ferrari-testarossa))))

(defrule car-camaro-iroc-z
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_DRZEWO_AUTO) (wartosc lata-80-iroc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model camaro-iroc-z))))

(defrule car-plymouth-road-runner
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_DRZEWO_AUTO) (wartosc klasyczny-muscle-mopar))
   (not (konkluzja))
   =>
   (assert (konkluzja (model plymouth-road-runner))))

(defrule car-porsche-spyder
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_JAK_ZGINAC) (wartosc brak-talentu-urwisko))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-spyder))))

(defrule car-lancia-stratos
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_KIM_JESTES_WRAZENIE) (wartosc rajdowy-duch-duke))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lancia-stratos))))

(defrule car-lamborghini-countach
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_PLAKATY_CECHY) (wartosc lata-80-klin))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lamborghini-countach))))

(defrule car-ferrari-250-gto
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_PLAKATY_CECHY) (wartosc klasyczna-ikona-v12))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ferrari-250-gto))))

(defrule car-vw-golf-gti-mk1
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc niemiecki-hot-hatch))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-golf-gti-mk1))))

(defrule car-honda-crx
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc japonski-hot-hatch))
   (not (konkluzja))
   =>
   (assert (konkluzja (model honda-crx))))

(defrule car-mini-cooper
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc brytyjski-gokart))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mini-cooper))))

(defrule car-datsun-510
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc japonski-sedan-klasyk))
   (not (konkluzja))
   =>
   (assert (konkluzja (model datsun-510))))

(defrule car-dodge-omni-glh
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc amerykanski-sleeper))
   (not (konkluzja))
   =>
   (assert (konkluzja (model dodge-omni-glh))))

(defrule car-ac-cobra
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_REPLIKA_TYP) (wartosc brytyjsko-amerykanski-potwor))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ac-cobra))))

(defrule car-porsche-356-speedster
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_REPLIKA_TYP) (wartosc niemiecki-roadster))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-356-speedster))))

(defrule car-fox-body-mustang-combo
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc halas-i-dym))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc szacunek-na-osiedlu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model fox-body-mustang))))

(defrule car-fox-body-mustang-single
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc szacunek-na-osiedlu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model fox-body-mustang))))

(defrule car-ford-mustang-mach-1-combo
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc halas-i-dym))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc klasyczny-pony-car))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-mustang-mach-1))))

(defrule car-chevy-c3-corvette
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc amerykanska-ikona-z-tworzywa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-c3-corvette))))

(defrule car-ford-mustang-mach-1-default
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc klasyczny-pony-car))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-mustang-mach-1))))

(defrule car-ford-mustang-mach-1-smoke
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZEGO_OD_OPON) (wartosc halas-i-dym))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-mustang-mach-1))))

(defrule car-mazda-rx-7
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_JAKA_INNOWACJA) (wartosc wirujace-trojkaty-wankel))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mazda-rx-7))))

(defrule car-mercedes-benz-300td
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_JAKA_INNOWACJA) (wartosc olej-smazalniczy))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mercedes-benz-300td))))

(defrule car-porsche-912
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SILNIK_Z_TYLU_TYP) (wartosc niemiecki-klasyk-4-cyl))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-912))))

(defrule car-renault-alpine
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SILNIK_Z_TYLU_TYP) (wartosc francuski-rajdowy-klasyk))
   (not (konkluzja))
   =>
   (assert (konkluzja (model renault-alpine))))

(defrule car-saab-96
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_JAKA_INNOWACJA) (wartosc mysleli-ze-buduja-samolot))
   (not (konkluzja))
   =>
   (assert (konkluzja (model saab-96))))

(defrule car-amphicar
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_DZIWACTWA_TYP) (wartosc wjechac-z-molo-do-wody))
   (not (konkluzja))
   =>
   (assert (konkluzja (model amphicar))))

(defrule car-bmw-isetta
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_MIKROSAMOCHOD_CECHY) (wartosc drzwi-z-przodu))
   (not (konkluzja))
   =>
   (assert (konkluzja (model bmw-isetta))))

(defrule car-messerschmitt-kabinroller
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_MIKROSAMOCHOD_CECHY) (wartosc kokpit-mysliwca))
   (not (konkluzja))
   =>
   (assert (konkluzja (model messerschmitt-kabinroller))))

(defrule car-subaru-360
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_MIKROSAMOCHOD_CECHY) (wartosc japonski-maluch))
   (not (konkluzja))
   =>
   (assert (konkluzja (model subaru-360))))

(defrule car-nash-metropolitan
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_DZIWACTWA_TYP) (wartosc duchy-43-klawnow))
   (not (konkluzja))
   =>
   (assert (konkluzja (model nash-metropolitan))))

(defrule car-plymouth-fury
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZYSTE_ZLO_TYP) (wartosc opetany-klasyk-lat-50))
   (not (konkluzja))
   =>
   (assert (konkluzja (model plymouth-fury))))

(defrule car-buick-gnx
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CZYSTE_ZLO_TYP) (wartosc czarny-turbopotwor-lat-80))
   (not (konkluzja))
   =>
   (assert (konkluzja (model buick-gnx))))

(defrule car-ford-crown-vic
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SLUZBOWY_TYP) (wartosc ford-radiowoz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ford-crown-vic))))

(defrule car-dodge-monaco
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SLUZBOWY_TYP) (wartosc mopar-radiowoz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model dodge-monaco))))

(defrule car-chevy-caprice
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SLUZBOWY_TYP) (wartosc chevy-radiowoz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-caprice))))

(defrule car-lincoln-town-car
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_KANAPA_TYP) (wartosc klasyczny-krazownik-rwd))
   (not (konkluzja))
   =>
   (assert (konkluzja (model lincoln-town-car))))

(defrule car-olds-toronado
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_KANAPA_TYP) (wartosc wielka-szybka-kanapa-fwd))
   (not (konkluzja))
   =>
   (assert (konkluzja (model olds-toronado))))

(defrule car-audi-100
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_KANAPA_TYP) (wartosc niemiecki-z-mylacymi-pedalami))
   (not (konkluzja))
   =>
   (assert (konkluzja (model audi-100))))

(defrule car-delorean-dmc-12
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc gwiazda-filmowa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model delorean-dmc-12))))

(defrule car-volvo-p1800
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc milion-mil-na-elektryce-lucasa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model volvo-p1800))))