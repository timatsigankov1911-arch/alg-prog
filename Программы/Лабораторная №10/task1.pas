Program task1;
var
  f, g: file of char;
  c: char;
  s: string;
  i, last: integer;
begin
  assign(f, 'file.dat'); rewrite(f);
  s := 'pascal file string1';
  for i := 1 to length(s) do write(f, s[i]);
  close(f);
  
  reset(f);
  i := 0; last := -1;
  while not eof(f) do begin
    read(f, c);
    if c = ' ' then last := i;
    inc(i);
  end;

  seek(f, 0);
  assign(g, 'tmp.dat'); rewrite(g);
  for i := 0 to last - 1 do begin
    read(f, c);
    write(g, c);
  end;
  close(f); close(g);
  erase(f);
  rename(g, 'file.dat');

  assign(f, 'file.dat'); reset(f);
  while not eof(f) do begin read(f, c); write(c); end;
  close(f);
  readln;
end.