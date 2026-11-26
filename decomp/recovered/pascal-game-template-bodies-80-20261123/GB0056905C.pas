unit GB0056905C;
interface
type
TV = record X, Y, Z: Single; end;
TR = record A, B: Double; end;
{$A1}
TP = class(TObject)
  F4: Integer;
  F8: TV;
end;
TA = class(TObject)
  Pad0: array[0..$164-$4-1] of Byte;
  F164: Single;
  function dep_005658F4(B: Integer; S: Single): Integer;
  procedure dep_005524C0(const R: TR);
  procedure dep_00565974(P: TP);
end;
TX = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA;
  FA4: Integer;
  FA8: Integer;
  Pad1: array[0..$108-$AC-1] of Byte;
  F108: TR;
  F118: Double;
  function dep_004CA480: Integer;
  procedure dep_00568A78;
  procedure dep_00568920;
  procedure sub_0056905C(P: TP; A: Single);
end;
{$A8}
function dep_004A396C(const V: TV; B: Integer): Extended;
function dep_00562358(A: Integer): Integer;
implementation
function TA.dep_005658F4(B: Integer; S: Single): Integer; begin Result := 0; end;
procedure TA.dep_005524C0(const R: TR); begin end;
procedure TA.dep_00565974(P: TP); begin end;
function TX.dep_004CA480: Integer; begin Result := 0; end;
procedure TX.dep_00568A78; begin end;
procedure TX.dep_00568920; begin end;
function dep_004A396C(const V: TV; B: Integer): Extended; begin Result := 0; end;
function dep_00562358(A: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0056905C(P: TP; A: Single);
begin
  FA0.F164 := dep_004A396C(P.F8, dep_004CA480);
  FA8 := dep_00562358(FA0.dep_005658F4(FA4, FA0.F164));
  dep_00568A78;
  if F108.B > F118 then
  begin
    FA0.dep_005524C0(F108);
    F118 := F108.B;
  end;
  FA0.dep_00565974(P);
  dep_00568920;
end;
end.
