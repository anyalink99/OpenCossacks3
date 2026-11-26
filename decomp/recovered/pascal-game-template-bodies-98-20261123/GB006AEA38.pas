unit GB006AEA38;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20(A: Integer); virtual; abstract;
end;
TH = class(TObject)
  Pad0: array[0..$194-5] of Byte;
  F194: TV;
end;
TF = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
end;
function dep_00705944: TF;
function dep_0040D0A4(A: Integer): AnsiString;
procedure dep_004C322C(const S: AnsiString);
procedure sub_006AEA38(A: Integer); stdcall;
implementation
function dep_00705944: TF; begin Result := nil; end;
function dep_0040D0A4(A: Integer): AnsiString; begin Result := ''; end;
procedure dep_004C322C(const S: AnsiString); begin end;
procedure sub_006AEA38(A: Integer); stdcall;
var L: AnsiString;
begin
  try
    L := dep_0040D0A4(A);
    dep_004C322C(L);
    dep_00705944.F4C.F194.V20(A);
  except
  end;
end;
end.
