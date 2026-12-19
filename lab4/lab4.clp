(deftemplate star
   (slot name)
   (slot spectral-class (allowed-values O B A F G K M))
   (slot magnitude (type INTEGER))
   (slot distance (type NUMBER))
)

(deffunction get-class-description (?class)
   (switch ?class
      (case O then "сині зірки, > 37 000 F")
      (case B then "біло-блакитні зірки, 17 001 - 37 000 F")
      (case A then "білі зірки, 12 501 - 17 000 F")
      (case F then "жовто-білі зірки, 10 301 - 12 500 F")
      (case G then "жовті зірки, 8 001 - 10 300 F")
      (case K then "помаранчеві зірки, 5 501 - 8 000 F")
      (case M then "червоні зірки, <= 5 500 F")
      (default "невідомий клас")
   )
)

(deffunction print-section-header (?title $?details)
   (printout t crlf "=== " ?title)
   (if (> (length$ ?details) 0) then
      (printout t " [" (implode$ ?details) "]")
   )
   (printout t " ===" crlf)
)

(deffunction print-star-item (?name ?dist)
   (if (> ?dist 0) then
      (printout t "  * " ?name " — відстань від Землі: " ?dist " св. років" crlf)
   else
      (printout t "  * " ?name crlf)
   )
)

(deffacts bright-stars
   (star (name Sirius)      (spectral-class A) (magnitude 1)  (distance 8.8))
   (star (name Canopus)     (spectral-class F) (magnitude -3) (distance 98))
   (star (name Arcturus)    (spectral-class K) (magnitude 0)  (distance 36))
   (star (name Vega)        (spectral-class A) (magnitude 1)  (distance 26))
   (star (name Capella)     (spectral-class G) (magnitude -1) (distance 46))
   (star (name Rigel)       (spectral-class B) (magnitude -7) (distance 880))
   (star (name Procyon)     (spectral-class F) (magnitude 3)  (distance 11))
   (star (name Betelgeuse)  (spectral-class M) (magnitude -5) (distance 490))
   (star (name Altair)      (spectral-class A) (magnitude 2)  (distance 16))
   (star (name Aldebaran)   (spectral-class K) (magnitude -1) (distance 68))
   (star (name Spica)       (spectral-class B) (magnitude -3) (distance 300))
   (star (name Antares)     (spectral-class M) (magnitude -4) (distance 250))
   (star (name Pollux)      (spectral-class K) (magnitude 1)  (distance 35))
   (star (name Deneb)       (spectral-class A) (magnitude -7) (distance 1630))
)

(defrule header-by-class
   (declare (salience 35))
   (query-class ?c)
   =>
   (print-section-header "Зірки спектрального класу" ?c (get-class-description ?c))
)

(defrule find-by-class
   (declare (salience 30))
   (query-class ?c)
   (star (name ?n) (spectral-class ?c))
   =>
   (print-star-item ?n 0)
)

(defrule header-by-magnitude
   (declare (salience 25))
   (query-magnitude ?m)
   =>
   (print-section-header "Зірки з величиною" ?m)
)

(defrule find-by-magnitude
   (declare (salience 20))
   (query-magnitude ?m)
   (star (name ?n) (magnitude ?m))
   =>
   (print-star-item ?n 0)
)

(defrule header-by-both
   (declare (salience 15))
   (query-class ?c)
   (query-magnitude ?m)
   =>
   (print-section-header "Зірки класу та величини" ?c ?m)
)

(defrule find-by-both
   (declare (salience 10))
   (query-class ?c)
   (query-magnitude ?m)
   (star (name ?n) (spectral-class ?c) (magnitude ?m) (distance ?d))
   =>
   (print-star-item ?n ?d)
)