clear all
#fn = "example"
fn = "input"

b = strsplit (fileread (fn))(1:end-1)

r{1, 1} = 0;

next = 0;
res = [];
for k = 1:40
  res = [res; next];
  tmp = calc_unique_next (next, b);
  
  # nur die verwenden, die noch nie dran waren
  next = setdiff (tmp, res);
  if (isempty (next))
    break
  endif
endfor

format long
sum(res)
