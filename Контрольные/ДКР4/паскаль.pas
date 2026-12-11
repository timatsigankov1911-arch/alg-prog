чёprogram Lab4;

uses
  GraphABC;

const
  root = -1.784;
  W = 900;
  H = 650;

var
  a, b: real;
  n, choice: integer;
  // состояние визуализации
  scaleX, scaleY: real;
  x0, y0: integer;
  showHatch, showGridIntegral, stopViz: boolean;

// Исходная функция
function f(x: real): real;
begin
  f := x * x * x - x * x + 4 * x + 16;
end;

// Метод Симпсона
function Simpson(a, b: real; n: integer): real;
var
  h, s: real;
  i: integer;
begin
  h := (b - a) / n;
  s := f(a) + f(b);
  for i := 1 to n - 1 do
    if i mod 2 = 1 then
      s := s + 4 * f(a + i * h)
    else
      s := s + 2 * f(a + i * h);
  Simpson := s * h / 3;
end;

// Погрешность по Рунге
function ErrorRunge(a, b: real; n: integer): real;
begin
  ErrorRunge := abs(Simpson(a, b, 2 * n) - Simpson(a, b, n)) / 15;
end;

// ---------- Визуализация ----------

function ToScreenX(x: real): integer;
begin
  ToScreenX := x0 + Round(x * scaleX);
end;

function ToScreenY(y: real): integer;
begin
  ToScreenY := y0 - Round(y * scaleY);
end;

function Lbl(v: real): string;
begin
  Lbl := (Round(v * 10) / 10).ToString;
end;

procedure DrawScene;
var
  x, y, stepX, stepY, h_int: real;
  sx, sy, sx1, sy1, sx2, sy2, i: integer;
begin
  LockDrawing;
  ClearWindow(clWhite);
  SetBrushStyle(bsSolid);
  SetPenStyle(psSolid);

  // 1. Столбцы разбиения
  if showGridIntegral and (b > a) and (n > 0) then
  begin
    h_int := (b - a) / n;
    SetBrushColor(RGB(220, 240, 255));
    SetPenColor(RGB(150, 190, 230));
    SetPenWidth(1);
    for i := 0 to n - 1 do
    begin
      x := a + i * h_int;
      y := f(x + h_int / 2);
      sx1 := ToScreenX(x);
      sx2 := ToScreenX(x + h_int);
      sy1 := ToScreenY(y);
      sy2 := y0;
      Rectangle(sx1, sy1, sx2, sy2);
    end;
  end;

  // 2. Штриховка площади
  if showHatch and (b > a) then
  begin
    SetPenColor(clGreen);
    SetPenWidth(1);
    sx := ToScreenX(a);
    sx2 := ToScreenX(b);
    while sx <= sx2 do
    begin
      x := (sx - x0) / scaleX;
      sy := ToScreenY(f(x));
      Line(sx, y0, sx, sy);
      sx := sx + 6;
    end;
  end;

  // 3. Оси
  SetPenColor(clBlack);
  SetPenWidth(2);
  Line(0, y0, W, y0);
  Line(x0, 0, x0, H);
  Line(W - 10, y0 - 5, W, y0);
  Line(W - 10, y0 + 5, W, y0);
  Line(x0 - 5, 10, x0, 0);
  Line(x0 + 5, 10, x0, 0);

  // 4. Подписи и деления
  SetPenWidth(1);
  SetBrushStyle(bsClear);
  SetFontSize(8);
  SetFontColor(clBlack);
  TextOut(W - 20, y0 + 8, 'X');
  TextOut(x0 + 10, 5, 'Y');
  TextOut(x0 - 12, y0 + 5, '0');

  stepX := 1.0;
  if scaleX < 25 then stepX := 2.0;
  if scaleX > 100 then stepX := 0.5;
  x := -20;
  while x <= 20 do
  begin
    if Abs(x) > 0.01 then
    begin
      sx := ToScreenX(x);
      if (sx > 20) and (sx < W - 20) then
      begin
        Line(sx, y0 - 3, sx, y0 + 3);
        TextOut(sx - 8, y0 + 6, Lbl(x));
      end;
    end;
    x := x + stepX;
  end;

  stepY := 5.0;
  if scaleY < 10 then stepY := 10.0;
  if scaleY > 30 then stepY := 2.0;
  y := -50;
  while y <= 100 do
  begin
    if Abs(y) > 0.01 then
    begin
      sy := ToScreenY(y);
      if (sy > 20) and (sy < H - 20) then
      begin
        Line(x0 - 3, sy, x0 + 3, sy);
        TextOut(x0 + 6, sy - 6, Lbl(y));
      end;
    end;
    y := y + stepY;
  end;

  // 5. График f(x)
  SetPenColor(clRed);
  SetPenWidth(2);
  MoveTo(0, ToScreenY(f((0 - x0) / scaleX)));
  for sx := 1 to W - 1 do
  begin
    x := (sx - x0) / scaleX;
    sy := ToScreenY(f(x));
    if (sy > -5000) and (sy < 5000) then
      LineTo(sx, sy)
    else
      MoveTo(sx, sy);
  end;

  // Границы a и b
  SetPenColor(clBlue);
  SetPenWidth(1);
  SetPenStyle(psDash);
  Line(ToScreenX(a), 0, ToScreenX(a), H);
  Line(ToScreenX(b), 0, ToScreenX(b), H);
  SetPenStyle(psSolid);

  // 6. Информационная панель
  SetBrushStyle(bsSolid);
  SetBrushColor(RGB(245, 245, 245));
  SetPenColor(clGray);
  Rectangle(10, 10, 330, 215);

  SetBrushStyle(bsClear);
  SetFontSize(9);
  SetFontColor(clBlack);
  TextOut(20, 18, 'Лабораторная работа №4 (Вариант 19)');
  TextOut(20, 35, 'Выполнил: Цыганков');
  TextOut(20, 52, 'f(x) = x^3 - x^2 + 4x + 16');
  TextOut(20, 69, 'a = ' + Lbl(a) + ', b = ' + Lbl(b) + ', n = ' + n.ToString);
  TextOut(20, 86, 'Площадь S = ' + Simpson(a, b, n).ToString('F5'));
  TextOut(20, 103, 'Масштаб: X = ' + Lbl(scaleX) + ', Y = ' + Lbl(scaleY));

  SetFontColor(RGB(0, 0, 139));
  TextOut(20, 128, 'Управление:');
  TextOut(20, 144, '[Влево/Вправо] - масштаб по X');
  TextOut(20, 160, '[Вверх/Вниз] - масштаб по Y');
  TextOut(20, 176, '[H] - штриховка | [I] - разбиение');
  TextOut(20, 192, '[ESC] - вернуться в консольное меню');

  Redraw;
