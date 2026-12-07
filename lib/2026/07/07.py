from z3 import *
import re


YEAR = 2026
DAY = 7
LEVEL = 1


def solve():
    solver = Solver()

    # Chaque point possède deux coordonnées symboliques réelles.
    points = {}

    def get_point(name):
        if name not in points:
            points[name] = (
                Real(f"{name}_x"),
                Real(f"{name}_y")
            )
        return points[name]

    # Lecture des contraintes
    for line in open("/home/vital/.aoc/.cache/2026-7-input.txt"):
        line = line.strip()
        if not line:
            continue

        parts = line.split()
        name = parts[0]

        ax, ay = get_point(name)

        if parts[2] == "at":
            # Point placé à des coordonnées fixes.
            x, y = map(int, parts[3].split(","))

            solver.add(ax == x)
            solver.add(ay == y)

        elif parts[3] == "from":
            # Position relative à un autre point.
            dx, dy = map(int, parts[2].split(","))

            bx, by = get_point(parts[4])

            solver.add(ax == bx + dx)
            solver.add(ay == by + dy)

        else:
            # Point situé au milieu de deux autres points.
            bx, by = get_point(parts[3])
            cx, cy = get_point(parts[5])

            solver.add(2 * ax == bx + cx)
            solver.add(2 * ay == by + cy)

    # Résolution
    status = solver.check()

    if status != sat:
        raise RuntimeError(f"Aucune solution trouvée : {status}")

    model = solver.model()

    # Récupération des coordonnées de SHOVEL.
    x, y = get_point("X")

    result_x = model.eval(x).as_long()
    result_y = model.eval(y).as_long()

    return f"{result_x},{result_y}"


if __name__ == "__main__":
    result = solve()

    print(result)