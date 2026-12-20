function ret = load_input (fn)

  in = strsplit (fileread (fn), "\n")(1:end-1);

  # nur die "at" suchen (absolute Positionen)
  tmp = regexp (in, "^([A-Z]+) is at ([0-9]+),([0-9]+)$", "tokens", "once");
  match = ! cellfun (@isempty, tmp);
  ret.list_abs = tmp(match);
  in = in(! match);

  # nur die relativen positionen suchen
  tmp = regexp (in, "^([A-Z]+) is ([+-][0-9]+),([+-][0-9]+) from ([A-Z]+)$", "tokens", "once");
  match = ! cellfun (@isempty, tmp);
  ret.list_rel = tmp(match);
  in = in(! match);

  # nur die "between" Positionen suchen
  tmp = regexp (in, "^([A-Z]+) is between ([A-Z]+) and ([A-Z]+)$", "tokens", "once");
  match = ! cellfun (@isempty, tmp);
  ret.list_between = tmp(match);
  in = in(! match);

  # jetzt sollte in leer sein...
  assert (isempty (in));

  ## Koordinaten strings wandeln
  for k = 1:numel (ret.list_abs)
    ret.list_abs{k}(2) = str2double (ret.list_abs{k}(2:3));
    ret.list_abs{k}(3) = [];
  endfor

  for k = 1:numel (ret.list_rel)
    ret.list_rel{k}(2) = str2double (ret.list_rel{k}(2:3));
    ret.list_rel{k}(3) = [];
  endfor
endfunction
