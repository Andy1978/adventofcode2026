
clear all


#b = strsplit ("[9] [*9] [/2] [1->9] [oct] [bksp]")
b = strsplit (fileread ("input"))(1:end-1)

r{1, 1} = 0;

for i = 1:3
  for k = 1:numel (tmp)
    tmp = unique (calc_next (tmp(k), b));
    ret = [ret tmp]
  endfor
endfor

#for i = 1:numel (l1)
#  l2 = unique (calc_next (l1(i), b))
#endfor 

#unique (ret)
#sum (unique (ret))
