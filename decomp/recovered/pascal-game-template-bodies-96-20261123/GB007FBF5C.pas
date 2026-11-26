unit GB007FBF5C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class Pad: array[0..$1C-5] of Byte; X, Y, Z: Single; end;
TF = class
  Pad0: array[0..$40-1] of Byte;
  F44: TP;
  F48: TP;
  F4C: TP;
  F50: TP;
  Pad4: array[0..$BC-1] of Byte;
  F110: TVec3;
  F11C: TVec3;
  Pad6: array[0..$4-1] of Byte;
  F12C: TVec3;
  F138: TVec3;
  F144: TVec3;
  function dep_00877100: TVec3;
end;
TX = class
  Pad: array[0..$14-5] of Byte;
  F14: TF;
  procedure sub_007FBF5C(const Name: AnsiString; var A, B, C: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TF.dep_00877100: TVec3; begin end;
procedure TX.sub_007FBF5C(const Name: AnsiString; var A, B, C: Single);
var V: TVec3;
begin
  if dep_0040BE30(Name, 'Position') then with F14.F44 do begin A := X; B := Y; C := Z; end
  else if dep_0040BE30(Name, 'Scale') then with F14.F50 do begin A := X; B := Y; C := Z; end
  else if dep_0040BE30(Name, 'Direction') then with F14.F48 do begin A := X; B := Y; C := Z; end
  else if dep_0040BE30(Name, 'Up') then with F14.F4C do begin A := X; B := Y; C := Z; end
  else if dep_0040BE30(Name, 'StartPosition') then with F14 do begin A := F110.X; B := F110.Y; C := F110.Z; end
  else if dep_0040BE30(Name, 'EndPosition') then with F14 do begin A := F11C.X; B := F11C.Y; C := F11C.Z; end
  else if dep_0040BE30(Name, 'TexScale') then with F14 do begin A := F12C.X; B := F12C.Y; C := F12C.Z; end
  else if dep_0040BE30(Name, 'TexScroll') then with F14 do begin A := F138.X; B := F138.Y; C := F138.Z; end
  else if dep_0040BE30(Name, 'TexOffset') then with F14 do begin A := F144.X; B := F144.Y; C := F144.Z; end
  else if dep_0040BE30(Name, 'CurrTimePosition') then begin
    V := F14.dep_00877100;
    A := V.X; B := V.Y; C := V.Z;
  end else begin
    A := 0; B := 0; C := 0;
  end;
end;
end.
