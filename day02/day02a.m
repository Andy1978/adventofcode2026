wp  = "roygbv"; # Die vorgegebenen Wegpunkte aus der Aufgabe
assert (calc_steps (wp, "obbvb"), 16)
assert (calc_steps (wp, "roygbv"), 11)
assert (calc_steps (wp, "vbgyor"), 30)
assert (calc_steps (wp, "vvvvvv"), 35)

prg = fileread ("input"); prg(end) = [];
res = calc_steps (wp, prg);
printf ("Lösung Tag 1, Teil a = %i Schritte\n", res)
