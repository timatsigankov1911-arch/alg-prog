Program task3;
var
  f, f1, f2: file of real;
  x: real;
  i, n, k: integer;
begin
  assign(f, 'src.dat'); rewrite(f);
  write('Сколько чисел? '); readln(n);
  for i := 1 to n do begin
    readln(x);
    write(f, x);
  end;

  seek(f, 0);
  assign(f1, 'odd.dat');  rewrite(f1);
  assign(f2, 'even.dat'); rewrite(f2);
  k := 0;
  while not eof(f) do begin
    read(f, x);
    inc(k);
    if odd(k) then write(f1, x) else write(f2, x);
  end;
  close(f); close(f1); close(f2);

  reset(f1); writeln('Нечётные:');
  while not eof(f1) do begin read(f1, x); write(x:0:2, ' '); end;
  close(f1);
  reset(f2); writeln; writeln('Чётные:');
  while not eof(f2) do begin read(f2, x); write(x:0:2, ' '); end;
  close(f2);
  readln;
end.