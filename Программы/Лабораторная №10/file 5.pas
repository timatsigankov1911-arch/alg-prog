var
  f: file of real;
  x, mn, mx: real;
  i, imin, imax: integer;
begin
  assign(f, 'real.dat');
  rewrite(f);
  x := 4; write(f, x);
  x := 9; write(f, x);
  x := 2; write(f, x);
  x := 7; write(f, x);
  close(f);

  reset(f);
  read(f, x);
  mn := x; mx := x;
  imin := 0; imax := 0;
  i := 0;
  while not eof(f) do begin
    read(f, x);
    inc(i);
    if x < mn then begin mn := x; imin := i; end;
    if x > mx then begin mx := x; imax := i; end;
  end;
  seek(f, imin); write(f, mx);
  seek(f, imax); write(f, mn);
  close(f);

  reset(f);
  while not eof(f) do begin
    read(f, x);
    write(x:0:1, ' ');           { 4 2 9 7 → 4.0 9.0 2.0 7.0 }
  end;
  writeln;
  close(f);
end.