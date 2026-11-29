unit GB00893ED0;
interface
type
TQ = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Boolean;
  function dep_00892978: Integer;
end;
TArr = array[0..1000] of TQ;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  procedure dep_0089DEC0(A, B: Integer);
end;
TN = class(TObject)
  function dep_008959F8(const A: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const A, B: AnsiString): AnsiString;
  function dep_008967B4(const A: AnsiString; B: Boolean): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TP = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Boolean;
  Pad1: array[0..1] of Byte;
  F14: Integer;
  F18: AnsiString;
  Pad2: array[0..7] of Byte;
  F24: TL;
  function dep_00893880(const S: AnsiString): Integer;
  procedure dep_00893754(I: Integer; const S: AnsiString);
  procedure dep_00893554;
  procedure sub_00893ED8(const S: AnsiString);
end;
var dep_00894E68: TD008986C0C;
function dep_004A1708(const S: AnsiString): Boolean;
function dep_004C3188(const S: AnsiString): Boolean;
function dep_00892750(const S: AnsiString; B: Boolean): TObject;
implementation
function dep_004A1708(const S: AnsiString): Boolean; begin Result := False; end;
function dep_004C3188(const S: AnsiString): Boolean; begin Result := False; end;
function dep_00892750(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TQ.dep_00892978: Integer; begin Result := 0; end;
procedure TL.dep_0089DEC0(A, B: Integer); begin end;
function TN.dep_008959F8(const A: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const A, B: AnsiString): AnsiString; begin end;
function TN.dep_008967B4(const A: AnsiString; B: Boolean): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TP.dep_00893880(const S: AnsiString): Integer; begin Result := 0; end;
procedure TP.dep_00893754(I: Integer; const S: AnsiString); begin end;
procedure TP.dep_00893554; begin end;
procedure TP.sub_00893ED8(const S: AnsiString);
var Name: AnsiString; Dis: Boolean; Doc: TD008986C0; Node, Mods: TN; I, Idx: Integer; T: TN;
begin
  try
    F18 := S;
    if dep_004A1708(F18) then begin
      Doc := dep_00894E68.dep_008986C0;
      Doc.dep_008990CC(F18);
      if Doc.dep_008990A4(0) <> nil then begin
        Mods := Doc.dep_008990A4(0).dep_008959F8('mods');
        if Mods <> nil then begin
          for I := Mods.dep_008959B0 - 1 downto 0 do begin
            Node := Mods.dep_00895D5C(I);
            Name := Node.dep_00896BAC('dir', '');
            Idx := dep_00893880(Name);
            if Idx = -1 then begin
              if not dep_004C3188(Name) or (dep_00892750(Name, True) = nil) then
                begin T := Node; T.Free; end
              else
                dep_00893754(I, Name);
              F11 := True;
            end;
          end;
          for I := 0 to Mods.dep_008959B0 - 1 do begin
            Node := Mods.dep_00895D5C(I);
            Name := Node.dep_00896BAC('dir', '');
            Dis := Node.dep_008967B4('dis', False);
            Idx := dep_00893880(Name);
            if (Idx >= 0) and (Idx < F24.FC) and (I < F24.FC) then begin
              F24.F8^[Idx].F14 := Dis;
              if Dis then Dec(F14, F24.F8^[Idx].dep_00892978);
              F24.dep_0089DEC0(Idx, I);
            end;
          end;
        end;
      end;
      Doc.Free;
    end;
    dep_00893554;
  except
  end;
end;
end.
