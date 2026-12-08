var
  f, g: text;
  line: string;
  k, i: integer;
  done: boolean;
begin
  readln(k);
  assign(f, 'text.txt');
  assign(g, 'temp.txt');
  reset(f);
  rewrite(g);
  i := 0;
  done := false;
  while not eof(f) do begin
    readln(f, line);
    inc(i);
    if i = k then begin
      writeln(g);           
      done := true;
    end;
    writeln(g, line);
  end;
  close(f);
  close(g);
  if done then begin
    erase(f);
    rename(g, 'text.txt');
  end
  else
    erase(g);         
end.