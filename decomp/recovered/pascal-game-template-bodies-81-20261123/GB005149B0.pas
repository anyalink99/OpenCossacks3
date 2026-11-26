unit GB005149B0;
//SYM sub_005149B0
interface
type
TE = class(TObject) Pad0: array[0..7] of Byte; FC: Integer; end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004CC8BC(I: Integer): TE;
end;
TDE = class(TE) constructor dep_00516880(L: TL); end;
TDEC = class of TDE;
TP = class(TObject) function dep_004CC3E4: TL; end;
var
  dep_005146D4: TDEC;
function sub_005149B0(Id: Integer; P: TP): TE;
implementation
function TL.dep_004CC8BC(I: Integer): TE; begin Result := nil; end;
constructor TDE.dep_00516880(L: TL); begin end;
function TP.dep_004CC3E4: TL; begin Result := nil; end;
function sub_005149B0(Id: Integer; P: TP): TE;
var I: Integer; E: TE;
begin
  Result := nil;
  for I := P.dep_004CC3E4.FC - 1 downto 0 do begin
    E := P.dep_004CC3E4.dep_004CC8BC(I);
    if (E <> nil) and (Id = E.FC) then begin
      Result := E;
      Break;
    end;
  end;
  if Result = nil then begin
    Result := dep_005146D4.dep_00516880(P.dep_004CC3E4);
    Result.FC := Id;
  end;
end;
end.
