clear all
#fn = "example"
fn = "input"

b = strsplit (fileread (fn))(1:end-1)

r{1, 1} = 0;

anz = 0;
for k = 1:3
  anz = calc_unique_next (anz, b)
endfor

sum (anz) # 26904
