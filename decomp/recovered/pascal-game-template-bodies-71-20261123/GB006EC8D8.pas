//keep ["TC0053B0A4"]
unit GB006EC8D8;
interface
type
TW44 = class(TObject)
  procedure dep_00890CA4(A, B, C: Single);
end;
TW50 = class(TObject)
  procedure dep_00890BBC(A: Single);
end;
TWB4 = class(TObject)
  procedure dep_004E9BF0(A, B, C, D: Single);
end;
TQ = class(TObject)
end;
TC0053B0A4 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..55] of Byte;
  F44: TW44;
  Pad1: array[0..7] of Byte;
  F50: TW50;
  Pad2: array[0..83] of Byte;
  FA8: Integer;
  FAC: AnsiString;
  FB0: Byte;
  FB1: Byte;
  Pad3: array[0..1] of Byte;
  FB4: TWB4;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  procedure V6(const S: AnsiString); virtual;
  procedure dep_0053DA24(Q: TQ);
  procedure dep_0053DA6C(const S: AnsiString);
  procedure dep_0053DA8C(B: Boolean);
  procedure dep_0053DA9C(B: Boolean);
end;
TL = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
TW4 = class(TObject)
  function dep_005A47C0(const S: AnsiString): TQ;
end;
TW3 = class(TObject)
  Pad0: array[0..$267] of Byte;
  F26C: TW4;
end;
TW2 = class(TObject)
  function dep_00710248: TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW2;
end;
var dep_008FA4E0: TL;
function dep_00705944: TW1;
procedure sub_006EC8D8(Index: Integer; Name, Cls, Script: AnsiString; A1, A2, A3, A4, A5, A6, A7, A8: Single; B1, B2: Boolean); stdcall;
implementation
procedure TW44.dep_00890CA4(A, B, C: Single); begin end;
procedure TW50.dep_00890BBC(A: Single); begin end;
procedure TWB4.dep_004E9BF0(A, B, C, D: Single); begin end;
procedure TC0053B0A4.V0; begin end; procedure TC0053B0A4.V1; begin end; procedure TC0053B0A4.V2; begin end;
procedure TC0053B0A4.V3; begin end; procedure TC0053B0A4.V4; begin end; procedure TC0053B0A4.V5; begin end;
procedure TC0053B0A4.V6(const S: AnsiString); begin end;
procedure TC0053B0A4.dep_0053DA24(Q: TQ); begin end;
procedure TC0053B0A4.dep_0053DA6C(const S: AnsiString); begin end;
procedure TC0053B0A4.dep_0053DA8C(B: Boolean); begin end;
procedure TC0053B0A4.dep_0053DA9C(B: Boolean); begin end;
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TL.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
function TW4.dep_005A47C0(const S: AnsiString): TQ; begin Result := nil; end;
function TW2.dep_00710248: TW3; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
procedure sub_006EC8D8(Index: Integer; Name, Cls, Script: AnsiString; A1, A2, A3, A4, A5, A6, A7, A8: Single; B1, B2: Boolean); stdcall;
var O: TC0053B0A4; Q: TQ;
begin
  if (dep_008FA4E0 <> nil) and (Index >= 0) and (Index < dep_008FA4E0.dep_004C9D90) and
     (dep_008FA4E0.dep_004C9D70(Index) is TC0053B0A4) then begin
    O := TC0053B0A4(dep_008FA4E0.dep_004C9D70(Index));
    O.V6(Name);
    Q := dep_00705944.F4C.dep_00710248.F26C.dep_005A47C0(Cls);
    if Q <> nil then O.dep_0053DA24(Q);
    O.dep_0053DA6C(Script);
    O.F44.dep_00890CA4(A1, A2, A3);
    O.F50.dep_00890BBC(A4);
    O.FB4.dep_004E9BF0(A5, A6, A7, A8);
    O.dep_0053DA8C(B1);
    O.dep_0053DA9C(B2);
  end;
end;
end.
