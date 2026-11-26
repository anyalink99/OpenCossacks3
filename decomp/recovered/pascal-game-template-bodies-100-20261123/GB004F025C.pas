unit GB004F025C;
interface
type
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Pointer;
end;
TPR = record A: array[0..$67] of Byte; end;
TA = class(TObject)
  function dep_004ECBC8(const P: TPR; Q: Pointer): Pointer;
end;
TQ = class(TObject)
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
end;
TF18 = class(TObject)
  procedure dep_004EFAFC(P: TP);
end;
TF6C = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Byte;
  function dep_004EB794(P: TP): Boolean;
end;
TF74 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  Pad1C: array[0..7] of Byte;
  F24: Boolean;
  Pad25: array[0..$6C-$25-1] of Byte;
  F6C: TF6C;
  F70: Integer;
  F74: TF74;
  function sub_004F025C(P: TP): Boolean;
end;
var dep_008FBBC4: ^Boolean;
function dep_004EF158(P: Pointer): TA;
procedure dep_004BEB0C(P: Pointer);
procedure dep_0088F940(P: Pointer);
implementation
function TA.dep_004ECBC8(const P: TPR; Q: Pointer): Pointer; begin Result := nil; end;
procedure TF18.dep_004EFAFC(P: TP); begin end;
function TF6C.dep_004EB794(P: TP): Boolean; begin Result := False; end;
function dep_004EF158(P: Pointer): TA; begin Result := nil; end;
procedure dep_004BEB0C(P: Pointer); begin end;
procedure dep_0088F940(P: Pointer); begin end;
function TX.sub_004F025C(P: TP): Boolean;
var L: TF74;
begin
  Result := False;
  if F6C <> nil then
    case F6C.F3C of
      1: Result := F6C.dep_004EB794(P);
      2: begin Result := F6C.dep_004EB794(P); Exit; end;
    end;
  if not Result then begin
    L := F74;
    if (L <> nil) and not dep_008FBBC4^ then
      dep_004BEB0C(dep_004EF158(L.F18).dep_004ECBC8(TPR(Pointer(P)^), F74));
    F18.dep_004EFAFC(P);
    if not TQ(dep_004EF158(F18)).F23 and not F24 then
      dep_0088F940(P.F64);
    if F6C <> nil then
      case F6C.F3C of
        0: Result := F6C.dep_004EB794(P);
      end;
  end;
end;
end.
