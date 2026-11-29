unit GB005F9F3C;
interface
type
WordRec = packed record Lo, Hi: Byte; end;
procedure dep_005F9B90(var B: Byte; F: Boolean);
procedure dep_005F9B6C(P: PChar);
function dep_005F9DE8(const S: ShortString): Word;
function dep_00408EC4(C: Char): SmallInt; stdcall;
function dep_0040C978(const S: string): Integer;
function sub_005F9F3C(S: string; Wait: Boolean): Boolean;
implementation
procedure dep_005F9B90(var B: Byte; F: Boolean); begin end;
procedure dep_005F9B6C(P: PChar); begin end;
function dep_005F9DE8(const S: ShortString): Word; begin Result := 0; end;
function dep_00408EC4(C: Char): SmallInt; stdcall; begin Result := 0; end;
function dep_0040C978(const S: string): Integer; begin Result := 0; end;
function sub_005F9F3C(S: string; Wait: Boolean): Boolean;
var B2, B3, B4, B5, FoundClose: Boolean; PosSpace: Byte;
  I, Len: Integer; VK: Word; Count: Word; SS: string[20];
  procedure dep_005F9ED8;
  begin
    if Wait and B2 and B3 and B4 and B5 and (VK = 0) and (S = '') and Result then ;
  end;
  procedure dep_005F9BE0(K: Byte; N: Word; Up: Boolean);
  begin
    if Wait then ;
  end;
  procedure dep_005F9D10(K: Word; N: Word; Up: Boolean);
  begin
    if Wait then ;
  end;
begin
  Result := False;
  B2 := False;
  B3 := False;
  B4 := False;
  B5 := False;
  I := 1;
  Len := Length(S);
  if Len = 0 then Exit;
  while I <= Len do begin
    case S[I] of
      '(': begin
        B2 := True;
        Inc(I);
      end;
      ')': begin
        B2 := False;
        dep_005F9ED8;
        Inc(I);
      end;
      '%': begin
        B5 := True;
        dep_005F9BE0($12, 1, False);
        Inc(I);
      end;
      '+': begin
        B3 := True;
        dep_005F9BE0($10, 1, False);
        Inc(I);
      end;
      '^': begin
        B4 := True;
        dep_005F9BE0($11, 1, False);
        Inc(I);
      end;
      '{': begin
        Count := 1;
        if S[I + 1] = '{' then begin
          VK := $DB;
          dep_005F9B90(WordRec(VK).Hi, True);
          dep_005F9D10(VK, 1, True);
          dep_005F9ED8;
          Inc(I, 3);
        end else begin
          SS := '';
          FoundClose := False;
          while I <= Len do begin
            Inc(I);
            if S[I] = '}' then begin
              FoundClose := True;
              Inc(I);
              Break;
            end;
            SS := SS + UpCase(S[I]);
          end;
          if not FoundClose then begin
            dep_005F9B6C('No Close');
            Exit;
          end;
          if S[I] = '}' then begin
            VK := $DD;
            dep_005F9B90(WordRec(VK).Hi, True);
            dep_005F9D10(VK, 1, True);
            dep_005F9ED8;
            Inc(I);
          end else begin
            PosSpace := Pos(' ', SS);
            if PosSpace <> 0 then begin
              Count := dep_0040C978(Copy(SS, PosSpace + 1, Length(SS) - PosSpace));
              SS := Copy(SS, 1, PosSpace - 1);
            end;
            if Length(SS) = 1 then VK := dep_00408EC4(SS[1]) else VK := dep_005F9DE8(SS);
            if VK <> $FFFF then begin
              dep_005F9D10(VK, Count, True);
              dep_005F9ED8;
            end;
          end;
        end;
      end;
      '~': begin
        dep_005F9BE0($0D, 1, True);
        dep_005F9ED8;
        Inc(I);
      end;
    else
      VK := dep_00408EC4(S[I]);
      if VK <> $FFFF then begin
        dep_005F9D10(VK, 1, True);
        dep_005F9ED8;
      end else
        dep_005F9B6C('Invalid KeyName');
      Inc(I);
    end;
  end;
  Result := True;
  dep_005F9ED8;
end;
end.
