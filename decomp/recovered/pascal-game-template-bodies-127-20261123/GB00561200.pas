unit GB00561200;
{$G+}
interface
uses GC00561200;
type
TO1 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  constructor Create(A: TObject); virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(C: Integer); virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11(B: Byte); virtual;
end;
TO1C = class of TO1;
TF = class(TObject)
  function dep_004F722C(const S: AnsiString): TClass;
end;
T5C = class(TObject)
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
TP8 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  procedure dep_004FB178(V: Integer);
  procedure dep_004FB1A4(V: Integer);
  procedure dep_004FB150;
  procedure dep_004FB128;
  procedure dep_004FB1D0(V: Integer);
  procedure dep_004FB214(V: Integer);
end;
T60 = class(TObject)
  F4: Integer;
  F8: TP8;
  procedure dep_0055B740;
  procedure dep_0055B730;
end;
TG = class;
T17C = class(TObject)
  function dep_0055B850(const S: AnsiString): T60;
  function dep_0055B884(G: TG; const S: AnsiString): T60;
end;
TA0 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: TA0;
  Pad2: array[0..$A8-$A4-1] of Byte;
  FA8: Byte;
  Pad3: array[0..$C4-$A9-1] of Byte;
  FC4: Boolean;
  Pad4: array[0..$17C-$C5-1] of Byte;
  F17C: T17C;
  Pad5: array[0..$188-$180-1] of Byte;
  F188: Boolean;
  Pad6: array[0..2] of Byte;
  F18C: Single;
  procedure dep_00565560(V: Integer);
  procedure dep_005655E8(V: Integer);
  procedure dep_005098C4(V: Integer);
end;
T4 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TX = class(TObject)
  F4: T4;
  F8: Integer;
  FC: AnsiString;
  Pad0: array[0..$50-$10-1] of Byte;
  F50: Single;
  Pad1: array[0..$60-$54-1] of Byte;
  F60: T60;
  F64: Boolean;
  Pad2: array[0..$68-$65-1] of Byte;
  F68: Integer;
  F6C: Boolean;
  F6D: Boolean;
  Pad3: array[0..$70-$6E-1] of Byte;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: AnsiString;
  Pad4: array[0..$85-$84-1] of Byte;
  F85: Byte;
  function dep_0056174C: TG;
  procedure dep_0056157C;
  procedure sub_00561200(const S: AnsiString; C: Integer);
end;
function dep_004F7094: TF;
function dep_0055B60C: T60;
implementation
procedure TO1.V0; begin end;
procedure TO1.V1; begin end;
procedure TO1.V2; begin end;
procedure TO1.V4; begin end;
procedure TO1.V5; begin end;
procedure TO1.V6; begin end;
procedure TO1.V7; begin end;
procedure TO1.V8(C: Integer); begin end;
procedure TO1.V9; begin end;
procedure TO1.V10; begin end;
procedure TO1.V11(B: Byte); begin end;

constructor TO1.Create(A: TObject); begin end;
function TF.dep_004F722C(const S: AnsiString): TClass; begin Result := nil; end;
procedure T5C.dep_004CFEF4; begin end;
procedure T5C.dep_004CFEF8; begin end;
procedure TP8.dep_004FB178(V: Integer); begin end;
procedure TP8.dep_004FB1A4(V: Integer); begin end;
procedure TP8.dep_004FB150; begin end;
procedure TP8.dep_004FB128; begin end;
procedure TP8.dep_004FB1D0(V: Integer); begin end;
procedure TP8.dep_004FB214(V: Integer); begin end;
procedure T60.dep_0055B740; begin end;
procedure T60.dep_0055B730; begin end;
function T17C.dep_0055B850(const S: AnsiString): T60; begin Result := nil; end;
function T17C.dep_0055B884(G: TG; const S: AnsiString): T60; begin Result := nil; end;
procedure TG.dep_00565560(V: Integer); begin end;
procedure TG.dep_005655E8(V: Integer); begin end;
procedure TG.dep_005098C4(V: Integer); begin end;
function TX.dep_0056174C: TG; begin Result := nil; end;
procedure TX.dep_0056157C; begin end;
function dep_004F7094: TF; begin Result := nil; end;
function dep_0055B60C: T60; begin Result := nil; end;
procedure TX.sub_00561200(const S: AnsiString; C: Integer);
var SA: Pointer absolute Self; PA: Pointer absolute S; O: TO1; Cls: TO1C;
begin
  C := C;
  if S <> '' then begin
    dep_0056174C.dep_00565560(F4.F10);
    dep_0056174C.dep_005655E8(F8);
    dep_0056157C;
    F60.dep_0055B740;
    F60 := dep_0056174C.F17C.dep_0055B850(S);
    F64 := False;
    if F60 = nil then begin
      F60 := dep_0056174C.F17C.dep_0055B884(dep_0056174C, S);
      F64 := True;
      if dep_0056174C.F188 and (dep_0056174C.F18C <= F50) then F60.F8.F20 := 1
      else F60.F8.F20 := 0;
      if (F85 = 2) or (F85 = 3) then F60.F8.F20 := 2;
      if dep_0056174C.FC4 then dep_0056174C.dep_005098C4(dep_0056174C.FA0.F38);
      Cls := TO1C(dep_004F7094.dep_004F722C(S));
      O := Cls.Create(dep_0056174C);
      try
        O.F8 := S;
        O.V11(dep_0056174C.FA8);
        O.F10 := F68;
        if dep_0056174C.F5C <> nil then dep_0056174C.F5C.dep_004CFEF4;
        try
          O.V8(C);
        finally
          if dep_0056174C.F5C <> nil then dep_0056174C.F5C.dep_004CFEF8;
        end;
      finally
        O.Free;
      end;
      if F6C and dep_00901B35 then begin
        F60.F8.dep_004FB178(F70);
        F60.F8.dep_004FB1A4(F74);
        if F6D or (F60.F8.F20 = 0) or (Length(F80) > 0) then F60.F8.dep_004FB150
        else F60.F8.dep_004FB128;
      end;
      if (F60.F8.F20 = 2) and dep_00901B35 then begin
        F60.F8.dep_004FB1D0(F78);
        F60.F8.dep_004FB214(F7C);
      end;
    end;
    if F60 = nil then F60 := dep_0055B60C;
    F60.dep_0055B730;
    FC := S;
  end;
end;
end.
