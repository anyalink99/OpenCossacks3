unit GB004A0A78;
interface
type
TDummy = array of array of Byte;
TLocalFile = packed record
  Sig: Integer;
  Version, Flags, Method, Time, Date: Word;
  CRC, CompSize, UncompSize: Integer;
  NameLen, ExtraLen: Word;
  Name, Extra, Data: string;
end;
TFileHeader = packed record
  Sig: Integer;
  VersionMade, Version, Flags, Method, Time, Date: Word;
  CRC, CompSize, UncompSize: Integer;
  NameLen, ExtraLen, CommentLen, DiskStart, IntAttr: Word;
  ExtAttr, LocalOffset: Integer;
  Name, Extra, Comment: string;
end;
TEndRec = packed record
  Sig: Integer;
  Disk, DiskCD, Entries, Total: Word;
  Size, Offset: Integer;
  CommentLen: Word;
  Pad: Word;
  Comment: string;
end;
TStr = class(TObject)
  function GetSize: Int64; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Integer): Integer; virtual;
  function dep_00427C64: Int64;
end;
TZip = class(TObject)
  FLocals: array of TLocalFile;
  FHeaders: array of TFileHeader;
  FEnd: TEndRec;
  procedure sub_004A0A78(S: TStr);
end;
implementation
function TStr.GetSize: Int64; begin Result := 0; end;
procedure TStr.V1; begin end;
procedure TStr.V2; begin end;
function TStr.Read(var Buffer; Count: Integer): Integer; begin Result := 0; end;
function TStr.dep_00427C64: Int64; begin Result := 0; end;
procedure TZip.sub_004A0A78(S: TStr);
var ID: Integer; N: Integer;
begin
  N := 0;
  repeat
    ID := 0;
    S.Read(ID, 4);
    if S.GetSize = S.dep_00427C64 then Exit;
  until ID = $04034B50;
  repeat
    if ID = $04034B50 then
    begin
      Inc(N);
      SetLength(FLocals, N);
      SetLength(FHeaders, N);
      with FLocals[N - 1] do
      begin
        Sig := ID;
        S.Read(Version, 26);
        SetLength(Name, NameLen);
        S.Read(PChar(Name)^, NameLen);
        SetLength(Extra, ExtraLen);
        S.Read(PChar(Extra)^, ExtraLen);
        SetLength(Data, CompSize);
        S.Read(PChar(Data)^, CompSize);
      end;
    end;
    ID := 0;
    S.Read(ID, 4);
  until ID <> $04034B50;
  N := 0;
  repeat
    if ID = $02014B50 then
    begin
      Inc(N);
      with FHeaders[N - 1] do
      begin
        Sig := ID;
        S.Read(VersionMade, 2);
        S.Read(Version, 26);
        S.Read(CommentLen, 2);
        S.Read(DiskStart, 2);
        S.Read(IntAttr, 2);
        S.Read(ExtAttr, 4);
        S.Read(LocalOffset, 4);
        SetLength(Name, NameLen);
        S.Read(PChar(Name)^, NameLen);
        SetLength(Extra, ExtraLen);
        S.Read(PChar(Extra)^, ExtraLen);
        SetLength(Comment, CommentLen);
        S.Read(PChar(Comment)^, CommentLen);
      end;
    end;
    ID := 0;
    S.Read(ID, 4);
  until ID <> $02014B50;
  if ID = $06054B50 then
  begin
    FEnd.Sig := ID;
    S.Read(FEnd.Disk, 18);
    SetLength(FEnd.Comment, FEnd.CommentLen);
    S.Read(PChar(FEnd.Comment)^, FEnd.CommentLen);
  end;
end;
end.