end;

procedure KeyHandler(k: integer);
begin
  case k of
    VK_Right: if scaleX < 1000 then scaleX := scaleX * 1.2;
    VK_Left:  if scaleX > 5 then scaleX := scaleX / 1.2;
    VK_Up:    if scaleY < 1000 then scaleY := scaleY * 1.2;
    VK_Down:  if scaleY > 1 then scaleY := scaleY / 1.2;
    VK_H:     showHatch := not showHatch;
    VK_I:     showGridIntegral := not showGridIntegral;
    VK_Escape: stopViz := true;
  end;
  if not stopViz then
    DrawScene;
end;

procedure Visualize;
begin
  x0 := W div 2;
  y0 := H - 150;
  scaleX := 60.0;
  scaleY := 12.0;
  showHatch := true;
  showGridIntegral := true;
  stopViz := false;

  DrawScene;
  OnKeyDown := KeyHandler;

  // ждём ESC, пока окно обрабатывает клавиши
  while not stopViz do
    Sleep(30);

  OnKeyDown := nil;
  ClearWindow(clWhite);
  SetFontSize(12);
  SetFontColor(clBlack);
  TextOut(20, 20, 'Вернитесь в консоль (выберите пункт меню)');
end;

// ---------- Ввод и меню ----------

procedure InputLimits(var a, b: real);
begin
  write('Нижний предел a: ');
  readln(a);
  write('Верхний предел b: ');
  readln(b);
  if a < root then
    a := root;
end;

procedure InputN(var n: integer);
begin
  repeat
    write('Число разбиений n (чётное, > 0): ');
    readln(n);
  until (n > 0) and (n mod 2 = 0);
end;

procedure PrintMenu;
begin
  writeln;
  writeln('=== МЕНЮ ===');
  writeln('1 - Ввести пределы интегрирования');
  writeln('2 - Задать число разбиений n');
  writeln('3 - Вычислить площадь');
  writeln('4 - Оценить погрешность');
  writeln('5 - Визуализация графика (Лаб 4)');
  writeln('0 - Выход');
  write('Ваш выбор: ');
end;

begin
  SetWindowSize(W, H);
  SetWindowTitle('Лабораторная работа №4 - Цыганков (Вариант 19)');

  a := 0;
  b := 1;
  n := 10;

  repeat
    PrintMenu;
    readln(choice);

    case choice of
      1: InputLimits(a, b);
      2: InputN(n);
      3: writeln('Площадь S = ', Simpson(a, b, n):0:8);
      4: writeln('Погрешность по Рунге: ', ErrorRunge(a, b, n):0:12);
      5: Visualize;
    end;
  until choice = 0;
end.
