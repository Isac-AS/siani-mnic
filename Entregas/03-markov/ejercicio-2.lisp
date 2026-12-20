;;;; Cadenas de Markov, ejercicio 2. Common Lisp sin dependencias externas.
;;;; Carga este fichero en SLY y llama a (markov-ejercicio-2:resolver-ejercicio-2).

(defpackage #:markov-ejercicio-2
  (:use #:cl)
  (:export #:*matrices* #:resolver-apartado #:resolver-ejercicio-2))

(in-package #:markov-ejercicio-2)

(defparameter *matrices*
  '((:a (1 0)
        (1/5 4/5))
    (:b (1 0)
        (0 1))
    (:c (7/10 3/10)
        (2/5 3/5))
    (:d (9/10 0 1/10)
        (3/5 1/5 1/5)
        (0 3/5 2/5))
    (:e (4/5 0 1/5)
        (0 1 0)
        (9/10 0 1/10))
    (:f (1/4 1/20 7/10)
        (1/2 3/10 1/5)
        (0 0 1))
    (:g (4/5 1/5 0)
        (1/5 2/5 2/5)
        (0 3/10 7/10))
    (:h (2/5 0 2/5 1/5)
        (1/10 4/5 0 1/10)
        (0 0 1 0)
        (1/5 0 7/10 1/10))
    (:i (4/5 1/5 0 0)
        (3/10 7/10 0 0)
        (0 0 9/10 1/10)
        (0 0 2/5 3/5))
    (:j (1/2 1/10 3/10 1/10)
        (1 0 0 0)
        (1/5 1/10 7/10 0)
        (0 0 1 0))
    (:k (1/5 3/10 2/5 1/10)
        (0 1 0 0)
        (1/5 3/10 2/5 1/10)
        (1/10 2/5 1/5 3/10))
    (:l (9/10 0 1/10 0)
        (1/10 3/5 1/10 1/5)
        (3/10 0 7/10 0)
        (0 0 0 1)))
  "Alist con las matrices del enunciado, representadas como listas de filas.")

(defun transponer (matriz)
  (when matriz (apply #'mapcar #'list matriz)))

(defun producto (a b)
  (let ((columnas (transponer b)))
    (loop for fila in a collect
      (loop for columna in columnas collect
        (reduce #'+ (mapcar #'* fila columna))))))

(defun identidad (n)
  (loop for i below n collect
    (loop for j below n collect (if (= i j) 1 0))))

(defun diferencia (a b)
  (mapcar (lambda (fila-a fila-b) (mapcar #'- fila-a fila-b)) a b))

(defun resolver-sistema (a b)
  "Resuelve AX = B por Gauss-Jordan. A y B son listas de filas; A es cuadrada."
  (let* ((n (length a))
         (filas (coerce (mapcar #'append a b) 'vector)))
    ;; Reduce el bloque izquierdo de [A | B] a I. El derecho queda como X.
    (dotimes (columna n)
      (let ((pivote (loop for i from columna below n
                          unless (zerop (nth columna (aref filas i))) return i)))
        (unless pivote (error "El sistema no tiene una solución única."))
        (rotatef (aref filas columna) (aref filas pivote)))
      (let* ((fila (aref filas columna))
             (divisor (nth columna fila))
             (normalizada (mapcar (lambda (x) (/ x divisor)) fila)))
        (setf (aref filas columna) normalizada)
        (dotimes (i n)
          (unless (= i columna)
            (let* ((otra (aref filas i))
                   (factor (nth columna otra)))
              (unless (zerop factor)
                (setf (aref filas i)
                      (mapcar (lambda (x y) (- x (* factor y)))
                              otra normalizada))))))))
    (map 'list (lambda (fila) (nthcdr n fila)) filas)))

(defun distribucion-estacionaria (p)
  (let* ((n (length p))
         (a (diferencia (transponer p) (identidad n)))
         (b (loop for i below n collect (list (if (= i (1- n)) 1 0)))))
    ;; Sustituye una ecuación de P^T x = x por la condición suma(x) = 1.
    (setf (car (last a)) (make-list n :initial-element 1))
    (mapcar #'first (resolver-sistema a b))))

(defun exponente-regular (p)
  "Devuelve el primer m con P^m positiva, o NIL si no existe."
  (loop with vistos = nil
        for exponente from 1
        for potencia = p then (producto potencia p)
        for soporte = (mapcar (lambda (fila) (mapcar #'plusp fila)) potencia)
        do (when (every (lambda (fila) (every #'identity fila)) soporte)
             (return exponente))
           ;; Sin entradas negativas, los ceros de la próxima potencia dependen
           ;; solo de este patrón y de P. Si se repite, se ha entrado en un ciclo.
           (when (member soporte vistos :test #'equal) (return nil))
           (push soporte vistos)))

(defun indices-absorbentes (p)
  (loop for fila in p for i from 0 when (= 1 (nth i fila)) collect i))

(defun indices-sin-acceso (p absorbentes)
  "Devuelve los índices desde los que no se alcanza un estado absorbente."
  (let* ((indices (loop for i below (length p) collect i))
         (alcanzan absorbentes))
    ;; Recorre las transiciones hacia atrás, empezando en los absorbentes.
    (loop for nuevos = (loop for fila in p for i from 0
                             when (and (not (member i alcanzan))
                                       (some (lambda (j) (plusp (nth j fila))) alcanzan))
                               collect i)
          while nuevos do (setf alcanzan (append alcanzan nuevos)))
    (remove-if (lambda (i) (member i alcanzan)) indices)))

(defun matriz-fundamental (p transitorios)
  (let* ((q (loop for i in transitorios collect
              (loop for j in transitorios collect (nth j (nth i p)))))
         (id (identidad (length q))))
    ;; Resuelve (I - Q)N = I. Sin transitorios, devuelve NIL (matriz 0 x 0).
    (resolver-sistema (diferencia id q) id)))

(defun resolver-apartado (letra)
  "Resuelve un apartado identificado por una clave como :C; devuelve una plist."
  (let* ((entrada (or (assoc letra *matrices*) (error "No existe el apartado ~S." letra)))
         (p (cdr entrada))
         (absorbentes (indices-absorbentes p)))
    (if absorbentes
        (let ((sin-acceso (indices-sin-acceso p absorbentes)))
          (if sin-acceso
              (list :clase :ninguna :sin-acceso (mapcar #'1+ sin-acceso))
              (let ((transitorios (loop for i below (length p)
                                        unless (member i absorbentes) collect i)))
                (list :clase :absorbente :transitorios (mapcar #'1+ transitorios)
                      :fundamental (matriz-fundamental p transitorios)))))
        (let ((exponente (exponente-regular p)))
          (if exponente
              (list :clase :regular :exponente exponente
                    :estacionaria (distribucion-estacionaria p))
              (list :clase :ninguna))))))

(defun resolver-ejercicio-2 (&optional (salida *standard-output*))
  "Imprime la clasificación y los resultados exactos de los doce apartados."
  (format salida "Ejercicio 2. Cadenas de Markov~%")
  (dolist (entrada *matrices*)
    (let* ((letra (car entrada))
           (resultado (resolver-apartado letra)))
      (format salida "~%(~(~A~)) " letra)
      (ecase (getf resultado :clase)
        (:regular
         (format salida "Regular: P^~D tiene todas las entradas positivas.~%  pi = ~A~%"
                 (getf resultado :exponente) (getf resultado :estacionaria)))
        (:absorbente
         (let ((estados (getf resultado :transitorios)))
           (if estados
               (progn
                 (format salida "Absorbente. Estados transitorios: ~A.~%  N:~%" estados)
                 (dolist (fila (getf resultado :fundamental))
                   (format salida "    ~{~7@A~}~%" fila)))
               (format salida "Absorbente. Sin estados transitorios; N es de tamaño 0 x 0.~%"))))
        (:ninguna
         (let ((estados (getf resultado :sin-acceso)))
           (if estados
               (format salida "Ni regular ni absorbente. Sin acceso a absorción desde: ~A.~%" estados)
               (format salida "Ni regular ni absorbente. No hay absorbentes ni potencias positivas.~%")))))))
  (values))
