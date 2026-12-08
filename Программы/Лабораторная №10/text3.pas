var
  f: text;
  s: string;
begin
  readln(s);
  assign(f, 'text.txt');
  append(f);
  writeln(f, s);
  close(f);
end.