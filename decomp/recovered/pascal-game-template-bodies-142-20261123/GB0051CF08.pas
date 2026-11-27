unit GB0051CF08;
//keep ["TC0051CAB0"]
interface
type
TC0051CAB0 = class(TObject)
  constructor dep_0051D350(P: TObject; C: Integer; O: TObject; A: TObject; B: Byte; F: Integer);
end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: set of 0..7;
  Pad0: array[0..$64-$11-1] of Byte;
  F64: Integer;
  function dep_0051FC68(P: TObject): TObject;
  procedure dep_005203B8(O: TObject);
  function sub_0051CF08(P: TObject; A: TObject; B: Byte): TObject;
end;
const
  dep_0051CF84: Integer = Integer($80000000);
implementation
constructor TC0051CAB0.dep_0051D350(P: TObject; C: Integer; O: TObject; A: TObject; B: Byte; F: Integer); begin end;
function TX.dep_0051FC68(P: TObject): TObject; begin Result := nil; end;
procedure TX.dep_005203B8(O: TObject); begin end;
function TX.sub_0051CF08(P: TObject; A: TObject; B: Byte): TObject;
var AA: Pointer absolute A; R: TObject; RA: Pointer absolute R;
begin
  R := nil;
  if not (2 in F10) and (dep_0051FC68(P) = nil) and not (B in [3, 4]) then
    if (B <> 1) or (A <> nil) then begin
      P := TC0051CAB0.dep_0051D350(P, dep_0051CF84, Self, A, B, F64);
      if P <> nil then
        dep_005203B8(P);
      R := P;
    end;
  Result := R;
end;
end.
