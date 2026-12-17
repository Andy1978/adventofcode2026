# operators
#
# *
# /
# >  ->
# o  oct
# b bksp

function [op, digits] = parse_token (t)
  # Gibt es kein, * oder /
  # Fälle [5], [*5], [/5]
  T = regexp (t, '\[([*/]?)([0-9])\]', "tokens", "once");
  if (! isempty (T))
    op = T{1};
    digits = str2double (T{2});
    return
  endif
  
  # z.B. [4->7] 
  T = regexp (t, '\[([0-9])->([0-9])\]', "tokens", "once");
  if (! isempty (T))
    op = ">";
    digits = str2double (T);
    return
  endif
  
  # Fälle [oct], [bksp]
  T = regexp (t, '\[(oct|bksp)\]', "tokens", "once");
  if (! isempty (T))
    op = T{1}(1);
    digits = [];
    return
  endif
  
  error ("token %s ist unbekannt", t)
endfunction
