var
  f, g: file of char;
  c: char;
  s: string;
  i, k, last: integer;
begin
  assign(f, 'src.dat');
  rewrite(f);
  s := 'abc def ghi';
  for i := 1 to length(s) do
    write(f, s[i]);
  close(f);

  reset(f);
  k := 0; last := 0;
  while not eof(f) do begin
    read(f, c);
    inc(k);
    if c = ' ' then last := k;
  end;
  close(f);

  if last > 0 then begin
    reset(f);
    assign(g, 'tmp.dat');
    rewrite(g);
    for i := 1 to last - 1 do begin
      read(f, c);
      write(g, c);
    end;
    close(f);
    close(g);
    erase(f);
    rename(g, 'src.dat');
  end;

  reset(f);                    
  while not eof(f) do begin
    read(f, c);
    write(c);
  end;
  writeln;
  close(f);
end.