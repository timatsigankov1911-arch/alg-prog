var
  f: file of real;
  x, sum: real;
  i: integer;
begin
  assign(f, 'real.dat');
  rewrite(f);
  for i := 1 to 6 do begin
    x := i;
    write(f, x);
  end;
  close(f);

  reset(f);
  sum := 0;
  i := 0;
  while not eof(f) do begin
    read(f, x);
    inc(i);
    if i mod 2 = 0 then sum := sum + x;
  end;
  close(f);
  writeln('Сумма: ', sum:0:2);      { для 1..6 будет 12.00 }
end.