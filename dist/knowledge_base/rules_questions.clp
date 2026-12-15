;;; =========================================================================
;;; REGUŁY DIALOGU KONTEKSTOWEGO (aktywacja pytań na podstawie faktów)
;;; =========================================================================

(defrule q-start-cel-zakupu
   (not (cecha (atrybut Q_CEL_ZAKUPU)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CEL_ZAKUPU))))

;;; --- GAŁĄŹ 1: Nuda niezawodnością ---

(defrule q-dlaczego-nuda
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc nuda-niezawodnosci))
   (not (cecha (atrybut Q_DLACZEGO_NUDA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_DLACZEGO_NUDA))))

(defrule q-czy-proste
   (cecha (atrybut Q_DLACZEGO_NUDA) (wartosc jak-dzialaja))
   (not (cecha (atrybut Q_CZY_PROSTE)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_PROSTE))))

(defrule q-proste-preferencje
   (cecha (atrybut Q_CZY_PROSTE) (wartosc tak-proste))
   (not (cecha (atrybut Q_PROSTE_PREFERENCJE)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PROSTE_PREFERENCJE))))

(defrule q-czy-szybkie-awaryjne
   (cecha (atrybut Q_DLACZEGO_NUDA) (wartosc lawety-i-pobocza))
   (not (cecha (atrybut Q_CZY_SZYBKIE_AWARYJNE)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_SZYBKIE_AWARYJNE))))



;;; --- GAŁĄŹ 2: Manifest / deklaracja ---

(defrule q-jaki-manifest
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc manifest))
   (not (cecha (atrybut Q_JAKI_MANIFEST)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAKI_MANIFEST))))

(defrule q-amerykanski-dziwak-typ
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc amerykanski-dziwak))
   (not (cecha (atrybut Q_AMERYKANSKI_DZIWAK_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_AMERYKANSKI_DZIWAK_TYP))))

(defrule q-powazne-prowadzenie-cechy
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc powazne-prowadzenie))
   (not (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_POWAZNE_PROWADZENIE_CECHY))))

(defrule q-portfel-oszczednosc
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc portfel-na-lancuchu))
   (not (cecha (atrybut Q_PORTFEL_OSZCZEDNOSC)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PORTFEL_OSZCZEDNOSC))))

(defrule q-nikt-nie-zna-typ
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc nikt-nie-zna))
   (not (cecha (atrybut Q_NIKT_NIE_ZNA_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_NIKT_NIE_ZNA_TYP))))

(defrule q-czy-szybszy-dwa-bagazniki
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc dwa-bagazniki))
   (not (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_SZYBSZY_DWA_BAGAZNIKI))))

(defrule q-jeszcze-szybszy
   (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI) (wartosc tak-troche-szybszy))
   (not (cecha (atrybut Q_JESZCZE_SZYBSZY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JESZCZE_SZYBSZY))))

(defrule q-subkultura-cechy
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc wielka-subkultura))
   (not (cecha (atrybut Q_SUBKULTURA_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_SUBKULTURA_CECHY))))

;;; --- GAŁĄŹ 3: Styl ---

(defrule q-rodzaj-stylu
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc styl))
   (not (cecha (atrybut Q_RODZAJ_STYLU)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_RODZAJ_STYLU))))

(defrule q-wolne-ale-szybkie-cechy
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc wolne-wygladajace-na-szybkie))
   (not (cecha (atrybut Q_WOLNE_ALE_SZYBKIE_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_WOLNE_ALE_SZYBKIE_CECHY))))

(defrule q-czy-packard
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc mosiadz-i-latarnie))
   (not (cecha (atrybut Q_CZY_PACKARD)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_PACKARD))))

(defrule q-muzeum-typ
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc godne-muzeum))
   (not (cecha (atrybut Q_MUZEUM_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_MUZEUM_TYP))))

(defrule q-wole-pchac-chevy
   (cecha (atrybut Q_RODZAJ_STYLU) (wartosc bohater-klasy-robotniczej))
   (not (cecha (atrybut Q_WOLE_PCHAC_CHEVY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_WOLE_PCHAC_CHEVY))))

(defrule q-czego-od-opon
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc opony-dym-i-halas))
   (not (cecha (atrybut Q_CZEGO_OD_OPON)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZEGO_OD_OPON))))

