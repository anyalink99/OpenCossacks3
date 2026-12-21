unit dsCommon;
{$I oc3.inc}

{ Script library common classes (native code 0x5172C4..0x517E6C): the persistent object list of the script
  compiler and the base tokenizer. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. Token kinds: 0 error, 1 end of text, 2 string, 3 integer, 4 float, 5 identifier,
  7 ':=', 8 '=', 9 '<>', 10 '<', 11 '>', 12 '<=', 13 '>=', 14 '(', 15 ')', 16 '[', 17 ']', 18 ':', 19 ';',
  20 '.', 21 '..', 22 ',', 23 '*', 24 '/', 25 '+', 26 '-', 27 '#'. }

interface

uses SysUtils, Types, OSWPersistentClasses;

type
  TDSList = class(TPersistentObjectList)
  public
    constructor Create; override;                { 0x5172C4 }
  end;

{$A-}
  TDSToken = class(TObject)
  public
    FPos: Integer;                               { 04 }
    FText: string;                               { 08 }
    FIntValue: Integer;                          { 0C }
    FFloatValue: Single;                         { 10 }
    FKind: Byte;                                 { 14 }
    FCaret: TPoint;                              { 15 }
    procedure Sub_00517300; virtual;             { 0x517300  Clear }
    procedure Sub_0051732C(Source: TDSToken); virtual; { 0x51732C  Assign }
  end;
{$A8}  // Delphi 7 {$A+}; in FPC {$A+} would select the default C alignment

  TDSTokenizer = class(TObject)
  public
    FText: string;                               { 04 }
    FPos: Integer;                               { 08 }
    FLineStart: Integer;                         { 0C }
    FCaret: TPoint;                              { 10 }
    FPrevToken: TDSToken;                        { 18 }
    FToken: TDSToken;                            { 1C }
    FNextToken: TDSToken;                        { 20 }
    constructor Create;                          { 0x517364 }
    destructor Destroy; override;                { 0x5173C0 }
    procedure Sub_00517E00; virtual;             { 0x517E00  create the token objects }
    procedure Sub_00517458; virtual;             { 0x517458  scan the next token into FNextToken }
    procedure Sub_00517400(const Text: string);  { set the source text and read the first token }
    function Sub_00517C98: Byte;                 { advance; result = kind of the new current token }
    procedure Sub_00517CCC;                      { skip blanks, line breaks and comments }
    function Sub_00517DB4(Kind: Byte): Boolean;  { current token has Kind: advance }
    function Sub_00517DCC(const Text: string): Boolean; { current token text is Text (SameText): advance }
    function Sub_00517DF0: Byte;                 { current kind, then advance }
  end;

implementation

uses
  D7StrFloat;

{ TDSList }

constructor TDSList.Create;
begin
  inherited Create;
  OwnsItems := False;
end;

{ TDSToken }

procedure TDSToken.Sub_00517300;
begin
  FText := '';
  FIntValue := 0;
  FFloatValue := 0;
  FKind := 0;
  FCaret.X := 0;
  FCaret.Y := 0;
  FPos := 0;
end;

procedure TDSToken.Sub_0051732C(Source: TDSToken);
begin
  FText := Source.FText;
  FIntValue := Source.FIntValue;
  FFloatValue := Source.FFloatValue;
  FKind := Source.FKind;
  FCaret.X := Source.FCaret.X;
  FCaret.Y := Source.FCaret.Y;
  FPos := Source.FPos;
end;

{ TDSTokenizer }

constructor TDSTokenizer.Create;
begin
  inherited Create;
  FText := '';
  FPos := 1;
  FLineStart := 1;
  Sub_00517E00;
  FPrevToken.Sub_00517300;
  FToken.Sub_00517300;
  FNextToken.Sub_00517300;
end;

destructor TDSTokenizer.Destroy;
begin
  FPrevToken.Free;
  FToken.Free;
  FNextToken.Free;
  inherited Destroy;
end;

procedure TDSTokenizer.Sub_00517E00;
begin
  FPrevToken := TDSToken.Create;
  FToken := TDSToken.Create;
  FNextToken := TDSToken.Create;
end;

procedure TDSTokenizer.Sub_00517400(const Text: string);
begin
  FPrevToken.Sub_00517300;
  FToken.Sub_00517300;
  FNextToken.Sub_00517300;
  FCaret := Point(0, 0);
  FPos := 1;
  FLineStart := 1;
  FText := Text;
  Sub_00517C98;
end;

function TDSTokenizer.Sub_00517C98: Byte;
begin
  FPrevToken.Sub_0051732C(FToken);
  FToken.Sub_0051732C(FNextToken);
  Result := FToken.FKind;
  FNextToken.Sub_00517300;
  Sub_00517458;
