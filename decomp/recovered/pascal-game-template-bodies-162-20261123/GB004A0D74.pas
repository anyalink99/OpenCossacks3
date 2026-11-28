unit GB004A0D74;
interface
type
TZipRec = packed record
  Pad0: array[0..$E-1] of Byte;
  CRC: Cardinal;
  Pad1: array[0..$16-$12-1] of Byte;
  Size: Integer;
  Pad2: array[0..$1E-$1A-1] of Byte;
  Name: string;
  Pad3: Integer;
  Data: string;
end;
TZipArr = array of TZipRec;
TC0040AF14 = class(TObject)
  constructor dep_00410DD4(const Msg: string);
end;
TC004A078C = class(TObject)
  constructor dep_00410E10(const Msg: string; const Args: array of const);
end;
TC00422D78 = class(TObject)
  constructor dep_0042861C(const S: string);
end;
TC004975A0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(var Buffer; Count: Longint): Longint; virtual;
  constructor dep_00497B04(S: TObject);
end;
TX = class(TObject)
  F4: TZipArr;
  function sub_004A0D74(Index: Integer): string;
end;
function dep_004A1390(const S: string): Cardinal;
implementation
constructor TC0040AF14.dep_00410DD4(const Msg: string); begin end;
constructor TC004A078C.dep_00410E10(const Msg: string; const Args: array of const); begin end;
constructor TC00422D78.dep_0042861C(const S: string); begin end;
procedure TC004975A0.V0; begin end;
procedure TC004975A0.V1; begin end;
procedure TC004975A0.V2; begin end;
function TC004975A0.V3(var Buffer; Count: Longint): Longint; begin Result := 0; end;
constructor TC004975A0.dep_00497B04(S: TObject); begin end;
function dep_004A1390(const S: string): Cardinal; begin Result := 0; end;
function TX.sub_004A0D74(Index: Integer): string;
var Z: TC004975A0; Strm: TC00422D78; Hdr: string; T: TObject;
begin
  if (Index < 0) or (Index > High(F4)) then
    raise TC0040AF14.dep_00410DD4('Index out of range.');
  Hdr := #$78#$9C;
  Strm := TC00422D78.dep_0042861C(Hdr + F4[Index].Data);
  try
    Z := TC004975A0.dep_00497B04(Strm);
    try
      SetLength(Result, F4[Index].Size);
      if Z.V3(PChar(Result)^, F4[Index].Size) <> F4[Index].Size then Result := '';
    finally
      T := Z; T.Free;
    end;
  finally
    Strm.Free;
  end;
  if dep_004A1390(Result) <> F4[Index].CRC then
    raise TC004A078C.dep_00410E10('CRC Error in "%s".', [F4[Index].Name]);
end;
end.
