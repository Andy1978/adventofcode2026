function ret = dist (waypoints, current, next)
  assert (isscalar (current))
  loc_c = find (waypoints == current);
  [~, loc_n] = max ((waypoints == next(:)), [], 2);
  ret = mod (loc_n - loc_c, numel (waypoints));
endfunction
