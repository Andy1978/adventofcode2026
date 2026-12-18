# berechnet, ausgehend von anz, welche Werte bei den Elementen von t herauskommen würden
function ret = calc_next (anz, t)
  if (! iscell (t))
    t = {t};
  endif
  ret = zeros (numel (t), 1);
  for k = 1:numel (t)
    [op, d] = parse_token (t{k});
    switch op
      case {""} # z.B. [5]
        ret(k) = anz * 10 + d;
      case {"*"} # z.B. [*5]
        ret(k) = anz * d;
      case {"/"} # z.B. [/5]
        ret(k) = floor (anz / d);
      case {">"}
        # Mir fällt gerade nichts besseres ein als die Anzeige in einen string zu wandeln
        tmp = num2str (anz, 50);
        # dann im string eine Ersetzung
        tmp = strrep (tmp, num2str (d(1)), num2str (d(2)));
        # und wieder string in Zahl wandeln
        ret(k) = str2double (tmp);
      case {"o"}
        ret(k) = str2double (dec2base (anz, 8));  
      case {"b"}
        ret(k) = floor (anz / 10);
    endswitch
  endfor
  
  # part B: clamp two 4 digits
  idx = ret > 9999;
  ret(idx) = anz;
  
endfunction
