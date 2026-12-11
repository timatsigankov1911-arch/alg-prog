program sort_quick;

type
  TCmp = function(x, y: integer): boolean;

var
  a: array[1..100000] of integer;
  n, i, choice: integer;
  f: text;
  t_start, t_end: integer;

// --- Компараторы (Пункт 3) ---
function Less(x, y: integer): boolean;
begin
  Less := x < y; // По возрастанию
end;

function Greater(x, y: integer): boolean;
begin
  Greater := x > y; // По убыванию
end;

// --- Быстрая сортировка QuickSort (Пункт 2) ---
procedure QuickSort(left, right: integer; cmp: TCmp);
var
  i, j, pivot, temp: integer;
begin
  i := left;
  j := right;
  pivot := a[(left + right) div 2];

  repeat
    while cmp(a[i], pivot) do i := i + 1;
    while cmp(pivot, a[j]) do j := j - 1;
    if i <= j then
    begin
      temp := a[i];
      a[i] := a[j];
      a[j] := temp;
      i := i + 1;
      j := j - 1;
    end;
  until i > j;

  if left < j then QuickSort(left, j, cmp);
  if i < right then QuickSort(i, right, cmp);
end;

// --- Генератор тестового файла (Пункт 5) ---
procedure GenerateTestFile(count: integer);
var
  tf: text;
begin
  assign(tf, 'input.txt');
  rewrite(tf);
  for var k := 1 to count do
    write(tf, Random(-50000, 50000), ' ');
  close(tf);
end;

begin
  // --- Считывание из файла (Пункт 4) ---
  if not FileExists('input.txt') then
  begin
    writeln('Файл input.txt не найден. Создаю тестовый файл на 30 000 чисел...');
    GenerateTestFile(30000);
  end;

  assign(f, 'input.txt');
  reset(f);
  n := 0;
  while not seekeof(f) and (n < 100000) do
  begin
    n := n + 1;
    read(f, a[n]);
  end;
  close(f);
  writeln('Считано элементов: ', n);

  writeln('Выберите направление: 1 - по возрастанию, 2 - по убыванию');
  readln(choice);

  // --- Замер скорости работы (Пункт 5) ---
  t_start := Milliseconds;
  if n > 1 then
  begin
    if choice = 2 then
      QuickSort(1, n, Greater)
    else
      QuickSort(1, n, Less);
  end;
  t_end := Milliseconds;

  writeln('Быстрая сортировка завершена за ', t_end - t_start, ' мс.');

  // --- Вывод результата в файл (Пункт 4) ---
  assign(f, 'output.txt');
  rewrite(f);
  for i := 1 to n do
    write(f, a[i], ' ');
  close(f);
  writeln('Результат записан в output.txt.');
end.
