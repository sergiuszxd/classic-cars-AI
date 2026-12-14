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
   (cecha (atrybut Q_DLACZEGO_NUDA) (wartosc przygody-na-poboczu))
   (not (cecha (atrybut Q_CZY_SZYBKIE_AWARYJNE)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_SZYBKIE_AWARYJNE))))

(defrule q-portfel-oszczednosc
   (cecha (atrybut Q_DLACZEGO_NUDA) (wartosc oszczedny-budzet))
   (not (cecha (atrybut Q_PORTFEL_OSZCZEDNOSC)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_PORTFEL_OSZCZEDNOSC))))

;;; --- GAŁĄŹ 2: Manifest / indywidualizm ---

(defrule q-jaki-manifest
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc manifest))
   (not (cecha (atrybut Q_JAKI_MANIFEST)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAKI_MANIFEST))))

(defrule q-powazne-prowadzenie-cechy
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc powazne-prowadzenie))
   (not (cecha (atrybut Q_POWAZNE_PROWADZENIE_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_POWAZNE_PROWADZENIE_CECHY))))

(defrule q-czy-szybszy-dwa-bagazniki
   (cecha (atrybut Q_JAKI_MANIFEST) (wartosc dwa-bagazniki))
   (not (cecha (atrybut Q_CZY_SZYBSZY_DWA_BAGAZNIKI)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CZY_SZYBSZY_DWA_BAGAZNIKI))))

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

;;; --- GAŁĄŹ 4: Brak duszy w nowych autach ---

(defrule q-co-oznacza-dusza
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (not (cecha (atrybut Q_CO_OZNACZA_DUSZA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CO_OZNACZA_DUSZA))))

(defrule q-sport-charakter
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc prawdziwa-predkosc))
   (not (cecha (atrybut Q_SPORT_CHARAKTER)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_SPORT_CHARAKTER))))

(defrule q-szybko-i-tanio-cechy
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc szybko-i-tanio))
   (not (cecha (atrybut Q_SZYBKO_I_TANIO_CECHY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_SZYBKO_I_TANIO_CECHY))))

(defrule q-jaka-innowacja
   (cecha (atrybut Q_CO_OZNACZA_DUSZA) (wartosc nowatorska-technika))
   (not (cecha (atrybut Q_JAKA_INNOWACJA)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_JAKA_INNOWACJA))))