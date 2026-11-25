unit GB007C2B00;
interface
type
TCell = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  procedure dep_0089E558(C: TCell);
  function dep_0089DF30(I: Integer): TCell;
end;
TV007C2B00 = class(TObject)
  F4: array of array of TCell;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..39] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: TL;
  procedure sub_007C2B00;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString = '');
function dep_007C0438(A, B: Integer): Integer;
implementation
procedure TL.V0; begin end; procedure TL.V1; begin end; procedure TL.V2; begin end; procedure TL.V3; begin end;
procedure TL.V4; begin end; procedure TL.V5; begin end; procedure TL.V6; begin end; procedure TL.V7; begin end;
procedure TL.V8; begin end; procedure TL.V9; begin end; procedure TL.V10; begin end; procedure TL.V11; begin end;
procedure TL.V12; begin end; procedure TL.V13; begin end; procedure TL.V14; begin end; procedure TL.V15; begin end;
procedure TL.V16; begin end; procedure TL.V17; begin end; procedure TL.V18; begin end;
procedure TL.dep_0089E558(C: TCell); begin end;
function TL.dep_0089DF30(I: Integer): TCell; begin Result := nil; end;
procedure dep_008CE250(B: Boolean; const S: AnsiString = ''); begin end;
function dep_007C0438(A, B: Integer): Integer; begin Result := 0; end;
procedure TV007C2B00.sub_007C2B00;
var X, Y, I: Integer;
begin
  F48 := F18;
  F44 := 0;
  for X := F14 - 1 downto 0 do
    for Y := F18 - 1 downto 0 do
      if F4[Y][X] <> nil then begin
        if Y < F48 then F48 := Y;
        if Y > F44 then F44 := Y;
      end;
  if F48 > F44 then begin
    F48 := 0;
    F44 := 0;
    F4C := 0;
    F50 := 0;
    F54 := 0;
    F58 := 0;
  end else begin
    for X := F14 - 1 downto 0 do begin
      F5C.V18;
      for Y := F18 - 1 downto 0 do
        if F4[Y][X] <> nil then begin
          F5C.dep_0089E558(F4[Y][X]);
          F4[Y][X] := nil;
        end;
      Y := (F44 + F48 + 1 + F5C.FC) div 2 - 1;
      for I := 0 to F5C.FC - 1 do begin
        dep_008CE250(Y >= 0);
        dep_008CE250(Y < F18);
        F4[Y][X] := F5C.dep_0089DF30(I);
        F4[Y][X].FC := dep_007C0438(X, Y);
        Dec(Y);
      end;
    end;
    F4C := 0;
    F50 := -1;
    F54 := 0;
    F58 := -1;
  end;
end;
end.
