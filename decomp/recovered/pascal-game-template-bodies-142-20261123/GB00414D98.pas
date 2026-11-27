unit GB00414D98;
interface
type
TRF = (rfReplaceAll, rfIgnoreCase);
TRFs = set of TRF;
TIntArr = array[0..16383] of Integer;
PIntArr = ^TIntArr;
TPosEx = function(const SubStr, S: AnsiString; Offset: Integer): Integer;
var
  dep_008FF9FC: array[Char] of Char;
  dep_008FFAFC: Cardinal;
function dep_00408214: Cardinal;
procedure dep_00414B10;
function dep_00414C68(const SubStr, S: AnsiString; Offset: Integer): Integer;
function dep_00414B3C(const SubStr, S: AnsiString; Offset: Integer): Integer;
function sub_00414D98(const S, OldPattern, NewPattern: AnsiString; Flags: TRFs): AnsiString;
implementation
function dep_00408214: Cardinal; begin Result := 0; end;
procedure dep_00414B10; begin end;
function dep_00414C68(const SubStr, S: AnsiString; Offset: Integer): Integer; begin Result := 0; end;
function dep_00414B3C(const SubStr, S: AnsiString; Offset: Integer): Integer; begin Result := 0; end;
function sub_00414D98(const S, OldPattern, NewPattern: AnsiString; Flags: TRFs): AnsiString;
var
  SrcLen, OldLen, NewLen, Found, Count, Start, Match, Matches, BufSize, Remainder: Integer;
  PosExFunction: TPosEx;
  PBuffer: PIntArr;
  PSrc, P, PRes: PChar;
  Ch: Char;
  Buffer: array[0..15] of Integer;
begin
  SrcLen := Length(S);
  OldLen := Length(OldPattern);
  NewLen := Length(NewPattern);
  if (OldLen = 0) or (SrcLen < OldLen) then
  begin
    if SrcLen = 0 then
      Result := ''
    else
      Result := S;
    Exit;
  end;
  if rfIgnoreCase in Flags then
  begin
    PosExFunction := dep_00414C68;
    if dep_00408214 <> dep_008FFAFC then
      dep_00414B10;
  end
  else
    PosExFunction := dep_00414B3C;
  if rfReplaceAll in Flags then
  begin
    if (OldLen = 1) and (NewLen = 1) then
    begin
      Remainder := SrcLen;
      SetLength(Result, Remainder);
      P := Pointer(Result);
      Move(Pointer(S)^, P^, Remainder);
      if rfIgnoreCase in Flags then
      begin
        Ch := dep_008FF9FC[OldPattern[1]];
        repeat
          Dec(Remainder);
          if dep_008FF9FC[P[Remainder]] = Ch then
            P[Remainder] := NewPattern[1];
        until Remainder = 0;
      end
      else
      begin
        repeat
          Dec(Remainder);
          if P[Remainder] = OldPattern[1] then
            P[Remainder] := NewPattern[1];
        until Remainder = 0;
      end;
      Exit;
    end;
    Found := PosExFunction(OldPattern, S, 1);
    if Found <> 0 then
    begin
      PBuffer := @Buffer;
      BufSize := 16;
      Matches := 1;
      PBuffer[0] := Found;
      repeat
        Inc(Found, OldLen);
        Found := PosExFunction(OldPattern, S, Found);
        if Found > 0 then
        begin
          if Matches = BufSize then
          begin
            Inc(BufSize, BufSize shr 1);
            if PBuffer = @Buffer then
            begin
              GetMem(PBuffer, BufSize * SizeOf(Integer));
              Move(Buffer, PBuffer^, SizeOf(Buffer));
            end
            else
              ReallocMem(PBuffer, BufSize * SizeOf(Integer));
          end;
          PBuffer[Matches] := Found;
          Inc(Matches);
        end;
      until Found = 0;
      SetLength(Result, SrcLen + (Matches * (NewLen - OldLen)));
      PSrc := Pointer(S);
      PRes := Pointer(Result);
      Start := 1;
      Match := 0;
      repeat
        Found := PBuffer[Match];
        Count := Found - Start;
        Start := Found + OldLen;
        if Count > 0 then
        begin
          Move(PSrc^, PRes^, Count);
          Inc(PRes, Count);
        end;
        Inc(PSrc, Count + OldLen);
        Move(Pointer(NewPattern)^, PRes^, NewLen);
        Inc(PRes, NewLen);
        Inc(Match);
      until Match = Matches;
      Remainder := SrcLen - Start;
      if Remainder >= 0 then
        Move(PSrc^, PRes^, Remainder + 1);
      if BufSize <> 16 then
        FreeMem(PBuffer);
    end
    else
      Result := S;
  end
  else
  begin
    Found := PosExFunction(OldPattern, S, 1);
    if Found <> 0 then
    begin
      SetLength(Result, SrcLen - OldLen + NewLen);
      Dec(Found);
      PSrc := Pointer(S);
      PRes := Pointer(Result);
      if NewLen = OldLen then
      begin
        Move(PSrc^, PRes^, SrcLen);
        Inc(PRes, Found);
        Move(Pointer(NewPattern)^, PRes^, NewLen);
      end
      else
      begin
        Move(PSrc^, PRes^, Found);
        Inc(PRes, Found);
        Inc(PSrc, Found + OldLen);
        Move(Pointer(NewPattern)^, PRes^, NewLen);
        Inc(PRes, NewLen);
        Move(PSrc^, PRes^, SrcLen - Found - OldLen);
      end;
    end
    else
      Result := S;
  end;
end;
end.
