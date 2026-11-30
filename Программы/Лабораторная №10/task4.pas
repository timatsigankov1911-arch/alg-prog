Program task4;
var
  f: file of real;
  x, sum: real;
  i, n: integer;
begin
  assign(f, 'src.dat'); rewrite(f);
  write('Сколько чисел? '); readln(n);
  for i := 1 to n do begin
    readln(x);
    write(f, x);
  end;

  seek(f, 0);
  sum := 0; i := 0;
  while not eof(f) do begin
    read(f, x);
    inc(i);
    if i mod 2 = 0 then sum := sum + x;
  end;
  close(f);
  writeln('Сумма элементов с чётными номерами = ', sum:0:2);
  readln;
end.