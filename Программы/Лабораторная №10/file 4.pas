var
  f: file of real;
  a, b, c, res: real;
  found: boolean;
begin
  assign(f, 'real.dat');
  rewrite(f);
  a := 1; write(f, a);
  a := 5; write(f, a);
  a := 2; write(f, a);
  a := 6; write(f, a);
  a := 3; write(f, a);
  a := 4; write(f, a);
  close(f);

  reset(f);
  found := false;
  if filesize(f) >= 3 then begin
    read(f, a);
    read(f, b);
    while not eof(f) do begin
      read(f, c);
      if (b > a) and (b > c) then begin
        res := b;
        found := true;
      end;
      a := b;
      b := c;
    end;
  end;
  close(f);

  if found then
    writeln('Последний локальный максимум: ', res:0:2)
  else
    writeln('Локального максимума нет');
end.