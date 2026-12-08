type
  TStr = string[100];
var
  f, g: file of TStr;
  s: TStr;
  mx, i: integer;
begin
  assign(f, 'src.dat');
  rewrite(f);
  s := 'первая строка';          write(f, s);
  s := 'вторая строка длинная';  write(f, s);
  s := 'третья строка';          write(f, s);
  s := 'строка';                 write(f, s);
  s := 'пятая строка длинная';   write(f, s);
  close(f);

  reset(f);
  mx := 0;
  while not eof(f) do begin
    read(f, s);
    if length(s) > mx then mx := length(s);
  end;

  assign(g, 'res.dat');
  rewrite(g);
  for i := filesize(f) - 1 downto 0 do begin
    seek(f, i);
    read(f, s);
    if length(s) = mx then write(g, s);
  end;
  close(f);
  close(g);

  reset(g);                      { вывод результата }
  while not eof(g) do begin
    read(g, s);
    writeln(s);
  end;
  close(g);
end.