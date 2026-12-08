program fast_sort;

type
  TCmp = function(x, y: integer): boolean;

var
  a: array[1..100000] of integer;
  n: integer;
  f: text;

function Less(x, y: integer): boolean;
begin
  Less := x < y;   
end;

procedure Sort(l, r: integer; cmp: TCmp);
var
  i, j, p, t: integer;
begin
  i := l;
  j := r;
  p := a[(l + r) div 2];
  repeat
    while cmp(a[i], p) do i := i + 1;
    while cmp(p, a[j]) do j := j - 1;
    if i <= j then
    begin
      t := a[i];
      a[i] := a[j];
      a[j] := t;
      i := i + 1;
      j := j - 1;
    end;
  until i > j;
  if l < j then Sort(l, j, cmp);
  if i < r then Sort(i, r, cmp);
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

  if n > 1 then
    Sort(1, n, Less);

  assign(f, 'output.txt');
  rewrite(f);
  for var i := 1 to n do
    write(f, a[i], ' ');
  close(f);
end.