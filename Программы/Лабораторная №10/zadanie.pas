var
  f: file of char;
  c: char;
  s: string;
  i, n: integer;
begin
  assign(f, 'src.dat');
  rewrite(f);
  s := 'abcdefgh';
  for i := 1 to length(s) do
    write(f, s[i]);
  close(f);

  reset(f);
  n := filesize(f);
  i := 1;
  while i < n do begin
    seek(f, i);
    write(f, '!');
    i := i + 2;
  end;
  close(f);

  reset(f);                      { результат: a!c!e!g! }
  while not eof(f) do begin
    read(f, c);
    write(c);
  end;
  writeln;
  close(f);
end.