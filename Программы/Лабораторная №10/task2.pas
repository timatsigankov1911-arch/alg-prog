Program task2;
type
  tstr = string[50];
var
  f, g: file of tstr;
  s: tstr;
  i, n, mx: integer;
begin
  assign(f, 'src.dat'); rewrite(f);
  write('Сколько строк? '); readln(n);
  writeln('Введите строки исходного файла:');
  for i := 1 to n do begin
    readln(s);
    write(f, s);
  end;

  seek(f, 0);
  mx := 0;
  while not eof(f) do begin
    read(f, s);
    if length(s) > mx then mx := length(s);
  end;

  assign(g, 'res.dat'); rewrite(g);
  for i := filesize(f) - 1 downto 0 do begin
    seek(f, i);
    read(f, s);
    if length(s) = mx then write(g, s);
  end;
  close(f);

  writeln('Результирующий файл:');
  seek(g, 0);
  while not eof(g) do begin
    read(g, s);
    writeln(s);
  end;
  close(g);
  readln;
end.