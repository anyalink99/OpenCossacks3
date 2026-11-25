unit GB004D2140;
interface
type
TV004D2140 = class;
TNE = procedure(Sender: TObject) of object;
TC004233A8 = class(TObject) end;
TW1 = record
  Pad0: array[0..7] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW2 = class(TObject)
  procedure dep_0088F0F0(P: Byte);
  procedure dep_0088F148(P: Byte);
end;
TW3 = class(TObject)
  procedure dep_004D0CB4(P: Boolean);
end;
TW4 = class(TObject)
  procedure dep_004D08BC(P: Integer);
  procedure dep_004CFFDC(S: TV004D2140; A: Integer; B: Integer; C: Byte; D: Integer);
end;
TW5 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW4;
end;
TV004D2140 = class(TObject)
  F4: TObject;
  Pad0: array[0..15] of Byte;
  F18: TW2;
  Pad1: array[0..244] of Byte;
  F111: Boolean;
  Pad2: array[0..24] of Byte;
  F12C: TW3;
  Pad3: array[0..11] of Byte;
  F13C: TW5;
  Pad4: array[0..47] of Byte;
  F170: TNE;
  F178: TNE;
  F180: TNE;
  procedure dep_004D200C(const A: TW1; B: Integer; C: Single);
  procedure sub_004D2140(const A: TW1; B: Integer; C: Byte; D: Integer);
end;
procedure dep_004BEA50;
procedure dep_004BEB0C;
procedure dep_004AFBC4(Id: Integer; var S: Integer); stdcall;
implementation
procedure dep_004BEA50;
begin end;
procedure dep_004BEB0C;
begin end;
procedure dep_004AFBC4(Id: Integer; var S: Integer); stdcall;
begin end;
procedure TW2.dep_0088F0F0(P: Byte);
begin end;
procedure TW2.dep_0088F148(P: Byte);
begin end;
procedure TW3.dep_004D0CB4(P: Boolean);
begin end;
procedure TW4.dep_004D08BC(P: Integer);
begin end;
procedure TW4.dep_004CFFDC(S: TV004D2140; A: Integer; B: Integer; C: Byte; D: Integer);
begin end;
procedure TV004D2140.dep_004D200C(const A: TW1; B: Integer; C: Single);
begin end;
procedure TV004D2140.sub_004D2140(const A: TW1; B: Integer; C: Byte; D: Integer);
var E: TW4; S: Integer;
begin
  dep_004D200C(A, B, 0);
  dep_004BEA50;
  dep_004BEB0C;
  if Assigned(F178) then F178(Self);
  if Assigned(F170) and (F4 is TC004233A8) then F170(Self);
  if (F13C <> nil) and (F13C.F5C <> nil) then begin
    E := F13C.F5C;
    dep_004AFBC4($D31, S);
    E.dep_004D08BC(S);
    if F111 then begin
      F18.dep_0088F0F0(7);
      F12C.dep_004D0CB4(True);
    end else
      F18.dep_0088F148(7);
    E.dep_004CFFDC(Self, A.F8, A.FC, C, D);
  end;
  if Assigned(F180) and (F4 is TC004233A8) then F180(Self);
end;
end.