;;; --- GAŁĄŹ 4: Brak duszy w nowych autach ---

(defrule q-co-oznacza-dusza
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (not (cecha (atrybut Q_CO_OZNACZA_DUSZA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CO_OZNACZA_DUSZA))))

(defrule q-dziwactwa-typ
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc ekscentrycznosc-i-dziwactwa))
   (not (cecha (atrybut Q_DZIWACTWA_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_DZIWACTWA_TYP))))

(defrule q-mikrosamochod-cechy
   (cecha (atrybut Q_DZIWACTWA_TYP) (wartosc mikrosamochod-dziwadlo))
   (not (cecha (atrybut Q_MIKROSAMOCHOD_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_MIKROSAMOCHOD_CECHY))))

(defrule q-czyste-zlo-typ
   (cecha (atrybut Q_DZIWACTWA_TYP) (wartosc czyste-zlo))
   (not (cecha (atrybut Q_CZYSTE_ZLO_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZYSTE_ZLO_TYP))))

(defrule q-praca-lub-kanapa
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc uczciwa-praca-lub-kanapa))
   (not (cecha (atrybut Q_PRACA_LUB_KANAPA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PRACA_LUB_KANAPA))))

(defrule q-sluzbowy-typ
   (cecha (atrybut Q_PRACA_LUB_KANAPA) (wartosc glina-lub-taksowka))
   (not (cecha (atrybut Q_SLUZBOWY_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_SLUZBOWY_TYP))))

(defrule q-kanapa-typ
   (cecha (atrybut Q_PRACA_LUB_KANAPA) (wartosc jazda-jak-na-kanapie))
   (not (cecha (atrybut Q_KANAPA_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_KANAPA_TYP))))

(defrule q-jaka-innowacja
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc nowatorska-technika))
   (not (cecha (atrybut Q_JAKA_INNOWACJA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAKA_INNOWACJA))))

(defrule q-silnik-z-tylu-typ
   (cecha (atrybut Q_JAKA_INNOWACJA) (wartosc silnik-w-zlym-miejscu))
   (not (cecha (atrybut Q_SILNIK_Z_TYLU_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_SILNIK_Z_TYLU_TYP))))

;;; --- GAŁĄŹ 5: Prędkość i niebezpieczeństwo ---

(defrule q-prawdziwa-predkosc-styl
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc predkosc-niebezpieczenstwo))
   (not (cecha (atrybut Q_PRAWDZIWA_PREDKOSC_STYL)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PRAWDZIWA_PREDKOSC_STYL))))

(defrule q-jak-zginac
   (cecha (atrybut Q_PRAWDZIWA_PREDKOSC_STYL) (wartosc mam-zyczenie-smierci))
   (not (cecha (atrybut Q_JAK_ZGINAC)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAK_ZGINAC))))

(defrule q-drzewo-auto
   (cecha (atrybut Q_JAK_ZGINAC) (wartosc auto-drzewo-amerykanskie))
   (not (cecha (atrybut Q_DRZEWO_AUTO)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_DRZEWO_AUTO))))

(defrule q-kim-jestes-wrazenie
   (cecha (atrybut Q_PRAWDZIWA_PREDKOSC_STYL) (wartosc kocham-predkosc-pieniadze))
   (not (cecha (atrybut Q_KIM_JESTES_WRAZENIE)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_KIM_JESTES_WRAZENIE))))

(defrule q-plakaty-cechy
   (cecha (atrybut Q_KIM_JESTES_WRAZENIE) (wartosc plakaty-z-dziecinstwa))
   (not (cecha (atrybut Q_PLAKATY_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PLAKATY_CECHY))))

(defrule q-replika-typ
   (cecha (atrybut Q_KIM_JESTES_WRAZENIE) (wartosc czy-to-replika))
   (not (cecha (atrybut Q_REPLIKA_TYP)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_REPLIKA_TYP))))

(defrule q-jaka-podrobka
   (cecha (atrybut Q_PRAWDZIWA_PREDKOSC_STYL) (wartosc podrobki-sa-git))
   (not (cecha (atrybut Q_JAKA_PODROBKA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAKA_PODROBKA))))










