unit dsCommon;

interface

uses Types, OSWPersistentClasses;

type
  TDSTokenType = (
    ttError, ttEOF, ttString, ttInteger, ttFloat, ttName, ttKeyword, ttDlmAssign, ttDlmEque,
    ttDlmNotEque, ttDlmLess, ttDlmMore, ttDlmLessEque, ttDlmMoreEque, ttDlmParanthesisLeft,
    ttDlmParanthesisRight, ttDlmBracketLeft, ttDlmBracketRight, ttDlmColon, ttDlmSemicolon,
    ttDlmDot, ttDlmDoubleDot, ttDlmComma, ttDlmMul, ttDlmDiv, ttDlmAdd, ttDlmSub, ttDlmPound); // @size $01
  TDSTokenTypes = set of TDSTokenType; // @size $04
  TDSList = class(TPersistentObjectList) // @size $1C
  public
    constructor Create; override; // @addr $5172C4 @slot $0C
  end;

  TDSToken = class(TObject) // @size $20
  public
    Position: Integer; // @offset $04
    Text: AnsiString; // @offset $08
    IntValue: Integer; // @offset $0C
    FloatValue: Single; // @offset $10
    Kind: TDSTokenType; // @offset $14
    Coordinates: TPoint; // @offset $15
    procedure Reset; virtual; // @addr $517300 @slot $00
    procedure Copy(Source: TDSToken); virtual; // @addr $51732C @slot $04
  end;

  TDSTokenClass = class of TDSToken;

  TDSTokenizer = class(TObject) // @size $24
  public
    Source: AnsiString; // @offset $04
    Position: Integer; // @offset $08
    LineStart: Integer; // @offset $0C
    Coordinates: TPoint; // @offset $10
    Previous: TDSToken; // @offset $18
    Current: TDSToken; // @offset $1C
    Lookahead: TDSToken; // @offset $20
    destructor Destroy; override; // @addr $5173C0
    procedure Start(const Value: AnsiString); // @addr $517400
    function Execute: TDSTokenType; // @addr $517C98
    procedure SetCursor(Cursor: Integer); // @unbound
    procedure TrimWhitespace; // @addr $517CCC
    function TestExecute(Kind: TDSTokenType): Boolean; overload; // @addr $517DB4
    function TestExecute(const Text: AnsiString): Boolean; overload; // @addr $517DCC @identity TestExecuteText
    function GetExecute: TDSTokenType; // @addr $517DF0
    procedure Initialize; virtual; // @addr $517E00 @slot $00
    procedure InternalExecute; virtual; // @addr $517458 @slot $04
    constructor Create; virtual; // @addr $517364 @slot $08
  end;

{$IFDEF FPC}
threadvar
  { 1-based source line of the token the tokenizer last consumed on this
    thread; the 64-bit compiler tags the code it emits with it so script
    errors can name the line }
  DSTokenLine: Integer;
{$ENDIF}

implementation

uses SysUtils;

{ @routine $5172C4 TDSList_Create }
constructor TDSList.Create;
begin
  inherited Create;
  ReleaseStorageOnClear := False;
end;
{ @end $5172C4 }

{ @routine $517300 TDSToken_Reset }
procedure TDSToken.Reset;
begin
  Text := '';
  IntValue := 0;
  FloatValue := 0;
  Kind := ttError;
  Coordinates.X := 0;
  Coordinates.Y := 0;
  Position := 0;
end;
{ @end $517300 }

{ @routine $51732C TDSToken_Copy }
procedure TDSToken.Copy(Source: TDSToken);
begin
  Text := Source.Text;
  IntValue := Source.IntValue;
  FloatValue := Source.FloatValue;
  Kind := Source.Kind;
  Coordinates.X := Source.Coordinates.X;
  Coordinates.Y := Source.Coordinates.Y;
  Position := Source.Position;
end;
{ @end $51732C }

{ @routine $517364 TDSTokenizer_Create }
constructor TDSTokenizer.Create;
begin
  Source := '';
  Position := 1;
  LineStart := Position;
  Initialize;
  Previous.Reset;
  Current.Reset;
  Lookahead.Reset;
end;
{ @end $517364 }

{ @routine $5173C0 TDSTokenizer_Destroy }
destructor TDSTokenizer.Destroy;
begin
  Previous.Free;
  Current.Free;
  Lookahead.Free;
  inherited Destroy;
