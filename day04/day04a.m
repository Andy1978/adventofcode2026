#fn = "ex1";

fn = "input";
d = strsplit (fileread (fn), "\n")(1:end-1);

s = 0;
for k = 1:numel (d)
  n = find_len (d{k});
  s += n;
endfor

s
