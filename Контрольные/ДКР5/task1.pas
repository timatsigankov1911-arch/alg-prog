program sort_vstavkami;

type
  TCmp = function(x, y: integer): boolean;

var
  a: array[0..100000] of integer;
  n, i: integer;
  f: text;

function Less(x, y: integer): boolean;
begin
  Less := x < y;   
end;

procedure Sort(cmp: TCmp);
var
  j, key: integer;
begin
  for var i := 2 to n do
  begin
    key := a[i];
    j := i - 1;
    while (j >= 1) and cmp(key, a[j]) do
    begin
      a[j + 1] := a[j];
      j := j - 1;
    end;
    a[j + 1] := key;
  end;
end;

begin
  assign(f, 'input.txt');
  reset(f);
  n := 0;
  while not seekeof(f) do
  begin
    n := n + 1;
    read(f, a[n]);
  end;
  close(f);
  
  Sort(Less);

  assign(f, 'output.txt');
  rewrite(f);
  for i := 1 to n do
    write(f, a[i], ' ');
  close(f);
end.