end;
{ @end $5173C0 }

{ @routine $517400 TDSTokenizer_Start }
procedure TDSTokenizer.Start(const Value: AnsiString);
begin
  Previous.Reset;
  Current.Reset;
  Lookahead.Reset;
  Coordinates := Point(0, 0);
  Position := 1;
  LineStart := Position;
  Source := Value;
  Execute;
end;
{ @end $517400 }

{ @routine $517458 TDSTokenizer_InternalExecute }
procedure TDSTokenizer.InternalExecute;
label
  ReadString;
var
  StartPosition, SourceLength, TokenStart: Integer;
  Delimiter: Char;
  CharacterCode: Integer;
begin
  Lookahead.Reset;
  SourceLength := Length(Source);
  TrimWhitespace;
  Coordinates.X := Position - LineStart;
  Lookahead.Coordinates := Coordinates;
  Lookahead.Position := Position;
  if Position > SourceLength then
  begin
    Lookahead.Kind := ttEOF;
    Exit;
  end;
  Delimiter := Source[Position];
  StartPosition := Position;
  TokenStart := Position;
  case Delimiter of
    '[':
      begin
        Lookahead.Kind := ttDlmBracketLeft;
        Inc(Position);
      end;
    ']':
      begin
        Lookahead.Kind := ttDlmBracketRight;
        Inc(Position);
      end;
    '(':
      begin
        Lookahead.Kind := ttDlmParanthesisLeft;
        Inc(Position);
      end;
    ')':
      begin
        Lookahead.Kind := ttDlmParanthesisRight;
        Inc(Position);
      end;
    '+':
      begin
        Lookahead.Kind := ttDlmAdd;
        Inc(Position);
      end;
    '-':
      begin
        Lookahead.Kind := ttDlmSub;
        Inc(Position);
      end;
    '*':
      begin
        Lookahead.Kind := ttDlmMul;
        Inc(Position);
      end;
    '/':
      begin
        Lookahead.Kind := ttDlmDiv;
        Inc(Position);
      end;
    ',':
      begin
        Lookahead.Kind := ttDlmComma;
        Inc(Position);
      end;
    ';':
      begin
        Lookahead.Kind := ttDlmSemicolon;
        Inc(Position);
      end;
    '#':
      if (Position < SourceLength) and (Source[Position + 1] in ['0'..'9']) then
        goto ReadString
      else
      begin
        Lookahead.Kind := ttDlmPound;
        Inc(Position);
      end;
    ':':
      begin
        if (Position < SourceLength) and (Source[Position + 1] = '=') then
        begin
          Lookahead.Kind := ttDlmAssign;
          Inc(Position);
        end
        else
          Lookahead.Kind := ttDlmColon;
        Inc(Position);
      end;
    '<':
      begin
        if (Position < SourceLength) and (Source[Position + 1] = '=') then
        begin
          Lookahead.Kind := ttDlmLessEque;
          Inc(Position);
        end
        else if (Position < SourceLength) and (Source[Position + 1] = '>') then
        begin
          Lookahead.Kind := ttDlmNotEque;
          Inc(Position);
        end
        else
          Lookahead.Kind := ttDlmLess;
        Inc(Position);
      end;
    '>':
      begin
        if (Position < SourceLength) and (Source[Position + 1] = '=') then
        begin
          Lookahead.Kind := ttDlmMoreEque;
          Inc(Position);
        end
        else
          Lookahead.Kind := ttDlmMore;
        Inc(Position);
      end;
    '=':
      begin
        Lookahead.Kind := ttDlmEque;
        Inc(Position);
      end;
    '$', '.', '0'..'9':
      if (Source[Position] = '.') and ((Position >= SourceLength) or not (Source[Position + 1] in ['0'..'9'])) then
      begin
        Lookahead.Kind := ttDlmDot;
        Inc(Position);
        if (Position <= SourceLength) and (Source[Position] = '.') then
        begin
          Lookahead.Kind := ttDlmDoubleDot;
          Inc(Position);
        end;
      end
      else if Source[Position] = '$' then
      begin
        Lookahead.Kind := ttInteger;
        Inc(Position);
        Lookahead.IntValue := 0;
        while (Position <= SourceLength) and (Source[Position] in ['0'..'9', 'A'..'F', 'a'..'f']) do
        begin
          case Source[Position] of
            '0'..'9':
              Lookahead.IntValue := Ord(Source[Position]) + (Lookahead.IntValue shl 4) - Ord('0');
            'a'..'f':
              Lookahead.IntValue := Ord(Source[Position]) + (Lookahead.IntValue shl 4) - Ord('a') + 10;
            'A'..'F':
              Lookahead.IntValue := Ord(Source[Position]) + (Lookahead.IntValue shl 4) - Ord('A') + 10;
          end;
          Inc(Position);
        end;
        if (Position <= SourceLength) and (Source[Position] in ['A'..'Z', 'a'..'z']) then
          Lookahead.Kind := ttError;
        if Lookahead.Kind <> ttInteger then
          Lookahead.IntValue := 0;
      end
      else if (Source[Position] = '0') and
        ((Position < SourceLength) and (Source[Position + 1] in ['B', 'b'])) then
      begin
        Lookahead.Kind := ttInteger;
        Inc(Position, 2);
        Lookahead.IntValue := 0;
        while (Position <= SourceLength) and (Source[Position] in ['0', '1']) do
        begin
          Lookahead.IntValue := Lookahead.IntValue shl 1;
          if Source[Position] = '1' then
            Lookahead.IntValue := Lookahead.IntValue or 1;
          Inc(Position);
        end;
        if (Position <= SourceLength) and (Source[Position] in ['2'..'9', 'A'..'Z', 'a'..'z']) then
          Lookahead.Kind := ttError;
        if Lookahead.Kind <> ttInteger then
          Lookahead.IntValue := 0;
      end
      else
      begin
        Lookahead.Kind := ttInteger;
        while (Position <= SourceLength) and (Source[Position] in ['0'..'9']) do
          Inc(Position);
        if (Position <= SourceLength) and (Source[Position] = '.') and
          ((Position >= SourceLength) or (Source[Position + 1] <> '.')) then
        begin
          Lookahead.Kind := ttFloat;
          Inc(Position);
          while (Position <= SourceLength) and (Source[Position] in ['0'..'9']) do
            Inc(Position);
        end;
        if (Position <= SourceLength) and (Source[Position] in ['A'..'Z', 'a'..'z']) then
          Lookahead.Kind := ttError;
        case Lookahead.Kind of
          ttInteger:
          begin
            Lookahead.Text := Copy(Source, StartPosition, Position - StartPosition);
            if not TryStrToInt(Lookahead.Text, Lookahead.IntValue) then
              Lookahead.Kind := ttError;
          end;
          ttFloat:
          begin
            Lookahead.Text := Copy(Source, StartPosition, Position - StartPosition);
            if DecimalSeparator <> '.' then
              Lookahead.Text := StringReplace(Lookahead.Text, '.', DecimalSeparator, [rfReplaceAll, rfIgnoreCase]);
            if not TryStrToFloat(Lookahead.Text, Lookahead.FloatValue) then
              Lookahead.Kind := ttError;
          end;
        end;
      end;
    '"', '''':
      begin
ReadString:
        Lookahead.Kind := ttString;
        while (Position <= SourceLength) and (Lookahead.Kind = ttString) do
        begin
          if Source[Position] = '#' then
          begin
            Inc(Position);
            CharacterCode := 0;
            while (Position < SourceLength) and (Source[Position] in ['0'..'9']) do
            begin
              CharacterCode := CharacterCode * 10 + Ord(Source[Position]) - Ord('0');
              Inc(Position);
              if CharacterCode > 255 then
                Break;
            end;
            if (Source[Position - 1] = '#') or (CharacterCode > 255) or
              (Source[Position] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) then
            begin
              Lookahead.Kind := ttError;
              Break;
            end;
            Lookahead.Text := Lookahead.Text + Chr(CharacterCode);
          end;
          if Source[Position] in ['"', ''''] then
          begin
            Delimiter := Source[Position];
            Inc(Position);
            StartPosition := Position;
            while Position <= SourceLength do
              if Source[Position] = Delimiter then
              begin
                if (Position + 1 > SourceLength) or (Source[Position + 1] <> Delimiter) then
                  Break;
                Inc(Position, 2);
                Lookahead.Text := Lookahead.Text + Copy(Source, StartPosition, Position - StartPosition - 1);
                StartPosition := Position;
              end
              else
                Inc(Position);
            if (Position > SourceLength) or (Source[Position] <> Delimiter) then
            begin
              Lookahead.Kind := ttError;
              Break;
            end
            else
            begin
              Inc(Position);
              Lookahead.Text := Lookahead.Text + Copy(Source, StartPosition, Position - StartPosition - 1);
            end;
          end
          else
            Break;
        end;
      end;
    'A'..'Z', '_', 'a'..'z':
      begin
        Lookahead.Kind := ttName;
        Inc(Position);
        while (Position <= SourceLength) and (Source[Position] in ['0'..'9', 'A'..'Z', '_', 'a'..'z']) do
          Inc(Position);
      end;
  end;
  if Lookahead.Kind <> ttString then
    Lookahead.Text := Copy(Source, StartPosition, Position - StartPosition);
  Coordinates.X := Coordinates.X + Position - TokenStart;
