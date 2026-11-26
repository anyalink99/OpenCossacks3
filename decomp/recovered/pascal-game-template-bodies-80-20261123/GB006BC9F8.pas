unit GB006BC9F8;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  function V44(X: Integer): Boolean; virtual;
  procedure V48(U: TObject); virtual;
end;
T88 = class(TObject)
  function dep_008351CC: TV;
end;
TU = class(TObject)
  Pad0: array[0..$14-4-1] of Byte;
  F14: Integer;
end;
T30 = class(TObject)
  function dep_00514D0C(X: Integer): TU;
end;
T10 = class(TObject)
  Pad0: array[0..$30-4-1] of Byte;
  F30: T30;
end;
TW = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: T10;
end;
TE = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Integer;
end;
T8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(I: Integer): TE;
end;
TP = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: T8;
end;
T4C = class(TObject)
  Pad0: array[0..$88-4-1] of Byte;
  F88: T88;
  function dep_007102A4: TW;
end;
TG = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
function sub_006BC9F8(P: TP): Boolean; stdcall;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
function TV.V44(X: Integer): Boolean; begin Result := False; end;
procedure TV.V48(U: TObject); begin end;
function T88.dep_008351CC: TV; begin Result := nil; end;
function T30.dep_00514D0C(X: Integer): TU; begin Result := nil; end;
function T8.dep_00425DDC: Integer; begin Result := 0; end;
function T8.dep_00834E0C(I: Integer): TE; begin Result := nil; end;
function T4C.dep_007102A4: TW; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006BC9F8(P: TP): Boolean; stdcall;
var I: Integer; U: TU;
begin
  if P <> nil then
  begin
    for I := P.F8.dep_00425DDC - 1 downto 0 do
    begin
      U := dep_00705944.F4C.dep_007102A4.F10.F30.dep_00514D0C(P.F8.dep_00834E0C(I).F10);
      if (U <> nil) and not dep_00705944.F4C.F88.dep_008351CC.V44(U.F14) then
        dep_00705944.F4C.F88.dep_008351CC.V48(U);
    end;
    Result := True;
  end
  else
    Result := False;
end;
end.
