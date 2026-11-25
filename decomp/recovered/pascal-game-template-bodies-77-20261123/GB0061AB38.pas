unit GB0061AB38;
interface
type
TP = class(TObject)
  Pad: array[0..$35-4-1] of Byte;
  F35: Boolean;
  procedure dep_00604F40(B: Boolean);
end;
TPL = class(TObject)
  function dep_0060590C(I: Integer): TP;
end;
TX = class(TObject)
  Pad: array[0..$C-4-1] of Byte;
  FC: TPL;
  F10: Boolean;
  Pad1: array[0..$63-$11-1] of Byte;
  F63: Boolean; F64: Boolean;
  function dep_00605D68: Integer;
  procedure sub_0061AB38(const Name: AnsiString; B: Boolean);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TP.dep_00604F40(B: Boolean); begin end;
function TPL.dep_0060590C(I: Integer): TP; begin Result := nil; end;
function TX.dep_00605D68: Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_0061AB38(const Name: AnsiString; B: Boolean);
var Head, Tail: AnsiString; N: Integer;
begin
  if dep_0040BE30(Name, 'Enabled') then F63 := B
  else if dep_0040BE30(Name, 'ForceMatrixOnDestroy') then F64 := B
  else if dep_0040BE30(Name, 'AutoStartNextPath') then F10 := B
  else
  begin
    N := dep_0089B208(Name, Head, Tail);
    if dep_0040BE30(Head, 'PathsLooped') and (N >= 0) and (N < dep_00605D68) then
      FC.dep_0060590C(N).F35 := B
    else if dep_0040BE30(Head, 'PathsShowPath') and (N >= 0) and (N < dep_00605D68) then
      FC.dep_0060590C(N).dep_00604F40(B);
  end;
end;
end.
