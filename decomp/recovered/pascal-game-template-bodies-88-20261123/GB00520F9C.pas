unit GB00520F9C;
interface
type
TOpts = set of 0..31;
TS8 = set of 0..7;
TR8 = record A, B: Integer; end;
TD00520980 = class(TObject)
  constructor dep_00520980(P1: TObject; Opts: TOpts; O: TObject; A1: Pointer; A2: Integer; R: TR8);
end;
TD00520980C = class of TD00520980;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TS8;
  Pad1: array[0..$38-$11-1] of Byte;
  F38: TObject;
  function dep_00520F7C(P: TObject): TObject;
  function sub_00520F9C(P1: TObject; Opts: TOpts; A1: Pointer; A2: Integer; R: TR8): TD00520980;
end;
var
  dep_0051EE74: TD00520980C;
procedure dep_0089DD90(O: TObject; P: TObject);
implementation
constructor TD00520980.dep_00520980(P1: TObject; Opts: TOpts; O: TObject; A1: Pointer; A2: Integer; R: TR8); begin end;
function TX.dep_00520F7C(P: TObject): TObject; begin Result := nil; end;
procedure dep_0089DD90(O: TObject; P: TObject); begin end;
function TX.sub_00520F9C(P1: TObject; Opts: TOpts; A1: Pointer; A2: Integer; R: TR8): TD00520980;
begin
  Result := nil;
  if (A1 <> nil) and not (2 in F10) then begin
    if (P1 <> nil) and (dep_00520F7C(P1) <> nil) then Exit;
    Opts := Opts + [5, 10] - [7, 8, 9];
    Result := dep_0051EE74.dep_00520980(P1, Opts, Self, A1, A2, R);
    if Result <> nil then
      dep_0089DD90(F38, Result);
  end;
end;
end.
