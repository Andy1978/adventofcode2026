function ret = check_map (w, x, y, ws, r = 0)

  assert (r < ws - 1)

  ret = zeros (w, w);
  ret(y, x + r) = 1;
  ret(y + r, x + ws - 1) = 1;
  ret(y + ws - 1, x + ws - 1 - r) = 1;
  ret(y + ws - 1 - r, x) = 1;
endfunction 
