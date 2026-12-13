function [steps, sprg] = calc_sorted_steps (wp, current, prg)
  steps = 0;
  ridx = 1;
  do
    u = unique (prg);          # which waypoints are left in prg?
    d = dist (wp, current, u); # get their distance
    d(!d) = numel (wp); 
    [m, i] = max (d);          # take step with max distance

    # take this step
    steps += m;
    current = u(i);
    prg(find (prg == current, 1)) = []; # delte the step
   
    sprg(ridx++) = current; # for debugging
  until (numel (prg) <= 0)
endfunction
