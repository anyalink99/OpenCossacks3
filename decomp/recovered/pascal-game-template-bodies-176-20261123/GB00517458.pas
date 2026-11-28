unit GB00517458;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
{$A1}
TToken = class(TObject)
  F4: Integer;
  Text: AnsiString;
  Value: Integer;
  FValue: Single;
  Kind: Byte;
  F15: Integer;
  F19: Integer;
  procedure Clear; virtual;
end;
{$A8}
TX = class(TObject)
  FSource: AnsiString;
  FPos: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  FToken: TToken;
  procedure dep_00517CCC;
  procedure sub_00517458;
end;
var
  dep_008FCCD4: PChar;
function dep_0040C9CC(const S: AnsiString; out Value: Integer): Boolean;
function dep_0040EB54(const S: AnsiString; out Value: Single): Boolean;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString;
implementation
procedure TToken.Clear; begin end;
procedure TX.dep_00517CCC; begin end;
function dep_0040C9CC(const S: AnsiString; out Value: Integer): Boolean; begin Result := False; end;
function dep_0040EB54(const S: AnsiString; out Value: Single): Boolean; begin Result := False; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString; begin end;
procedure TX.sub_00517458;
label LStr, L1, L2;
var Start: Integer; C: Char; Z0: Byte; N: Integer; Len, P0: Integer;
begin
  FToken.Clear;
  Len := Length(FSource);
  dep_00517CCC;
  if False then goto L1;
  if False then goto L2;
  F10 := FPos - FC;
