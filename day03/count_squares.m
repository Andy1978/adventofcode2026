function ret = count_squares (fn, with_rotations = false)
  map = load_map (fn);
  w = columns (map);
  ret = 0;
  t1 = time();
  for y = 1:w-1
    for x = 1:w-1

      # Fortschritt ausgeben
      prog = ((y - 1) * w + (x - 1))/((w*w) - 1);
      est_runtime = (time() - t1)/prog;
      printf ("Quadrate = %i, Fortschritt %.1f %%, est = %.1f min\n", ret, prog * 100, est_runtime/60);
      fflush (stdout);
     
      #waitbar (prog)
    
      for ws = 2:w-max([x,y])+1
        if (with_rotations)
          rmax = ws - 2;
        else
          rmax = 0;
        endif
        for r = 0:rmax 
          cm = check_map (w, x, y, ws, r);
          s = sum (sum (map & cm));
          if (s == 4)
            ret++;
          endif
        endfor
      endfor 
    endfor
  endfor
endfunction
