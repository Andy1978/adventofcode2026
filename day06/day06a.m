clear all

fn = "example";
fn = "input";

[r, nel] = load_input (fn);
sq_len = sqrt (sum (nel > 0))

# leeres Feld anlegen
fld = zeros (sq_len, sq_len);

# erste Ecken finden und links oben zuordnen
ecke_lo = find (nel == 2, 1);
fld([1,2,sq_len+1]) = [ecke_lo r{ecke_lo}];

# für Part B brauchen wir eh das komplette Feld...

for col = 2:sq_len
  for row = 1:2
    if (fld(row, col) == 0)
      fld = find_lamp (fld, r, row, col);
    endif
  endfor
endfor

for row = 3:sq_len
  for col = 1:sq_len
    fld = find_lamp (fld, r, row, col);
  endfor
endfor

max_rc = ceil (sq_len/2)
fld
fld(max_rc, max_rc) # Solution 1480

save ("fld.txt", "fld")