L1:
  with FToken do
  begin
    F15 := Self.F10;
    F19 := Self.F14;
    F4 := Self.FPos;
  if Len < Self.FPos then
    Kind := 1
  else
  begin
  L2:
    C := FSource[FPos];
    Start := FPos;
    P0 := FPos;
    case C of
      '[': begin FToken.Kind := 16; Inc(FPos); end;
      ']': begin FToken.Kind := 17; Inc(FPos); end;
      '(': begin FToken.Kind := 14; Inc(FPos); end;
      ')': begin FToken.Kind := 15; Inc(FPos); end;
      '+': begin FToken.Kind := 25; Inc(FPos); end;
      '-': begin FToken.Kind := 26; Inc(FPos); end;
      '*': begin FToken.Kind := 23; Inc(FPos); end;
      '/': begin FToken.Kind := 24; Inc(FPos); end;
      ',': begin FToken.Kind := 22; Inc(FPos); end;
      ';': begin FToken.Kind := 19; Inc(FPos); end;
      '#':
        begin
          if (Len > FPos) and (FSource[FPos + 1] in ['0'..'9']) then goto LStr;
          FToken.Kind := 27;
          Inc(FPos);
        end;
      ':':
        begin
          if (Len > FPos) and (FSource[FPos + 1] = '=') then
          begin
            FToken.Kind := 7;
            Inc(FPos);
          end
          else
            FToken.Kind := 18;
          Inc(FPos);
        end;
      '<':
        begin
          if (Len > FPos) and (FSource[FPos + 1] = '=') then
          begin
            FToken.Kind := 12;
            Inc(FPos);
          end
          else if (Len > FPos) and (FSource[FPos + 1] = '>') then
          begin
            FToken.Kind := 9;
            Inc(FPos);
          end
          else
            FToken.Kind := 10;
          Inc(FPos);
        end;
      '>':
        begin
          if (Len > FPos) and (FSource[FPos + 1] = '=') then
          begin
            FToken.Kind := 13;
            Inc(FPos);
          end
          else
            FToken.Kind := 11;
          Inc(FPos);
        end;
      '=': begin FToken.Kind := 8; Inc(FPos); end;
      '$', '.', '0'..'9':
        begin
          if (FSource[FPos] = '.') and not ((Len > FPos) and (FSource[FPos + 1] in ['0'..'9'])) then
          begin
            FToken.Kind := 20;
            Inc(FPos);
            if (Len >= FPos) and (FSource[FPos] = '.') then
            begin
              FToken.Kind := 21;
              Inc(FPos);
            end;
          end
          else if FSource[FPos] = '$' then
          begin
            FToken.Kind := 3;
            Inc(FPos);
            FToken.Value := 0;
            while (Len >= FPos) and (FSource[FPos] in ['0'..'9', 'A'..'F', 'a'..'f']) do
            begin
              case FSource[FPos] of
                '0'..'9': FToken.Value := FToken.Value shl 4 + Ord(FSource[FPos]) - Ord('0');
                'a'..'f': FToken.Value := FToken.Value shl 4 + Ord(FSource[FPos]) - Ord('a') + 10;
                'A'..'F': FToken.Value := FToken.Value shl 4 + Ord(FSource[FPos]) - Ord('A') + 10;
              end;
              Inc(FPos);
            end;
            Z0 := Z0;
            if (Len >= FPos) and (FSource[FPos] in ['A'..'Z', 'a'..'z']) then FToken.Kind := 0;
            if FToken.Kind <> 3 then FToken.Value := 0;
          end
          else if (FSource[FPos] = '0') and ((Len > FPos) and (FSource[FPos + 1] in ['B', 'b'])) then
          begin
            FToken.Kind := 3;
            Inc(FPos, 2);
            FToken.Value := 0;
            while (Len >= FPos) and (FSource[FPos] in ['0'..'1']) do
            begin
              FToken.Value := FToken.Value shl 1;
              if FSource[FPos] = '1' then FToken.Value := FToken.Value or 1;
              Inc(FPos);
            end;
            if (Len >= FPos) and (FSource[FPos] in ['2'..'9', 'A'..'Z', 'a'..'z']) then FToken.Kind := 0;
            if FToken.Kind <> 3 then FToken.Value := 0;
          end
          else
          begin
            FToken.Kind := 3;
            while (Len >= FPos) and (FSource[FPos] in ['0'..'9']) do Inc(FPos);
            if (Len >= FPos) and (FSource[FPos] = '.') and not ((Len > FPos) and (FSource[FPos + 1] = '.')) then
            begin
              FToken.Kind := 4;
              Inc(FPos);
              while (Len >= FPos) and (FSource[FPos] in ['0'..'9']) do Inc(FPos);
            end;
            if (Len >= FPos) and (FSource[FPos] in ['A'..'Z', 'a'..'z']) then FToken.Kind := 0;
            case FToken.Kind of
              3:
                begin
                  FToken.Text := Copy(FSource, Start, FPos - Start);
                  if not dep_0040C9CC(FToken.Text, FToken.Value) then FToken.Kind := 0;
                end;
              4:
                begin
                  FToken.Text := Copy(FSource, Start, FPos - Start);
                  if dep_008FCCD4^ <> '.' then
                    FToken.Text := dep_00412404(FToken.Text, '.', dep_008FCCD4^, [rfReplaceAll, rfIgnoreCase]);
                  if not dep_0040EB54(FToken.Text, FToken.FValue) then FToken.Kind := 0;
                end;
            end;
          end;
        end;
      '"', '''':
        begin
        LStr:
          FToken.Kind := 2;
          while (Len >= FPos) and (FToken.Kind = 2) do
          begin
            if FSource[FPos] = '#' then
            begin
              Inc(FPos);
              N := 0;
              while (Len > FPos) and (FSource[FPos] in ['0'..'9']) do
              begin
                N := N * 10 + Ord(FSource[FPos]) - Ord('0');
                Inc(FPos);
                if N > 255 then Break;
              end;
              if (FSource[FPos - 1] = '#') or (N > 255) or (FSource[FPos] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) then
              begin
                FToken.Kind := 0;
                Break;
              end;
              FToken.Text := FToken.Text + Chr(N);
            end;
            if not (FSource[FPos] in ['"', '''']) then Break;
            C := FSource[FPos];
            Inc(FPos);
            Start := FPos;
            while Len >= FPos do
            begin
              if FSource[FPos] = C then
              begin
                if (Len >= FPos + 1) and (FSource[FPos + 1] = C) then
                begin
                  Inc(FPos, 2);
                  FToken.Text := FToken.Text + Copy(FSource, Start, FPos - Start - 1);
                  Start := FPos;
                end
                else
                  Break;
              end
              else
                Inc(FPos);
P0 := P0; 
            end;
            if (Len < FPos) or (FSource[FPos] <> C) then
            begin
              FToken.Kind := 0;
              Break;
            end;
            Inc(FPos);
            FToken.Text := FToken.Text + Copy(FSource, Start, FPos - Start - 1);
          end;
        end;
      'A'..'Z', '_', 'a'..'z':
        begin
          FToken.Kind := 5;
          Inc(FPos);
          while (Len >= FPos) and (FSource[FPos] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) do Inc(FPos);
        end;
    end;
    if FToken.Kind <> 2 then FToken.Text := Copy(FSource, Start, FPos - Start);
    F10 := F10 + FPos - P0;
  end;
  end;
  while False and (@N = nil) do ;
end;
end.
