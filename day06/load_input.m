function [r, nel] = load_input (fn)

  m = strsplit (fileread (fn))(1:end-1);
  r = {};
  for k = 1:numel (m)
    
    # aus 5-7,6,2 wird [5 7 6 2]
    s = str2double (strsplit (m{k}, {",", "-"}));
    f = s(1);     # from
    t = s(2:end); # to

    if (f > numel (r))
      r{f} = t;         # create new
    else
      r{f} = [r{f}, t]; # append
    endif

    # "rückwärts" vervollständigen
    for j = 1:numel(t)
      if (t(j) > numel (r))
        r{t(j)} = f;            # create new
      else
        r{t(j)} = [r{t(j)}, f]; # append
      endif
    endfor
  endfor
  nel = cellfun (@numel, r);

  # sanity check:
  # die Anzahl der Ecken muss immer 4 sein
  assert (sum (nel == 2), 4);

endfunction
