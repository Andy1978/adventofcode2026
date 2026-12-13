# für besseres debugging die Anzahl Schritte als Vektor zurückgeben
function [s, steps] = calc_steps (wp, prg)
  steps = zeros (1, numel(prg));
  wpl = numel (wp);
  for i = 1:numel (prg)
    current = wp(mod (sum (steps), 6) + 1);
    next    = prg(i);
    steps(i) = dist (wp, current, next);
  endfor
  # Schrittlänge 0 mit Anzahl Wegpunkte ersetzen
  steps(!steps) = wpl;
  s = sum (steps);
endfunction
