(deftemplate square
   (slot id)
   (slot side-length)
)

(deftemplate rectangle
   (slot id)
   (slot width)
   (slot height)
)

(deftemplate circle
   (slot id)
   (slot radius)
)

(deftemplate total-area
   (slot value)
)

(deftemplate total-perimeter
   (slot value)
)

(deftemplate area-done
   (slot id)
)

(deftemplate perim-done
   (slot id)
)

(deffacts test-8-8
   (square (id A) (side-length 3))
   (square (id B) (side-length 5))
   (rectangle (id C) (width 5) (height 7))
   (circle (id D) (radius 2))
   (circle (id E) (radius 6))
   (total-area (value 0))
   (total-perimeter (value 0))
)

(defrule area-square
   (square (id ?id) (side-length ?s))
   (not (area-done (id ?id)))
   ?f <- (total-area (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* ?s ?s))))
   (assert (area-done (id ?id)))
)

(defrule area-rectangle
   (rectangle (id ?id) (width ?w) (height ?h))
   (not (area-done (id ?id)))
   ?f <- (total-area (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* ?w ?h))))
   (assert (area-done (id ?id)))
)

(defrule area-circle
   (circle (id ?id) (radius ?r))
   (not (area-done (id ?id)))
   ?f <- (total-area (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* (pi) ?r ?r))))
   (assert (area-done (id ?id)))
)

(defrule perim-square
   (square (id ?id) (side-length ?s))
   (not (perim-done (id ?id)))
   ?f <- (total-perimeter (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* 4 ?s))))
   (assert (perim-done (id ?id)))
)

(defrule perim-rectangle
   (rectangle (id ?id) (width ?w) (height ?h))
   (not (perim-done (id ?id)))
   ?f <- (total-perimeter (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* 2 (+ ?w ?h)))))
   (assert (perim-done (id ?id)))
)

(defrule perim-circle
   (circle (id ?id) (radius ?r))
   (not (perim-done (id ?id)))
   ?f <- (total-perimeter (value ?sum))
   =>
   (modify ?f (value (+ ?sum (* 2 (pi) ?r))))
   (assert (perim-done (id ?id)))
)

(defrule print-results
   (declare (salience -10))
   (total-area (value ?a))
   (total-perimeter (value ?p))
   =>
   (printout t "Сума площ усіх фігур: " ?a crlf)
   (printout t "Сума периметрів усіх фігур: " ?p crlf)
)