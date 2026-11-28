unit GB0051B920;
interface
uses Variants;
type
TInfo = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: TInfo;
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Pointer; virtual;
  function dep_0051F254: Boolean;
  function dep_0051F36C: Boolean;
  function dep_0051F2A8: Boolean;
  function dep_0051F2C8: Boolean;
  function dep_0051F1E8: Boolean;
  function dep_0051F34C: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F30C: Boolean;
end;
TReg = class(TObject)
  function dep_0051FCA4(const S: string): TInfo;
end;
TX = class(TObject)
  Pad0: Integer;
  F8: TReg;
  procedure dep_0051BFD4(const Name: string; var A, B: string);
  procedure dep_0051BF44(const S: string; var A, B: string);
  function dep_0051BC1C(Info: TInfo): Pointer;
  procedure dep_0051BD90(var P: Pointer; var Info: TInfo; var S: string);
  function dep_0051C844(const S: string; var Info: TInfo; var V: Variant; var P: Pointer): Boolean;
  function sub_0051B920(const Name: string; const V: Variant): Boolean;
end;
function dep_00517E6C(X: Pointer): Byte;
implementation
procedure TInfo.V0; begin end;
procedure TInfo.V1; begin end;
function TInfo.V2: Pointer; begin Result := nil; end;
function TInfo.dep_0051F254: Boolean; begin Result := False; end;
function TInfo.dep_0051F36C: Boolean; begin Result := False; end;
function TInfo.dep_0051F2A8: Boolean; begin Result := False; end;
function TInfo.dep_0051F2C8: Boolean; begin Result := False; end;
function TInfo.dep_0051F1E8: Boolean; begin Result := False; end;
function TInfo.dep_0051F34C: Boolean; begin Result := False; end;
function TInfo.dep_0051F32C: Boolean; begin Result := False; end;
function TInfo.dep_0051F30C: Boolean; begin Result := False; end;
function TReg.dep_0051FCA4(const S: string): TInfo; begin Result := nil; end;
procedure TX.dep_0051BFD4(const Name: string; var A, B: string); begin end;
procedure TX.dep_0051BF44(const S: string; var A, B: string); begin end;
function TX.dep_0051BC1C(Info: TInfo): Pointer; begin Result := nil; end;
procedure TX.dep_0051BD90(var P: Pointer; var Info: TInfo; var S: string); begin end;
function TX.dep_0051C844(const S: string; var Info: TInfo; var V: Variant; var P: Pointer): Boolean; begin Result := False; end;
function dep_00517E6C(X: Pointer): Byte; begin Result := 0; end;
function TX.sub_0051B920(const Name: string; const V: Variant): Boolean;
var P: Pointer; Info: TInfo; S1, S2, S3: string; V2: Variant;
begin
  Result := False;
  if Name = '' then Exit;
  try
    dep_0051BFD4(Name, S1, S2);
    dep_0051BF44(S1, S1, S3);
    Info := F8.dep_0051FCA4(S1);
    if Info = nil then Exit;
    if Info.dep_0051F254 then
    begin
      P := dep_0051BC1C(Info);
      Info := Info.F18;
      if P = nil then Exit;
      if Info.dep_0051F36C then
        dep_0051BD90(P, Info, S3)
      else if Info.dep_0051F2A8 then
        if not dep_0051C844(S2, Info, V2, P) then Exit;
      if Info.dep_0051F2C8 then
      begin
        if Info.dep_0051F1E8 then
          case dep_00517E6C(Info.V2) of
            1: PShortint(P)^ := V;
            2: PSmallint(P)^ := V;
            3: PInteger(P)^ := V;
            4: PInt64(P)^ := V;
          else
            Exit;
          end
        else
          case dep_00517E6C(Info.V2) of
            1: PByte(P)^ := V;
            2: PWord(P)^ := V;
            3: PCardinal(P)^ := V;
            4: PInt64(P)^ := V;
          else
            Exit;
          end;
      end
      else if Info.dep_0051F34C then
        case dep_00517E6C(Info.V2) of
          3: PSingle(P)^ := V;
          4: PDouble(P)^ := V;
          5: PExtended(P)^ := V;
        else
          Exit;
        end
      else if Info.dep_0051F32C then
        PString(P)^ := V
      else if Info.dep_0051F30C then
        PBoolean(P)^ := V;
    end;
    Result := True;
  except
    Result := False;
  end;
end;
end.
