clear all

#fn = "example";
fn = "input";
in = load_input (fn);

ret = find_point (in, "SHOVEL")
printf ("Schaufel gefunden bei %i,%i\n", ret(1), ret(2))
