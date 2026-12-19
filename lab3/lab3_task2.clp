(deftemplate star
   (slot name)
   (slot spectral-class (allowed-values O B A F G K M))
   (slot magnitude (type INTEGER))
   (slot distance (type NUMBER))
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
   (printout t "=== Зірки спектрального класу " ?c " ===" crlf)
)

(defrule find-by-class
   (declare (salience 30))
   (query-class ?c)
   (star (name ?n) (spectral-class ?c))
   =>
   (printout t "  - " ?n crlf)
)

(defrule header-by-magnitude
   (declare (salience 25))
   (query-magnitude ?m)
   =>
   (printout t crlf "=== Зірки з величиною " ?m " ===" crlf)
)

(defrule find-by-magnitude
   (declare (salience 20))
   (query-magnitude ?m)
   (star (name ?n) (magnitude ?m))
   =>
   (printout t "  - " ?n crlf)
)

(defrule header-by-both
   (declare (salience 15))
   (query-class ?c)
   (query-magnitude ?m)
   =>
   (printout t crlf "=== Зірки класу " ?c " та величини " ?m " ===" crlf)
)

(defrule find-by-both
   (declare (salience 10))
   (query-class ?c)
   (query-magnitude ?m)
   (star (name ?n) (spectral-class ?c) (magnitude ?m) (distance ?d))
   =>
   (printout t "  - " ?n " (відстань від Землі: " ?d " св. років)" crlf)
)