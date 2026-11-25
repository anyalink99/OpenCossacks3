unit GB005DE2D8;
interface
type
TReplaceFlags = set of (rfReplaceAll, rfIgnoreCase);
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(const S: AnsiString): Boolean;
  function dep_004ABB24(I: Integer): AnsiString;
  function dep_004AEDA0: Boolean;
end;
TD004AB874C = class of TD004AB874;
T0C = class(TObject)
  function dep_005DDBE8(const S: AnsiString): AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: T0C;
  function dep_005DE22C(const A, B: AnsiString; P: Integer): AnsiString;
  function sub_005DE2D8(const S: AnsiString): AnsiString;
end;
var dep_004AAC98: TD004AB874C;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(const S: AnsiString): Boolean; begin end;
function TD004AB874.dep_004ABB24(I: Integer): AnsiString; begin end;
function TD004AB874.dep_004AEDA0: Boolean; begin end;
function T0C.dep_005DDBE8(const S: AnsiString): AnsiString; begin end;
function TX.dep_005DE22C(const A, B: AnsiString; P: Integer): AnsiString; begin end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString; begin end;
function TX.sub_005DE2D8(const S: AnsiString): AnsiString;
var A, B, C, Acc: AnsiString; R1, R2, R3: TD004AB874;
begin
  Result := S;
  if Result <> '' then
  begin
    R1 := dep_004AAC98.dep_004AB874;
    R1.dep_004AB9EC('%include\((.*?)\)%');
    if R1.dep_004AEBFC(Result) then
    begin
      R2 := dep_004AAC98.dep_004AB874;
      R3 := dep_004AAC98.dep_004AB874;
      repeat
        Acc := '';
        R2.dep_004AB9EC('(.*?)(\,|$)');
        if R2.dep_004AEBFC(R1.dep_004ABB24(1)) then
          repeat
            R3.dep_004AB9EC('(.*?)(\;|$)');
            if R3.dep_004AEBFC(R2.dep_004ABB24(1)) then
            begin
              A := R3.dep_004ABB24(1);
              if R3.dep_004AEDA0 then
                B := R3.dep_004ABB24(1)
              else
              begin
                B := A;
                A := '';
              end;
              A := dep_00412404(A, '"', '', [rfReplaceAll]);
              B := dep_00412404(B, '"', '', [rfReplaceAll]);
              if (A = '') and (FC <> nil) then
                C := FC.dep_005DDBE8(B)
              else
                C := dep_005DE22C(A, B, 0);
              Acc := Acc + C;
            end;
          until not R2.dep_004AEDA0;
        Acc := sub_005DE2D8(Acc);
        if Acc <> '' then
          Result := dep_00412404(Result, R1.dep_004ABB24(0), Acc, [rfReplaceAll]);
      until not R1.dep_004AEDA0;
      R3.Free;
      R2.Free;
    end;
    R1.Free;
  end;
end;
end.
