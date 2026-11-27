unit GB007174C4e;
interface
type
TF = class(TObject)
  Pad: array[0..$284-5] of Byte;
  F284: Integer;
  function dep_00769D0C(A: Integer; N: Integer): Boolean;
end;
TG = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: Integer;
end;
TW = class(TObject)
  Pad: array[0..$5C-5] of Byte;
  F5C: TG;
  Pad2: array[0..$13C-$60-1] of Byte;
  F13C: TF;
end;
TX = class(TObject)
  Pad: array[0..$54-5] of Byte;
  F54: Pointer;
  function dep_007101F0: TW;
  procedure dep_00718044;
  procedure M(A: TObject);
end;
function dep_004A1810(O: TObject): Integer;
procedure dep_0057D060(P: Pointer);
implementation
function TF.dep_00769D0C(A: Integer; N: Integer): Boolean; begin Result := False; end;
function TX.dep_007101F0: TW; begin Result := nil; end;
procedure TX.dep_00718044; begin end;
function dep_004A1810(O: TObject): Integer; begin Result := 0; end;
procedure dep_0057D060(P: Pointer); begin end;
procedure TX.M(A: TObject);
var O: TObject; N: Integer;
begin
  repeat
  O := A;
  N := dep_004A1810(O);
  if (N > dep_007101F0.F13C.F284) and dep_007101F0.F13C.dep_00769D0C(0, dep_004A1810(O)) and (dep_007101F0.F5C.F50 <> 0) then begin
    dep_0057D060(F54);
    dep_00718044;
  end;
  A := A;
  until True;
end;
end.
