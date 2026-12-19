(deftemplate father-of
   (slot father)
   (slot child)
)

(deftemplate mother-of
   (slot mother)
   (slot child)
)

(deftemplate parents-of
   (slot child)
   (multislot parents)
)

(deftemplate person-info
   (slot name)
   (slot role (allowed-values father mother son daughter))
   (slot gender (allowed-values male female))
)

(deffacts family-statements
   (father-of (father Tom) (child John))
   (mother-of (mother Susan) (child John))
   (parents-of (child John) (parents Tom Susan))
   (person-info (name Tom) (role father) (gender male))
   (person-info (name Susan) (role mother) (gender female))
   (person-info (name John) (role son) (gender male))
)


(defrule rule-1-father
   (declare (salience 90))
   (father-of (father ?f) (child ?c))
   =>
   (printout t "The father of " ?c " is " ?f "." crlf)
)

(defrule rule-2-mother
   (declare (salience 80))
   (mother-of (mother ?m) (child ?c))
   =>
   (printout t "The mother of " ?c " is " ?m "." crlf)
)

(defrule rule-3-parents
   (declare (salience 70))
   (parents-of (child ?c) (parents ?p1 ?p2))
   =>
   (printout t "The parents of " ?c " are " ?p1 " and " ?p2 "." crlf)
)

(defrule rule-4-tom-role
   (declare (salience 60))
   (person-info (name Tom) (role ?r))
   =>
   (printout t "Tom is a " ?r "." crlf)
)

(defrule rule-5-susan-role
   (declare (salience 50))
   (person-info (name Susan) (role ?r))
   =>
   (printout t "Susan is a " ?r "." crlf)
)

(defrule rule-6-john-role
   (declare (salience 40))
   (person-info (name John) (role ?r))
   =>
   (printout t "John is a " ?r "." crlf)
)

(defrule rule-7-tom-gender
   (declare (salience 30))
   (person-info (name Tom) (gender ?g))
   =>
   (printout t "Tom is a " ?g "." crlf)
)

(defrule rule-8-susan-gender
   (declare (salience 20))
   (person-info (name Susan) (gender ?g))
   =>
   (printout t "Susan is a " ?g "." crlf)
)

(defrule rule-9-john-gender
   (declare (salience 10))
   (person-info (name John) (gender ?g))
   =>
   (printout t "John is a " ?g "." crlf)
)