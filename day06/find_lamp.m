


function fld = find_lamp (fld, r, row, col)
  pkg load image

  # 3x3 matrix ausschneiden (vorher Rand mit 0)
  tmp = padarray (fld, [1, 1])(row:row+2, col:col+2);
  
  # Nachbarn oben/unten, links/rechts
  n = tmp(2:2:8);

  # 0 entfernen
  n(n == 0) = [];

  # jetzt der eigentliche Algorithmus:
  # Schnittmenge der Verbindungen der Nachbarn
  tmp = r{n(1)};
  for k = 2:numel(n)
    tmp = intersect (tmp, r{n(k)});
  endfor
  
  # alles was schon in fld ist abziehen
  ret = setdiff (tmp, fld(:));
  assert (numel (ret), 1)
  
  fld(row, col) = ret;

endfunction
