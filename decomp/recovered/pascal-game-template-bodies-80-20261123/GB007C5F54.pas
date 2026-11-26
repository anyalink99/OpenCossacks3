unit GB007C5F54;
interface
type
T18 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P: Pointer); virtual;
  procedure dep_0051535C(O: TObject);
  procedure dep_00515390(const S: AnsiString);
  function dep_005151E8: Pointer;
  procedure dep_005153E4(V: Single);
  procedure dep_00515230(V: Single);
end;
TS = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: T18;
  procedure dep_00516B70(B: Boolean; C, D: Integer);
end;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Single;
  F18: Single;
end;
TX = class(TObject)
  function dep_007CCE28: TObject;
  procedure sub_007C5F54(P: TP);
end;
function dep_005149B0(A: Integer; B: TX): TS;
implementation
procedure T18.V0; begin end;
procedure T18.V1; begin end;
procedure T18.V2(P: Pointer); begin end;
procedure T18.dep_0051535C(O: TObject); begin end;
procedure T18.dep_00515390(const S: AnsiString); begin end;
function T18.dep_005151E8: Pointer; begin end;
procedure T18.dep_005153E4(V: Single); begin end;
procedure T18.dep_00515230(V: Single); begin end;
procedure TS.dep_00516B70(B: Boolean; C, D: Integer); begin end;
function TX.dep_007CCE28: TObject; begin end;
function dep_005149B0(A: Integer; B: TX): TS; begin end;
procedure TX.sub_007C5F54(P: TP);
var O: TObject; S: TS; T: T18;
begin
  if (Length(P.FC) > 0) and (Length(P.F10) > 0) then
  begin
    O := dep_007CCE28;
    if O <> nil then
    begin
      S := dep_005149B0(-1, Self);
      S.F18.dep_0051535C(O);
      S.F18.dep_00515390(P.F10);
      if S.F18.dep_005151E8 <> nil then
      begin
        T := S.F18;
        T.V2(T.dep_005151E8);
      end;
      S.F18.dep_005153E4(P.F14);
      S.F18.dep_00515230(P.F18);
      S.dep_00516B70(True, 0, 0);
    end;
  end;
end;
end.