end;

procedure TDSTokenizer.Sub_00517CCC;
label
  Again;
var
  I, J, Len: Integer;
begin
  Len := Length(FText);
Again:
  for I := FPos to Len do
  begin
    case FText[I] of
      #9, #13, ' ': ;
      #10:
        begin
          Inc(FCaret.Y);
          FLineStart := I;
        end;
      '/':
        if (I < Len) and (FText[I + 1] = '/') then
        begin
          for J := I + 1 to Len do
            if FText[J] = #10 then
            begin
              Inc(FCaret.Y);
              FPos := J + 1;
              FLineStart := J;
              goto Again;
            end;
          FPos := Len + 1;
          Exit;
        end
        else
        begin
          FPos := I;
          Exit;
        end;
      '{':
        begin
          for J := I + 1 to Len do
            case FText[J] of
              #10:
                begin
                  Inc(FCaret.Y);
                  FLineStart := J;
                end;
              '}':
                begin
                  FPos := J + 1;
                  goto Again;
                end;
            end;
          FPos := Len + 1;
          Exit;
        end;
    else
      begin
        FPos := I;
        Exit;
      end;
    end;
  end;
  FPos := Len + 1;
end;

procedure TDSTokenizer.Sub_00517458;
label
  LString, LDone;
var
  Len, Start, P0, N: Integer;
  C: Char;
  T: TDSToken;
