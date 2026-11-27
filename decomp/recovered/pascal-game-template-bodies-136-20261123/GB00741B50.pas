unit GB00741B50;
interface
type
  TRec = packed record
    A, B: Integer;
  end;
  TO1 = class(TObject)
    procedure dep_0076BF8C(P1: Integer; P2: Byte; A: Integer; const R: TRec);
  end;
  TG = class(TObject)
    Pad: array[0..$293-4] of Byte;
    F294: Single;
  end;
  TQ = class(TObject)
    function dep_00710280: TG;
  end;
  TX = class(TObject)
  public
    F4: TQ;
    Pad: array[0..$10B-8] of Byte;
    F10C: Single;
    Pad2: array[0..4] of Byte;
    F115: Byte;
    F116: Byte;
    F117: Boolean;
    function dep_007406D0: TO1;
    procedure dep_007414F0(S: Single);
    procedure sub_00741B50(P1: Integer; P2: Byte; A1: Integer; R: TRec; A3: Integer);
  end;
implementation
procedure TO1.dep_0076BF8C(P1: Integer; P2: Byte; A: Integer; const R: TRec); begin end;
function TQ.dep_00710280: TG; begin Result := nil; end;
function TX.dep_007406D0: TO1; begin Result := nil; end;
procedure TX.dep_007414F0(S: Single); begin end;
procedure TX.sub_00741B50(P1: Integer; P2: Byte; A1: Integer; R: TRec; A3: Integer);
var P2A: Byte absolute P2;
begin
  Self := Self; Self := Self; A1 := A1;
  dep_007406D0.dep_0076BF8C(P1, P2, A1, R);
  if (F115 = 1) and F117 then
    if A1 > 0 then
      dep_007414F0(F4.dep_00710280.F294 - F10C)
    else
      dep_007414F0(F4.dep_00710280.F294 + F10C);
end;
end.
