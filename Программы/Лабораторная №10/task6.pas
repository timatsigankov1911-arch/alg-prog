Program task6;
var
  f: file of real;
  x, mn, mx: real;
  i, n, imin, imax: integer;
begin
  assign(f, 'src.dat'); rewrite(f);
  write('Сколько чисел? '); readln(n);
  for i := 1 to n do begin
    readln(x);
    write(f, x);
  end;

  seek(f, 0);
  read(f, x);
  mn := x; mx := x; imin := 0; imax := 0;
  for i := 1 to filesize(f) - 1 do begin
    read(f, x);
    if x < mn then begin mn := x; imin := i; end;
    if x > mx then begin mx := x; imax := i; end;
  end;

  seek(f, imin); write(f, mx);
  seek(f, imax); write(f, mn);

  seek(f, 0);
  while not eof(f) do begin read(f, x); write(x:0:2, ' '); end;
  close(f);
  readln;
end.