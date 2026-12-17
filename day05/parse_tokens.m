function anzeige = parse_tokens (t)
  # Start der Mikrowelle
  anzeige = 0;
  for k = 1:numel (t)
    anzeige = calc_next (anzeige, t{k});
  endfor
endfunction

%!assert (parse_tokens ({"[9]", "[oct]", "[bksp]"}), 1)
%!assert (parse_tokens ({"[9]", "[/2]", "[/2]"}), 2)
%!assert (parse_tokens ({"[9]", "[/2]"}), 4)
%!assert (parse_tokens ({"[9]", "[oct]", "[/2]"}), 5)
%!assert (parse_tokens ({"[9]", "[*9]", "[bksp]"}), 8)
%!assert (parse_tokens ({"[9]"}), 9)
%!assert (parse_tokens ({"[9]", "[oct]"}), 11)
%!assert (parse_tokens ({"[9]", "[oct]", "[oct]"}), 13)
%!assert (parse_tokens ({"[9]", "[/2]", "[*9]"}), 36)
%!assert (parse_tokens ({"[9]", "[*9]", "[/2]"}), 40)
%!assert (parse_tokens ({"[9]", "[9]", "[/2]"}), 49)
%!assert (parse_tokens ({"[9]", "[*9]"}), 81)
