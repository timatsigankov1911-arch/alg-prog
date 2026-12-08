var
  f, g: text;
  line: string;
begin
  assign(f, 'text.txt');
  assign(g, 'temp.txt');
  reset(f);
  rewrite(g);
  while not eof(f) do begin
    readln(f, line);
    if line <> '' then
      writeln(g, line);
  end;
  close(f);
  close(g);
  erase(f);
  rename(g, 'text.txt');
end.