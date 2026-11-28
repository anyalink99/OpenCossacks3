unit GB005DDDB0;
interface
type
TC004229D8 = class(TObject)
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  procedure V2; virtual;
  function V3(Index: Integer): string; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function V14(const S: string): Integer; virtual;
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
  procedure V27(S: TObject); virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30(S: TObject); virtual;
end;
TF4 = class(TObject)
  function dep_00865328: Integer;
  function dep_00865374(I: Integer): string;
  function dep_008653AC(I: Integer): string;
end;
TX = class(TObject)
  F4: TF4;
  procedure sub_005DDDB0(const FileName: string);
end;
function dep_004C32FC(const S: string; Mode: Word; Rights: Cardinal): TObject;
function dep_0040C138(const S: string): string;
function dep_0040C1D8(const S: string): string;
implementation
function TC004229D8.V0: Integer; begin Result := 0; end;
function TC004229D8.V1: Integer; begin Result := 0; end;
procedure TC004229D8.V2; begin end;
function TC004229D8.V3(Index: Integer): string; begin Result := ''; end;
procedure TC004229D8.V4; begin end;
function TC004229D8.V5: Integer; begin Result := 0; end;
procedure TC004229D8.V6; begin end;
procedure TC004229D8.V7; begin end;
procedure TC004229D8.V8; begin end;
procedure TC004229D8.V9; begin end;
procedure TC004229D8.V10; begin end;
procedure TC004229D8.V11; begin end;
procedure TC004229D8.V12; begin end;
procedure TC004229D8.V13; begin end;
function TC004229D8.V14(const S: string): Integer; begin Result := 0; end;
procedure TC004229D8.V15; begin end;
procedure TC004229D8.V16; begin end;
procedure TC004229D8.V17; begin end;
procedure TC004229D8.V18; begin end;
procedure TC004229D8.V19; begin end;
procedure TC004229D8.V20; begin end;
procedure TC004229D8.V21; begin end;
procedure TC004229D8.V22; begin end;
procedure TC004229D8.V23; begin end;
procedure TC004229D8.V24; begin end;
procedure TC004229D8.V25; begin end;
procedure TC004229D8.V26; begin end;
procedure TC004229D8.V27(S: TObject); begin end;
procedure TC004229D8.V28; begin end;
procedure TC004229D8.V29; begin end;
procedure TC004229D8.V30(S: TObject); begin end;
function TF4.dep_00865328: Integer; begin Result := 0; end;
function TF4.dep_00865374(I: Integer): string; begin Result := ''; end;
function TF4.dep_008653AC(I: Integer): string; begin Result := ''; end;
function dep_004C32FC(const S: string; Mode: Word; Rights: Cardinal): TObject; begin Result := nil; end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C1D8(const S: string): string; begin Result := ''; end;
procedure TX.sub_005DDDB0(const FileName: string);
var Stream: TObject; L: TC004229D8; I: Integer;
begin
  Stream := nil;
  L := nil;
  try
    Stream := dep_004C32FC(FileName, $FFFF, 0);
    L := TC004229D8.Create;
    for I := 0 to F4.dep_00865328 - 1 do begin
      L.V14(#9'@' + F4.dep_00865374(I));
      L.V14(F4.dep_008653AC(I));
    end;
    L.V30(Stream);
  finally
    Stream.Free;
    L.Free;
  end;
end;
end.