begin
  FNextToken.Sub_00517300;
  Len := Length(FText);
  Sub_00517CCC;
  FCaret.X := FPos - FLineStart;
  T := FNextToken;
  T.FCaret.X := FCaret.X;
  T.FCaret.Y := FCaret.Y;
  T.FPos := FPos;
  if Len < FPos then
  begin
    T.FKind := 1;
    Exit;
  end;
  C := FText[FPos];
  Start := FPos;
  P0 := FPos;
  case C of
    '[': begin T.FKind := 16; Inc(FPos); end;
    ']': begin T.FKind := 17; Inc(FPos); end;
    '(': begin T.FKind := 14; Inc(FPos); end;
    ')': begin T.FKind := 15; Inc(FPos); end;
    '+': begin T.FKind := 25; Inc(FPos); end;
    '-': begin T.FKind := 26; Inc(FPos); end;
    '*': begin T.FKind := 23; Inc(FPos); end;
    '/': begin T.FKind := 24; Inc(FPos); end;
    ',': begin T.FKind := 22; Inc(FPos); end;
    ';': begin T.FKind := 19; Inc(FPos); end;
    '#':
      begin
        if (Len > FPos) and (FText[FPos + 1] in ['0'..'9']) then
          goto LString;
        T.FKind := 27;
        Inc(FPos);
      end;
    ':':
      begin
        if (Len > FPos) and (FText[FPos + 1] = '=') then
        begin
          T.FKind := 7;
          Inc(FPos);
        end
        else
          T.FKind := 18;
        Inc(FPos);
      end;
    '<':
      begin
        if (Len > FPos) and (FText[FPos + 1] = '=') then
        begin
          T.FKind := 12;
          Inc(FPos);
        end
        else if (Len > FPos) and (FText[FPos + 1] = '>') then
        begin
          T.FKind := 9;
          Inc(FPos);
        end
        else
          T.FKind := 10;
        Inc(FPos);
      end;
    '>':
      begin
        if (Len > FPos) and (FText[FPos + 1] = '=') then
        begin
          T.FKind := 13;
          Inc(FPos);
        end
        else
          T.FKind := 11;
        Inc(FPos);
      end;
    '=': begin T.FKind := 8; Inc(FPos); end;
    '$', '.', '0'..'9':
      begin
        if (FText[FPos] = '.') and not ((Len > FPos) and (FText[FPos + 1] in ['0'..'9'])) then
        begin
          T.FKind := 20;
          Inc(FPos);
          if (Len >= FPos) and (FText[FPos] = '.') then
          begin
            T.FKind := 21;
            Inc(FPos);
          end;
        end
        else if FText[FPos] = '$' then
        begin
          T.FKind := 3;
          Inc(FPos);
          T.FIntValue := 0;
          while (Len >= FPos) and (FText[FPos] in ['0'..'9', 'A'..'F', 'a'..'f']) do
          begin
            case FText[FPos] of
              '0'..'9': T.FIntValue := Ord(FText[FPos]) + (T.FIntValue shl 4) - $30;
              'A'..'F': T.FIntValue := Ord(FText[FPos]) + (T.FIntValue shl 4) - $41 + 10;
              'a'..'f': T.FIntValue := Ord(FText[FPos]) + (T.FIntValue shl 4) - $61 + 10;
            end;
            Inc(FPos);
          end;
          if (Len >= FPos) and (FText[FPos] in ['A'..'Z', 'a'..'z']) then
            T.FKind := 0;
          if T.FKind <> 3 then
            T.FIntValue := 0;
        end
        else if (FText[FPos] = '0') and (Len > FPos) and (FText[FPos + 1] in ['B', 'b']) then
        begin
          T.FKind := 3;
          Inc(FPos, 2);
          T.FIntValue := 0;
          while (Len >= FPos) and (FText[FPos] in ['0'..'1']) do
          begin
            T.FIntValue := T.FIntValue shl 1;
            if FText[FPos] = '1' then
              T.FIntValue := T.FIntValue or 1;
            Inc(FPos);
          end;
          if (Len >= FPos) and (FText[FPos] in ['2'..'9', 'A'..'Z', 'a'..'z']) then
            T.FKind := 0;
          if T.FKind <> 3 then
            T.FIntValue := 0;
        end
        else
        begin
          T.FKind := 3;
          while (Len >= FPos) and (FText[FPos] in ['0'..'9']) do
            Inc(FPos);
          if (Len >= FPos) and (FText[FPos] = '.') and not ((Len > FPos) and (FText[FPos + 1] = '.')) then
          begin
            T.FKind := 4;
            Inc(FPos);
            while (Len >= FPos) and (FText[FPos] in ['0'..'9']) do
              Inc(FPos);
          end;
          if (Len >= FPos) and (FText[FPos] in ['A'..'Z', 'a'..'z']) then
            T.FKind := 0;
          case T.FKind of
            3:
              begin
                T.FText := Copy(FText, Start, FPos - Start);
                if not D7TryStrToInt(T.FText, T.FIntValue) then
                  T.FKind := 0;
              end;
            4:
              begin
                T.FText := Copy(FText, Start, FPos - Start);
                if DefaultFormatSettings.DecimalSeparator <> '.' then
                  T.FText := StringReplace(T.FText, '.', string(DefaultFormatSettings.DecimalSeparator),
                    [rfReplaceAll, rfIgnoreCase]);
                if not D7TryStrToFloat(T.FText, T.FFloatValue) then
                  T.FKind := 0;
              end;
          end;
        end;
      end;
    '"', '''':
      begin
      LString:
        T.FKind := 2;
        while (Len >= FPos) and (T.FKind = 2) do
        begin
          if FText[FPos] = '#' then
          begin
            Inc(FPos);
            N := 0;
            while (Len > FPos) and (FText[FPos] in ['0'..'9']) do
            begin
              N := Ord(FText[FPos]) + N * 10 - $30;
              Inc(FPos);
              if N > 255 then
                Break;
            end;
            if (FText[FPos - 1] = '#') or (N > 255) or
              (FText[FPos] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) then
            begin
              T.FKind := 0;
              goto LDone;
            end;
            T.FText := T.FText + Chr(N);
          end;
          if not (FText[FPos] in ['"', '''']) then
            goto LDone;
          C := FText[FPos];
          Inc(FPos);
          Start := FPos;
          while Len >= FPos do
          begin
            if FText[FPos] = C then
            begin
              if (Len >= FPos + 1) and (FText[FPos + 1] = C) then
              begin
                Inc(FPos, 2);
                T.FText := T.FText + Copy(FText, Start, FPos - Start - 1);
                Start := FPos;
              end
              else
                Break;
            end
            else
              Inc(FPos);
          end;
          if (Len < FPos) or (FText[FPos] <> C) then
          begin
            T.FKind := 0;
            goto LDone;
          end;
          Inc(FPos);
          T.FText := T.FText + Copy(FText, Start, FPos - Start - 1);
        end;
      end;
    'A'..'Z', '_', 'a'..'z':
      begin
        T.FKind := 5;
        Inc(FPos);
        while (Len >= FPos) and (FText[FPos] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) do
          Inc(FPos);
      end;
  end;
LDone:
  if T.FKind <> 2 then
    T.FText := Copy(FText, Start, FPos - Start);
  FCaret.X := FCaret.X + FPos - P0;
end;

function TDSTokenizer.Sub_00517DB4(Kind: Byte): Boolean;
begin
  Result := Kind = FToken.FKind;
  if Result then
    Sub_00517C98;
end;

function TDSTokenizer.Sub_00517DCC(const Text: string): Boolean;
begin
  Result := SameText(FToken.FText, Text);
  if Result then
    Sub_00517C98;
end;

function TDSTokenizer.Sub_00517DF0: Byte;
begin
  Result := FToken.FKind;
  Sub_00517C98;
end;

{ Initialization 0x517E64 / finalization 0x517E34 only count the unit references. }

end.
