unit GB0053ED10;
interface
uses GC0053ED10;
type
TS = set of 0..7;
TX1C = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TX108 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TX1C;
end;
TX158 = class(TObject)
  procedure dep_004EC124(B: Boolean);
end;
TX18 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TX1C;
end;
TA0 = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TX18;
  procedure dep_004EF134(A: Integer);
  procedure dep_004EF2A0(B: Byte);
  procedure dep_004EF140(S: TS);
  function dep_004EF158: TX158;
  function dep_004EF108: TX108;
end;
TEv = procedure(Sender: TObject) of object;
TA8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TEv;
  constructor dep_00431678;
  procedure dep_00431A74(const S: AnsiString);
end;
TA8C = class of TA8;
TC8 = class(TObject)
  constructor dep_0053EC54;
end;
TC8C = class of TC8;
TP0053ED10 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0053ED10 = class(TP0053ED10)
  Pad0: array[0..$37] of Byte;
  F3C: TS;
  Pad1: array[0..$62] of Byte;
  FA0: TA0;
  Pad2: array[0..3] of Byte;
  FA8: TA8;
  Pad3: array[0..$1B] of Byte;
  FC8: TC8;
  Pad4: array[0..$B] of Byte;
  FD8: TVec4;
  FE8: Boolean;
  FE9: Boolean;
  Pad5: array[0..5] of Byte;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  FFC: Single;
  procedure dep_005402FC(B: Byte);
  procedure dep_00540314(B: Byte);
  procedure dep_0054032C(B: Byte);
  procedure dep_00540344(Sender: TObject);
  constructor Create(AOwner: TObject);
end;
var
  dep_0042FEE0: TA8C;
  dep_0053E7FC: TC8C;
implementation
procedure TX1C.dep_004E9A90(const V: TVec4); begin end;
procedure TX158.dep_004EC124(B: Boolean); begin end;
procedure TA0.dep_004EF134(A: Integer); begin end;
procedure TA0.dep_004EF2A0(B: Byte); begin end;
procedure TA0.dep_004EF140(S: TS); begin end;
function TA0.dep_004EF158: TX158; begin Result := nil; end;
function TA0.dep_004EF108: TX108; begin Result := nil; end;
constructor TA8.dep_00431678; begin end;
procedure TA8.dep_00431A74(const S: AnsiString); begin end;
constructor TC8.dep_0053EC54; begin end;
constructor TP0053ED10.Create(AOwner: TObject); begin end;
procedure TV0053ED10.dep_005402FC(B: Byte); begin end;
procedure TV0053ED10.dep_00540314(B: Byte); begin end;
procedure TV0053ED10.dep_0054032C(B: Byte); begin end;
procedure TV0053ED10.dep_00540344(Sender: TObject); begin end;
constructor TV0053ED10.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA0.dep_004EF134(0);
  FA0.dep_004EF2A0(2);
  FA0.dep_004EF140([0, 1]);
  FA0.dep_004EF158.dep_004EC124(True);
  FA0.dep_004EF108.F1C.dep_004E9A90(dep_008F590C);
  FA0.F18.F1C.dep_004E9A90(dep_008F590C);
  FE8 := True;
  FA8 := dep_0042FEE0.dep_00431678;
  FA8.dep_00431A74('Arial');
  FE9 := True;
  FD8 := dep_008F590C;
  dep_005402FC(2);
  dep_00540314(0);
  dep_0054032C(0);
  FA8.F8 := dep_00540344;
  FC8 := dep_0053E7FC.dep_0053EC54;
  F3C := [0];
  FF0 := 0;
  FF4 := 1;
  FF8 := 0;
  FFC := 0;
end;
end.
