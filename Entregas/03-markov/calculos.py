"""Comprobaciones de la entrega 3. Ejecutar con Python 3 y SymPy."""

import argparse

from sympy import Matrix, Rational, eye, ones


def distribucion_fija(P):
    """Normaliza un vector de la base del núcleo de P transpuesta menos I."""
    vector = (P.T - eye(P.rows)).nullspace()[0]
    return vector.T / sum(vector)


def clasificacion():
    regulares = {
        "c": Matrix([[7, 3], [4, 6]]) / 10,
        "d": Matrix([[9, 0, 1], [6, 2, 2], [0, 6, 4]]) / 10,
        "g": Matrix([[8, 2, 0], [2, 4, 4], [0, 3, 7]]) / 10,
        "j": Matrix([[5, 1, 3, 1], [10, 0, 0, 0], [2, 1, 7, 0], [0, 0, 10, 0]]) / 10,
    }
    bloques_transitorios = {
        "a": Matrix([[8]]) / 10,
        "f": Matrix([[25, 5], [50, 30]]) / 100,
        "h": Matrix([[4, 0, 2], [1, 8, 1], [2, 0, 1]]) / 10,
        "k": Matrix([[2, 4, 1], [2, 4, 1], [1, 2, 3]]) / 10,
    }
    print("Cadenas regulares")
    for caso, P in regulares.items():
        m = next(k for k in range(1, 4) if min(P**k) > 0)
        pi = distribucion_fija(P)
        assert pi * P == pi and sum(pi) == 1
        print(f"({caso})  min(P^{m}) = {min(P**m)}    pi = {list(pi)}")
    print("\nCadenas absorbentes con estados transitorios")
    for caso, Q in bloques_transitorios.items():
        N = (eye(Q.rows) - Q).inv()
        assert (eye(Q.rows) - Q) * N == eye(Q.rows)
        print(f"({caso})  (I-Q)^(-1) = {N.tolist()}")


def laberinto_y_barberia():
    mitad = Rational(1, 2)
    tercio = Rational(1, 3)
    Q = Matrix([[0, mitad, 0, 0], [tercio, 0, tercio, tercio],
                [0, 1, 0, 0], [0, mitad, 0, 0]])
    R = Matrix([[mitad, 0], [0, 0], [0, 0], [0, mitad]])
    # La abertura D-E solo interviene en la lectura del solucionario.
    for puerta_de in (True, False):
        if puerta_de:
            Q_modelo, R_modelo = Q.copy(), R.copy()
            Q_modelo[2, :] = Matrix([[0, mitad, 0, mitad]])
            Q_modelo[3, :] = Matrix([[0, tercio, tercio, 0]])
            R_modelo[3, 1] = tercio
        else:
            Q_modelo, R_modelo = Q, R

        N = (eye(4) - Q_modelo).inv()
        H = N * R_modelo
        t = N * ones(4, 1)
        assert t == ones(4, 1) + Q_modelo * t
        assert H == R_modelo + Q_modelo * H and H * ones(2, 1) == ones(4, 1)
        lectura = "solucionario" if puerta_de else "figura"
        print(f"Laberinto ({lectura}), orden B, C, D, E")
        print("N[D,C], t[E], H[C,A], H[E,F] =", [N[2, 1], t[3], H[1, 0], H[3, 1]])
        print("Entradas intermedias desde E  =", t[3] - 1)

    llegadas = [Rational(p, 10) for p in (2, 5, 2, 1)]
    P = Matrix.zeros(4)
    for i in range(4):
        for a, probabilidad in enumerate(llegadas):
            j = min(3, max(0, i - 1) + a)
            P[i, j] += probabilidad
    v = Matrix([[mitad, mitad, 0, 0]])
    pi = distribucion_fija(P)
    assert P * ones(4, 1) == ones(4, 1) and min(P**3) > 0
    assert pi * P == pi and sum(pi) == 1
    print("\nBarbería     estados 0, 1, 2, 3")
    print("P =")
    for fila in P.tolist():
        print("   ", fila)
    print("v * P   =", list(v * P))
    print("v * P^2 =", list(v * P**2))
    print("pi      =", list(pi))
    print("pi * P == pi  ->", pi * P == pi)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ejercicios", nargs="?", choices=["2", "31-9"])
    ejercicios = parser.parse_args().ejercicios
    if ejercicios in (None, "2"):
        clasificacion()
    if ejercicios in (None, "31-9"):
        laberinto_y_barberia()
