function ret = dist (waypoints, current, next)
  assert (isscalar (current))
  loc_c = find (waypoints == current);
  [~, loc_n] = find (waypoints == next.');
  ret = mod (loc_n - loc_c, numel (waypoints));
endfunction
