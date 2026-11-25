unit GB007C29AC;
interface
type
TW1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TRow = array[0..1000] of TW1;
PRow = ^TRow;
TGrid = array[0..1000] of PRow;
PGrid = ^TGrid;
TW2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual;
  procedure dep_0089E558(O: TW1);
  function dep_0089DF30(I: Integer): TW1;
end;
TV007C29AC = class(TObject)
  F4: PGrid;
  Pad0: array[0..$14-9] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..$3C-$1C-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad2: array[0..7] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: TW2;
  procedure sub_007C29AC;
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
function dep_007C0438(I, J: Integer): Integer;
implementation
procedure TW2.V0; begin end; procedure TW2.V1; begin end; procedure TW2.V2; begin end; procedure TW2.V3; begin end;
procedure TW2.V4; begin end; procedure TW2.V5; begin end; procedure TW2.V6; begin end; procedure TW2.V7; begin end;
procedure TW2.V8; begin end; procedure TW2.V9; begin end; procedure TW2.V10; begin end; procedure TW2.V11; begin end;
procedure TW2.V12; begin end; procedure TW2.V13; begin end; procedure TW2.V14; begin end; procedure TW2.V15; begin end;
procedure TW2.V16; begin end; procedure TW2.V17; begin end; procedure TW2.V18; begin end;
procedure TW2.dep_0089E558(O: TW1); begin end;
function TW2.dep_0089DF30(I: Integer): TW1; begin Result := nil; end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
function dep_007C0438(I, J: Integer): Integer; begin Result := 0; end;
procedure TV007C29AC.sub_007C29AC;
var I, J, K: Integer;
begin
  F3C := F14;
  F40 := 0;
  for I := F14 - 1 downto 0 do
    for J := F18 - 1 downto 0 do
      if F4^[J]^[I] <> nil then begin
        if I < F3C then F3C := I;
        if I > F40 then F40 := I;
      end;
  if F3C > F40 then begin
    F3C := 0;
    F40 := 0;
    F4C := 0;
    F50 := 0;
    F54 := 0;
    F58 := 0;
  end else begin
    for J := F18 - 1 downto 0 do begin
      F5C.V18;
      for I := F14 - 1 downto 0 do
        if F4^[J]^[I] <> nil then begin
          F5C.dep_0089E558(F4^[J]^[I]);
          F4^[J]^[I] := nil;
        end;
      I := (F40 + F3C + 1 + F5C.FC) div 2 - 1;
      for K := 0 to F5C.FC - 1 do begin
        dep_008CE250(I >= 0, '');
        dep_008CE250(I < F14, '');
        F4^[J]^[I] := F5C.dep_0089DF30(K);
        F4^[J]^[I].FC := dep_007C0438(I, J);
        Dec(I);
      end;
    end;
    F4C := -1;
    F50 := 0;
    F54 := -1;
    F58 := 0;
  end;
end;
end.
