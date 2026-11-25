unit GB004EA530;
interface
type
TNameEvent = procedure(Sender: TObject; var Name: AnsiString) of object;
TSL = class(TObject)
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
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure LoadFromStream(S: TObject); virtual;
  constructor dep_00404544;
  function dep_00426B24(const Name: AnsiString): AnsiString;
end;
TSLC = class of TSL;
TV004EA530 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TNameEvent;
  Pad1: array[0..3] of Byte;
  F2C: Integer;
  F30: Integer;
  procedure sub_004EA530(const S: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_004C32FC(const S: AnsiString; Mode: Word; X: Integer): TObject;
function dep_0040C978(const S: AnsiString): Integer;
var dep_004229D8: TSLC;
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
procedure TSL.V14; begin end;
procedure TSL.V15; begin end;
procedure TSL.V16; begin end;
procedure TSL.V17; begin end;
procedure TSL.V18; begin end;
procedure TSL.V19; begin end;
procedure TSL.V20; begin end;
procedure TSL.V21; begin end;
procedure TSL.V22; begin end;
procedure TSL.V23; begin end;
procedure TSL.V24; begin end;
procedure TSL.V25; begin end;
procedure TSL.V26; begin end;
procedure TSL.LoadFromStream(S: TObject); begin end;
constructor TSL.dep_00404544; begin end;
function TSL.dep_00426B24(const Name: AnsiString): AnsiString; begin Result := ''; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_004C32FC(const S: AnsiString; Mode: Word; X: Integer): TObject; begin Result := nil; end;
function dep_0040C978(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV004EA530.sub_004EA530(const S: AnsiString);
var L: TSL; N: AnsiString; F: TObject;
begin
  N := S;
  if Assigned(F20) then F20(Self, N);
  if dep_004C3618(N) then begin
    L := dep_004229D8.dep_00404544;
    F := dep_004C32FC(N, $40, 0);
    try
      L.LoadFromStream(F);
      F2C := dep_0040C978(L.dep_00426B24('Width'));
      F30 := dep_0040C978(L.dep_00426B24('Height'));
    finally
      F.Free;
      L.Free;
    end;
  end;
end;
end.
