var
  f, g1, g2: file of real;
  x: real;
  i: integer;
begin
  assign(f, 'real.dat');
  rewrite(f);
  for i := 1 to 7 do begin
    x := i * 1.5;
    write(f, x);
  end;
  close(f);

  assign(g1, 'odd.dat');
  assign(g2, 'even.dat');
  reset(f);
  rewrite(g1);
  rewrite(g2);
  i := 0;
  while not eof(f) do begin
    read(f, x);
    inc(i);
    if odd(i) then write(g1, x) else write(g2, x);
  end;
  close(f); close(g1); close(g2);

  reset(g1);
  write('Нечётные: ');
  while not eof(g1) do begin read(g1, x); write(x:6:1); end;
  writeln;
  close(g1);
  reset(g2);
  write('Чётные: ');
  while not eof(g2) do begin read(g2, x); write(x:6:1); end;
  writeln;
  close(g2);
end.