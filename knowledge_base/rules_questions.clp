; Regula 1: Na starcie (gdy nie ma zadnych cech ani wyniku) zadaj pierwsze pytanie
(defrule pytaj-o-cel
   (not (cecha (atrybut Q_CEL_ZAKUPU)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_CEL_ZAKUPU))))

; Regula 2: Kontekstowa - jesli wybral "brak-duszy", zapytaj o opony
(defrule pytaj-o-opony
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (not (cecha (atrybut Q_OPONY)))
   (not (pytanie))
   (not (konkluzja))
   =>
   (assert (pytanie (id Q_OPONY))))

; Regula 3: Konkluzja wymagajaca DWÓCH zaznaczonych opcji (test wielokrotnego wyboru)
(defrule wynik-fox-body
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (cecha (atrybut Q_OPONY) (wartosc halas-dym))
   (cecha (atrybut Q_OPONY) (wartosc szacunek-osiedla))
   (not (konkluzja))
   =>
   (assert (konkluzja (model fox-body-mustang))))

; Regula 4: Konkluzja dla jednej opcji z wielokrotnego wyboru
(defrule wynik-mercedes-300td
   (cecha (atrybut Q_CEL_ZAKUPU) (wartosc brak-duszy))
   (cecha (atrybut Q_OPONY) (wartosc olej-smazalniczy))
   (not (konkluzja))
   =>
   (assert (konkluzja (model mercedes-300td))))