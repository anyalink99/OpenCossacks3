unit GB00865130;
interface
type
TF18 = class(TObject)
  F4: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
end;
TItem = class(TObject)
  F4: Integer;
  Pad0: array[0..$18-8-1] of Byte;
  F18: TF18;
end;
T24 = class(TObject)
  function dep_00520F94: Integer;
  function dep_00520F58(I: Integer): TItem;
end;
T1C = class(TObject)
  function dep_00866E34(A, B, C: Integer): Pointer;
end;
T4 = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: T1C;
  procedure dep_0086457C;
end;
T2C = class(TObject)
  procedure dep_004AA56C(P: Pointer);
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$24-8-1] of Byte;
  F24: T24;
  Pad1: array[0..3] of Byte;
  F2C: T2C;
  procedure dep_008650E0;
  procedure dep_00865108;
  procedure sub_00865130;
end;
implementation
procedure TF18.V0; begin end;
procedure TF18.V1; begin end;
function TF18.V2: Integer; begin end;
function T24.dep_00520F94: Integer; begin end;
function T24.dep_00520F58(I: Integer): TItem; begin end;
function T1C.dep_00866E34(A, B, C: Integer): Pointer; begin end;
procedure T4.dep_0086457C; begin end;
procedure T2C.dep_004AA56C(P: Pointer); begin end;
procedure TX.dep_008650E0; begin end;
procedure TX.dep_00865108; begin end;
procedure TX.sub_00865130;
var I: Integer;
begin
  if (F24 <> nil) and (F24.dep_00520F94 > 0) and (F4 <> nil) then
  begin
    if F2C = nil then
      dep_008650E0
    else
      dep_00865108;
    F4.dep_0086457C;
    for I := 0 to F24.dep_00520F94 - 1 do
      F2C.dep_004AA56C(F4.F1C.dep_00866E34(F24.dep_00520F58(I).F4, F24.dep_00520F58(I).F18.F4, F24.dep_00520F58(I).F18.V2));
  end
  else
    dep_00865108;
end;
end.
