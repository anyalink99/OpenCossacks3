unit GB007A4964;
//M TX.sub_007A4964
interface
type
TEvt = procedure(Sender: TObject) of object;
TR = class(TObject)
  F4: Integer;
  F8: Double;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
end;
TC = class(TObject)
  function dep_00872DBC: Double;
end;
T8 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TEvt;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Double;
  F20: Byte;
  Pad1: array[0..$24-$21-1] of Byte;
  F24: Integer;
  function dep_007A45C0: TC;
  function dep_007A4598: TR;
  procedure dep_007A4A88;
  procedure sub_007A4964(var DT: Double);
end;
implementation
procedure TR.V0; begin end;
procedure TR.V1; begin end;
procedure TR.V2; begin end;
procedure TR.V3; begin end;
procedure TR.V4; begin end;
procedure TR.V5; begin end;
procedure TR.V6; begin end;
function TC.dep_00872DBC: Double; begin Result := 0; end;
function TX.dep_007A45C0: TC; begin Result := nil; end;
function TX.dep_007A4598: TR; begin Result := nil; end;
procedure TX.dep_007A4A88; begin end;
procedure TX.sub_007A4964(var DT: Double);
begin
  if F20 = 1 then
    F18 := F18 + dep_007A45C0.dep_00872DBC * DT
  else if F20 = 2 then
    if dep_007A4598 <> nil then begin
      F18 := F18 + dep_007A45C0.dep_00872DBC * DT;
      if dep_007A4598.F8 <= F18 then begin
        dep_007A4598.V6;
        F18 := F18 - dep_007A4598.F8;
        Inc(F24);
        if Assigned(F8.F18) then F8.F18(Self);
      end;
    end else
      dep_007A4A88;
end;
end.
