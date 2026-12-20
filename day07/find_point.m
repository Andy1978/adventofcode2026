function ret = find_point (in, p)

  printf ("find_point aufgerufen mit p = '%s'\n", p)
  # Schritt 1: finde p
  # Schritt 2: Überprüfe Abhängigkeiten
  # Schritt 3: rufe find_point auf, wenn keine absoluten Koordinaten

  # Suche in den absoluten Koordinaten
  idx_abs = find (cellfun (@(x) strcmp (x{1}, p), in.list_abs));
  if (! isempty (idx_abs))
    c = in.list_abs{idx_abs}{2};
    printf ("  Jippie, eine absolute Koordinate %i,%i\n", c(1), c(2));
    ret = c;
    return
  endif

  # Suche in realtiven Koordinaten
  idx_rel = find (cellfun (@(x) strcmp (x{1}, p), in.list_rel));
  if (! isempty (idx_rel))
    delta = in.list_rel{idx_rel}{2};
    from  = in.list_rel{idx_rel}{3};
    printf ("  Hm, eine relative Koordinate %i,%i von %s\n", delta(1), delta(2), from);

    # recursiver Aufruf
    c_rel = find_point (in, from);
    ret = c_rel + delta;
    return
  endif

  # Suche in between
  idx_between = find (cellfun (@(x) strcmp (x{1}, p), in.list_between));
  if (! isempty (idx_between))
    b = in.list_between{idx_between}(2:3);
    printf ("  Punkt '%s' ist zwischen '%s' und '%s'\n", p, b{1}, b{2});

    # recursiver Aufruf
    c1  = find_point (in, b{1});
    c2  = find_point (in, b{2});
    ret = mean([c1,c2], 2);
    return
  endif

  # Diesen Punkt sollten wir nie erreichen...
  assert (false);

endfunction
