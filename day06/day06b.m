clear all
load ("fld.txt")

#The light with ID 1 goes at coordinates 47,30.
#The light with ID 2 goes at coordinates 29,59.
#The light with ID 3 goes at coordinates 56,35.
g = [47 29 56; 30 59 35]
diff (g, [], 2)

# Anpassung so, dass die diffs identisch sind
fld = flipud(fld);

# ID1 bis 3 in "unserem" Koordinatensystem suchen
for k = 1:3
  [r, c] = find (fld == k);
  tmp(:,k) = [r;c];
endfor

tmp
diff (tmp, [], 2)

# offset bestimmen
o = g - tmp

# Jetzt die Frage: wo ist die Lampe mit der ID 2026
[r, c] = find (fld == 2026);

# Jetzt "unsere" Koordinaten in die Elfenkoordinaten umrechnen
[r;c] + o(:,1) # 38, 37
