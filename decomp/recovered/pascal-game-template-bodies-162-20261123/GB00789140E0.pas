unit GB00789140E0;
{$G+}
interface
uses GC00789140;
type
TT = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  function dep_V14: Pointer; virtual;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
end;
TMat = class(TObject)
  function dep_004EF158: TT;
end;
TM = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TMat;
end;
TL = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  procedure dep_004C0710;
  procedure dep_004C18C0(Target: Cardinal; P: Pointer; W, H: Integer; Q: Pointer; Z: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: TM;
  Pad1: array[0..$110-$E4-5] of Byte;
  F110: TL;
  procedure sub_00789140(T: TObject; Target: Cardinal);
end;
procedure dep_004AFC34(Target: Cardinal; Level, IFmt, W, H, Border: Integer; Fmt, Typ: Cardinal; P: Pointer); stdcall;
implementation
procedure TT.V0; begin end;
procedure TT.V4; begin end;
procedure TT.V8; begin end;
procedure TT.VC; begin end;
procedure TT.V10; begin end;
function TT.dep_V14: Pointer; begin Result := nil; end;
function TT.dep_004ED28C: Integer; begin Result := 0; end;
function TT.dep_004ED284: Boolean; begin Result := False; end;
function TMat.dep_004EF158: TT; begin Result := nil; end;
procedure TL.dep_004C0710; begin end;
procedure TL.dep_004C18C0(Target: Cardinal; P: Pointer; W, H: Integer; Q: Pointer; Z: Pointer); begin end;
procedure dep_004AFC34(Target: Cardinal; Level, IFmt, W, H, Border: Integer; Fmt, Typ: Cardinal; P: Pointer); stdcall; begin end;
procedure TX.sub_00789140(T: TObject; Target: Cardinal);
var F: Integer; W: TT;
begin
  repeat
  if T = FE4.FA0.dep_004EF158 then begin
    Self := TX(F110);
    W := TT(T);
    with W do begin
      F := dep_004ED28C;
      dep_004AFC34(Target, 0, F, 512, 512, 0, $1907, $1401, nil);
      if dep_00901B8D then begin
        if dep_004ED284 then dep_00902C00(Target);
        TL(Self).dep_004C0710;
        TL(Self).dep_004C18C0(Target, dep_V14, 512, 512, TL(Self).F10, nil);
      end;
    end;
  end;
    T := T;
  until True;
end;
end.
