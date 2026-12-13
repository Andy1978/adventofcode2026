function ret = load_map (fn)
  map = fileread (fn);
  map(end) = [];
  nl = find (map == "\n");
  map_width = unique (diff ([0, nl])) - 1;
  assert (numel (map_width), 1); # sanity check
  map(nl) = [];
  ret = reshape (map, [], map_width).' == '#';
endfunction


