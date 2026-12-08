var
  f: text;
  x, mn, mx: integer;
begin
  assign(f, 'input.txt');
  reset(f);
  readln(f, x);
  mn := x;
  mx := x;
  while not eof(f) do begin
    readln(f, x);
    if x < mn then mn := x;
    if x > mx then mx := x;
  end;
  close(f);
  assign(f, 'output.txt');
  rewrite(f);
  writeln(f, 'Максимум: ', mx);
  writeln(f, 'Минимум: ', mn);
  close(f);
end.