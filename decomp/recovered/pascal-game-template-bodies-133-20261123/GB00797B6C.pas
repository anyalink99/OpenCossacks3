unit GB00797B6C;
interface
type
TPtrArr = array[0..1000] of Pointer;
PPtrArr = ^TPtrArr;
TC0089D1DC = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: PPtrArr;
  FC: Integer;
  constructor dep_0089DD0C;
  procedure dep_0089DD90(P: Pointer);
  procedure dep_0089DE54(I: Integer);
end;
T34 = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
  Pad1: array[0..$48-$38-1] of Byte;
  F48: Single;
  F4C: Single;
  F50: Single;
  function sub_00797B6C: Boolean;
end;
function dep_004A64E4(A: Single): Single;
function dep_00797A5C(A, B: TC0089D1DC; var D: Single): Integer;
implementation
constructor TC0089D1DC.dep_0089DD0C; begin end;
procedure TC0089D1DC.dep_0089DD90(P: Pointer); begin end;
procedure TC0089D1DC.dep_0089DE54(I: Integer); begin end;
function T34.dep_0079AF6C: Integer; begin Result := 0; end;
function T34.dep_0079AF38(I: Integer): Pointer; begin Result := nil; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_00797A5C(A, B: TC0089D1DC; var D: Single): Integer; begin Result := 0; end;
function TX.sub_00797B6C: Boolean;
var SA: Pointer absolute Self; C: Single; B9, BA: Boolean; D2, D: Single; L1: TC0089D1DC;
  procedure dep_00797AD8(I: Integer; var D: Single);
  begin
    D := C + F48;
  end;
var L2: TC0089D1DC; I, K: Integer; X: Pointer;
begin
  BA := False;
  B9 := False;
  C := Cos(dep_004A64E4(F50));
  L1 := TC0089D1DC.dep_0089DD0C;
  L2 := TC0089D1DC.dep_0089DD0C;
  if F34.dep_0079AF6C > 1 then
  begin
    for I := 0 to F34.dep_0079AF6C - 1 do
    begin
      dep_00797AD8(I, D);
      if D < C then
      begin
        BA := True;
        Break;
      end;
    end;
    if not BA then
    begin
      for I := 0 to F34.dep_0079AF6C - 1 do
        L2.dep_0089DD90(F34.dep_0079AF38(I));
      X := L2.F8^[0];
      L2.dep_0089DE54(0);
      L1.dep_0089DD90(X);
      while L2.FC > 0 do
      begin
        K := dep_00797A5C(L1, L2, D2);
        if (D2 > F48) or (D2 <= F4C) then
        begin
          B9 := True;
          Break;
        end;
        X := L2.F8^[K]; X := X; X := X; X := X;
        L2.dep_0089DE54(K);
        L1.dep_0089DD90(X);
      end;
    end;
  end;
  L1.Free;
  L2.Free;
  Result := (B9 <> False) or (BA <> False);
end;
end.
