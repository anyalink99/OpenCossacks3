//SYM AdjustLineBreaks
//SIZE 422
unit GB0040C4A0;
interface
type
  TTextLineBreakStyle = (tlbsLF, tlbsCRLF);
function dep_00411A14(P: PChar): PChar;
function dep_004119F4(const Str: PChar): Integer;
function AdjustLineBreaks(const S: string; Style: TTextLineBreakStyle): string;
var
  dep_008F2838: set of Char;
implementation
function dep_00411A14(P: PChar): PChar; begin Result := nil; end;
function dep_004119F4(const Str: PChar): Integer; begin Result := 0; end;
function AdjustLineBreaks(const S: string; Style: TTextLineBreakStyle): string;
var
  Source, SourceEnd, Dest: PChar;
  DestLen: Integer;
  L: Integer;
begin
  Source := Pointer(S);
  SourceEnd := Source + Length(S);
  DestLen := Length(S);
  while Source < SourceEnd do
  begin
    case Source^ of
      #10:
        if Style = tlbsCRLF then
          Inc(DestLen);
      #13:
        if Style = tlbsCRLF then
          if Source[1] = #10 then
            Inc(Source)
          else
            Inc(DestLen)
        else
          if Source[1] = #10 then
            Dec(DestLen);
    else
      if PChar(Integer(Source))^ in dep_008F2838 then
      begin
        Source := dep_00411A14(Source);
        continue;
      end;
    end;
    Inc(Source);
  end;
  if DestLen = Length(Source) then
    Result := S
  else
  begin
    Source := Pointer(S);
    SetString(Result, nil, DestLen);
    Dest := Pointer(Result);
    while Source < SourceEnd do
      case Source^ of
        #10:
          begin
            if Style = tlbsCRLF then
            begin
              Dest^ := #13;
              Inc(Dest);
            end;
            Dest^ := #10;
            Inc(Dest);
            Inc(Source);
          end;
        #13:
          begin
            if Style = tlbsCRLF then
            begin
              Dest^ := #13;
              Inc(Dest);
            end;
            Dest^ := #10;
            Inc(Dest);
            Inc(Source);
            if Source^ = #10 then Inc(Source);
          end;
      else
        if PChar(Integer(Source))^ in dep_008F2838 then
        begin
          L := dep_004119F4(Source);
          Move(Source^, Dest^, L);
          Inc(Dest, L);
          Inc(Source, L);
          continue;
        end;
        Dest^ := Source^;
        Inc(Dest);
        Inc(Source);
      end;
  end;
  if False then begin Source := @Result; Source := @Source; SourceEnd := @SourceEnd; Dest := @Dest; end;
end;
end.