end;
{ @end $517458 }

{ @routine $517C98 TDSTokenizer_Execute }
function TDSTokenizer.Execute: TDSTokenType;
begin
  Previous.Copy(Current);
  Current.Copy(Lookahead);
  Result := Current.Kind;
  {$IFDEF FPC}
  DSTokenLine := Previous.Coordinates.Y + 1;
  {$ENDIF}
  Lookahead.Reset;
  InternalExecute;
end;
{ @end $517C98 }

{ @routine $517CCC TDSTokenizer_TrimWhitespace }
procedure TDSTokenizer.TrimWhitespace;
label
  Restart, FoundToken;
var
  Index, CommentIndex, SourceLength: Integer;
begin
  SourceLength := Length(Source);
Restart:
  Index := Position;
  for Index := Index to SourceLength do
    case Source[Index] of
      #9, #13, ' ': ;
      '/':
        begin
          if (Index >= SourceLength) or (Source[Index + 1] <> '/') then
            goto FoundToken
          else
          begin
            for CommentIndex := Index + 1 to SourceLength do
              if Source[CommentIndex] = #10 then
              begin
                Inc(Coordinates.Y);
                Position := CommentIndex + 1;
                LineStart := CommentIndex;
                goto Restart;
              end;
            Position := SourceLength + 1;
            Exit;
          end;
        end;
      '{':
        begin
          for CommentIndex := Index + 1 to SourceLength do
            case Source[CommentIndex] of
              #10:
                begin
                  Inc(Coordinates.Y);
                  LineStart := CommentIndex;
                end;
              '}':
                begin
                  Position := CommentIndex + 1;
                  goto Restart;
                end;
            end;
          Position := SourceLength + 1;
          Exit;
        end;
      #10:
        begin
          Inc(Coordinates.Y);
          LineStart := Index;
        end;
    else
