addpath ("../lib")

function ret = calc_day01 (fn, order)
  ids = load (fn);
  [val, cnt] = uniq_c (ids);
  tmp = sortrows ([cnt,val], order);
  ret = prod (tmp (1:3,2));
endfunction

format long
assert (calc_day01 ("ex1.txt", -1), 186276)

r = calc_day01 ("input", -1); # erstes Puzzle
printf ("Lösung Teil 1: %i\n", r);

r = calc_day01 ("input", 1); # zweites Puzzle
printf ("Lösung Teil 2: %i\n", r);
