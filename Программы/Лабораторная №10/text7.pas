var
  f: text;
  n, s, p4: int64;
  p, d: longint;
  ok: boolean;
begin
  assign(f, 'z3.in');
  reset(f);
  read(f, n);
  close(f);
  s := 0;
  p := 2;
  p4 := 16;
  while p4 <= n do begin
    ok := true;
    d := 2;
    while d * d <= p do begin
      if p mod d = 0 then begin ok := false; break; end;
      inc(d);
    end;
    if ok then s := s + p4;
    inc(p);
    p4 := int64(p) * p * p * p;
  end;
  assign(f, 'z3.out');
  rewrite(f);
  writeln(f, s);
  close(f);
end.