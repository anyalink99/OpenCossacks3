unit GB0088C3E4;
interface
type
TV = record X, Y, Z: Single; end;
TR = record F0: Double; F8: Double; end;
PR = ^TR;
TE = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: TV;
  F20: TV;
  Pad2: array[0..$30-$2C-1] of Byte;
  F30: Double;
end;
TEArr = array[0..1000] of TE;
PEArr = ^TEArr;
TL = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: PEArr;
  function dep_00888F00: Integer;
  procedure dep_00888F24;
end;
TM = class(TObject)
  function dep_00890D28: TV;
end;
TX = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C: TL;
  Pad1: array[0..$68-$40-1] of Byte;
  F68: TM;
  F6C: Single;
  F70: Double;
  procedure d0; dynamic; abstract;
  procedure d1; dynamic; abstract;
  procedure d2; dynamic; abstract;
  procedure d3; dynamic; abstract;
  procedure d4; dynamic; abstract;
  procedure d5; dynamic; abstract;
  procedure d6; dynamic; abstract;
  procedure d7; dynamic; abstract;
  procedure d8; dynamic; abstract;
  procedure d9; dynamic; abstract;
  procedure d10; dynamic; abstract;
  procedure d11; dynamic; abstract;
  procedure d12; dynamic; abstract;
  procedure d13; dynamic; abstract;
  procedure d14; dynamic; abstract;
  procedure d15; dynamic; abstract;
  procedure d16; dynamic; abstract;
  procedure d17; dynamic; abstract;
  function GetD: Double; dynamic; abstract;
  procedure sub_0088C3E4(P: PR);
end;
function dep_004A6410(A, B: Single): Single;
procedure dep_004A2694(var A: TV; const B: TV; var F: Single);
procedure dep_004A35D4(var A: TV; F: Single);
implementation
function TL.dep_00888F00: Integer; begin Result := 0; end;
procedure TL.dep_00888F24; begin end;
function TM.dep_00890D28: TV; begin end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
procedure dep_004A2694(var A: TV; const B: TV; var F: Single); begin end;
procedure dep_004A35D4(var A: TV; F: Single); begin end;
procedure TX.sub_0088C3E4(P: PR);
var D: Double; S10: Single; L14: PEArr; B18, B19: Boolean; S1C: Single; V: TV; I: Integer; E: TE;
begin
  D := GetD;
  V := F68.dep_00890D28;
  S10 := P^.F0;
  B18 := F6C <> 1;
  if B18 then S1C := dep_004A6410(F6C, S10) else S1C := 1;
  F70 := P^.F8;
  B19 := False;
  L14 := F3C.F10;
  for I := 0 to F3C.dep_00888F00 - 1 do begin
    E := L14^[I];
    if P^.F8 - E.F30 < D then begin
      dep_004A2694(E.F14, E.F20, S10);
      dep_004A2694(E.F20, V, S10);
      if B18 then dep_004A35D4(E.F20, S1C);
    end else begin
      E.Free;
      L14^[I] := nil;
      B19 := True;
    end;
  end;
  if B19 then F3C.dep_00888F24;
end;
end.
