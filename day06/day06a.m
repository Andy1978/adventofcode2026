clear all

#fn = "example"
fn = "input"
m = strsplit (fileread (fn))(1:end-1);

#r = cell (3000, 1);
r = {};
for k = 1:numel (m)

  s = str2double (strsplit (m{k}, {",", "-"}));
  f = s(1);     # from
  t = s(2:end); # to

  if (f > numel (r))
    r{f} = t;
  else
    r{f} = [r{f}, t]; # append
  endif

  for j = 1:numel(t)
    if (t(j) > numel (r))
      r{t(j)} = f;
    else
      r{t(j)} = [r{t(j)}, f]; # append
    endif
  endfor

endfor

#r
#idx = cellfun (@isempty, r);


# die Ecken (mit nur jeweils 2 Verbindungen) suchen
for k = 1:numel (r)
  if (numel (r{k}) == 2)
    printf ("Ecke %i -> %i,%i\n", k, r{k})
  endif
endfor

