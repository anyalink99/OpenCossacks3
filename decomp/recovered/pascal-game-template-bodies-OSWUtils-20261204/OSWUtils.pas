unit OSWUtils;

{ Source revision of C3OSWIndices.SplitIndex (object-graph-07, pascal-osw-indices): the index splitter in the real
  unit OSWUtils. Unit evidence: the routine's local dynamic array has the anonymous TypeInfo `.2` at 0x89B1E8 naming
  OSWUtils (emitted right before the routine at 0x89B208, as Delphi emits a routine's local types), and IDR places
  the routine and the three helpers it calls in one unit segment (_Unit90: 0x89AF80, 0x89AFC0, 0x89B0B8, 0x89B208;
  owner decision B1).

  Delphi 7 numbers a unit's anonymous types in declaration order, starting in the interface; the implementation
  takes one number. `.2` is therefore the first anonymous type of OSWUtils' implementation and the unit's
  interface declares no class or anonymous type: this routine's `array of Integer` local is anonymous in the
  original (the accepted layer's named TIntArray gives the same code). The routine is a plain function (the copy
  in OSWAnimatedSprite, 0x7F16C8, is a method with the same body).

  Boundaries: the character test 0x89AF80, the token counter 0x89AFC0 and the token reader 0x89B0B8 (accepted in
  their own layers) as dep_<VA> routines of this unit (targets.json); SysUtils' StringReplace, Trim, StrToIntDef
  and IntToStr are the stock routines. }

interface

uses
  SysUtils;

function dep_0089AF80(const S: AnsiString; C: Char): Boolean;
function dep_0089AFC0(const S: AnsiString; Delimiter, Quote: Char): Integer;
function dep_0089B0B8(const S: AnsiString; Delimiter, Quote: Char; Index: Integer): AnsiString;
function SplitIndex(const Text: AnsiString; var Base, Extra: AnsiString): Integer;

implementation

function dep_0089AF80(const S: AnsiString; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: AnsiString; Delimiter, Quote: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: AnsiString; Delimiter, Quote: Char; Index: Integer): AnsiString; begin Result := ''; end;

function SplitIndex(const Text: AnsiString; var Base, Extra: AnsiString): Integer;
var
  Part, Token: AnsiString;
  I, J, At: Integer;
  Indices: array of Integer;
  N, M: Integer;
begin
  if dep_0089AF80(Text, '[') and (dep_0089AFC0(Text, '[', '"') > 1) then begin
    Base := dep_0089B0B8(Text, '[', '"', 0);
    N := dep_0089AFC0(Text, '[', '"');
    SetLength(Indices, N - 1);
    At := 0;
    for I := 1 to N - 1 do begin
      Part := dep_0089B0B8(Text, '[', '"', I);
      Part := StringReplace(Part, ']', '', [rfReplaceAll]);
      Part := Trim(Part);
      if dep_0089AF80(Part, ',') then begin
        M := dep_0089AFC0(Part, ',', '"');
        if M > 1 then SetLength(Indices, Length(Indices) + M - 1);
        for J := 0 to M - 1 do begin
          Token := dep_0089B0B8(Part, ',', '"', J);
          Token := Trim(Token);
          Indices[At] := StrToIntDef(Token, 0);
          Inc(At);
        end;
      end else begin
        Indices[At] := StrToIntDef(Part, 0);
        Inc(At);
      end;
    end;
  end else begin
    Base := Text;
    SetLength(Indices, 1);
    Indices[0] := 0;
  end;
  if Length(Indices) > 1 then begin
    Extra := '';
    for I := 1 to Length(Indices) - 1 do
      if Extra = '' then Extra := IntToStr(Indices[I])
      else Extra := Extra + ',' + IntToStr(Indices[I]);
    Extra := Base + '[' + Extra + ']';
  end else
    Extra := Base;
  Result := Indices[0];
  Indices := nil;
end;

end.
