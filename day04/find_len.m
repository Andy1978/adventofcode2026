function n = find_len (l)
  for n = 1:numel (l)
    tmp = postpad (l, ceil (numel (l) / n) * n, "?");
    tmp = reshape (tmp, n, []).';
    is_solution = true;
    for c = 1:columns(tmp)
      col = unique (tmp(:,c));
      if (numel (setdiff (col, "?")) > 1)
        is_solution = false;
        break;
      endif
    endfor
    if (is_solution)
      return
    endif
  endfor
endfunction
