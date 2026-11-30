Program task5;
var
  f: file of real;
  a, b, c: real;
  i, n: integer;
  found: boolean;
begin
  assign(f, 'src.dat'); rewrite(f);
  write('Сколько чисел? '); readln(n);
  for i := 1 to n do begin
    readln(b);
    write(f, b);
  end;

  found := false;
  for i := filesize(f) - 2 downto 1 do begin
    seek(f, i - 1);
    read(f, a, b, c);
    if (b > a) and (b > c) then begin
      writeln('Последний локальный максимум: ', b:0:2,
              ' (номер ', i + 1, ')');
      found := true;
      break;
    end;
  end;
  if not found then writeln('Локальных максимумов нет');
  close(f);
  readln;
end.