FoundToken:
      Position := Index;
      Exit;
    end;
  Position := SourceLength + 1;
end;
{ @end $517CCC }

{ @routine $517DB4 TDSTokenizer_TestExecute }
function TDSTokenizer.TestExecute(Kind: TDSTokenType): Boolean;
begin
  Result := Current.Kind = Kind;
  if Result then
    Execute;
end;
{ @end $517DB4 }

{ @routine $517DCC TDSTokenizer_TestExecuteText }
function TDSTokenizer.TestExecute(const Text: AnsiString): Boolean; // @identity TestExecuteText
begin
  Result := SameText(Current.Text, Text);
  if Result then
    Execute;
end;
{ @end $517DCC }

{ @routine $517DF0 TDSTokenizer_GetExecute }
function TDSTokenizer.GetExecute: TDSTokenType;
begin
  Result := Current.Kind;
  Execute;
end;
{ @end $517DF0 }

{ @routine $517E00 TDSTokenizer_Initialize }
procedure TDSTokenizer.Initialize;
begin
  Previous := TDSToken.Create;
  Current := TDSToken.Create;
  Lookahead := TDSToken.Create;
end;
{ @end $517E00 }

procedure TDSTokenizer.SetCursor(Cursor: Integer);
begin
  if Length(Source) < Position then
    Exit;
  Position := Cursor;
  Previous.Reset;
  Current.Reset;
  Lookahead.Reset;
  Coordinates := Point(0, 0);
  LineStart := Cursor;
  Execute;
end;

// @unit-initialization $517E64
// @unit-finalization $517E34
initialization
end.
