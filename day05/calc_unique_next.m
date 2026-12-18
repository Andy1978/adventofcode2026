# c is a vector of current display states,
# b the cell array with tokens
# returns the unique possibilities

function ret = calc_unique_next (c, b)
  ret = [];
  for k = 1:numel (c)
    ret = [ret; calc_next(c(k),b)];
  endfor
  ret = unique (ret);
endfunction
