# Teil 2: Programm nach Wegpunkt-Wertigkeit sortieren
wp  = "roygbv"; # Die vorgegebenen Wegpunkte

# first check given examples
[steps, sprg] = calc_sorted_steps (wp, 'r', "rybryb");
assert (sprg, "rrbbyy")
assert (steps, 32)

[steps, sprg] = calc_sorted_steps (wp, 'r', "vrvbvg");
assert (sprg, "rvvvbg")
assert (steps, 33)

assert (calc_sorted_steps (wp, 'r', "groovyyoyo"), 55)
assert (calc_sorted_steps (wp, 'r', "roygbvroygbvroygbv"), 103)

# now the real input

prg = fileread ("input"); prg(end) = [];
[steps, sprg] = calc_sorted_steps (wp, 'r', prg);

printf ("Tag 2, Teil 2, maximale Schritte = %i\n", steps)
