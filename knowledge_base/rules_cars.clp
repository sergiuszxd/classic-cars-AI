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
;;; ETAP 2: KONKLUZJE KOŃCOWE (30 modeli samochodów)
;;; =========================================================================

;;; --- Gałąź 1: Mechaniczny purysta (9 modeli) ---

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

;;; --- Gałąź 2: Indywidualista (10 modeli) ---

(defrule car-citroen-sm
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc statek-matka-paryz))
   (not (konkluzja))
   =>
   (assert (konkluzja (model citroen-sm))))

(defrule car-vw-type-2-microbus
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc bogaty-hipis))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-type-2-microbus))))

(defrule car-tatra-t87
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc alternatywna-przyszlosc))
   (not (konkluzja))
   =>
   (assert (konkluzja (model tatra-t87))))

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

(defrule car-vw-type-iii
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI) (wartosc nie-wystarczy-vw))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-type-iii))))

(defrule car-porsche-914
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI) (wartosc tak-sportowy-targa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model porsche-914))))

(defrule car-vw-beetle
   (profil (kategoria indywidualista))
   (cecha (atrybut Q_SUBKULTURA_CECHY) (wartosc legenda-garbusa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-beetle))))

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

;;; --- Gałąź 3: Esteta (5 modeli) ---

(defrule car-mercedes-benz-600
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc luksusowa-limuzyna))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mercedes-benz-600))))

(defrule car-chevy-bel-air-57
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc chrom-i-lata-50))
   (not (konkluzja))
   =>
   (assert (konkluzja (model chevy-bel-air-57))))

(defrule car-citroen-ds
   (profil (kategoria esteta))
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc godne-muzeum))
   (not (konkluzja))
   =>
   (assert (konkluzja (model citroen-ds))))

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

;;; --- Gałąź 4: Poszukiwacz duszy (6 modeli) ---

(defrule car-delorean-dmc-12
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc gwiazda-filmowa))
   (not (konkluzja))
   =>
   (assert (konkluzja (model delorean-dmc-12))))

(defrule car-jaguar-e-type
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_SPORT_CHARAKTER) (wartosc brytyjska-elegancja-v12))
   (not (konkluzja))
   =>
   (assert (konkluzja (model jaguar-e-type))))

(defrule car-ferrari-testarossa
   (profil (kategoria adrenalina))
   (cecha (atrybut Q_SPORT_CHARAKTER) (wartosc wloskie-v12-lat-80))
   (not (konkluzja))
   =>
   (assert (konkluzja (model ferrari-testarossa))))

(defrule car-vw-golf-gti-mk1
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc niemiecki-hot-hatch))
   (not (konkluzja))
   =>
   (assert (konkluzja (model vw-golf-gti-mk1))))

(defrule car-mini-cooper
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY) (wartosc brytyjski-gokart))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mini-cooper))))

(defrule car-mazda-rx-7
   (profil (kategoria poszukiwacz-duszy))
   (cecha (atrybut Q_JAKA_INNOWACJA) (wartosc wirujace-trojkaty-wankel))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mazda-rx-7))))