var
  f: text;
  n, k, i, j: integer;
begin
  readln(n, k);
  assign(f, 'stars.txt');
  rewrite(f);
  for i := 1 to n do begin
    for j := 1 to k do
      write(f, '*');
      writeln(f);
  end;
  close(f);
end.