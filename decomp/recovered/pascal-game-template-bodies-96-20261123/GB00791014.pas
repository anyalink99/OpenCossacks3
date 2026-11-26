unit GB00791014;
//va=791014
//size=171
//sym=TXProgressPlayers.Execute
//keep=@TXProgressPlayers.Execute
interface
type
TM = procedure of object;
TL = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: Double;
  function dep_0078FFF4: Integer;
  function dep_0078F8D4: Boolean;
end;
TXProgressPlayers = class(TObject)
  F4, F8: Integer;
  FC: Boolean;
  FTerminated: Boolean;
  Pad: array[0..$40-$E-1] of Byte;
  F40: TL;
  F44: Integer;
  F48: Double;
  F50: Double;
  F58: Integer;
  procedure dep_0042E240(M: TM);
  procedure dep_00790FA0;
  procedure Execute;
end;
procedure dep_0040842C(Ms: Cardinal); stdcall;
implementation
procedure dep_0040842C(Ms: Cardinal); stdcall; begin end;
function TL.dep_0078FFF4: Integer; begin Result := 0; end;
function TL.dep_0078F8D4: Boolean; begin Result := False; end;
procedure TXProgressPlayers.dep_0042E240(M: TM); begin end;
procedure TXProgressPlayers.dep_00790FA0; begin end;
procedure TXProgressPlayers.Execute;
var I: Integer;
begin
  while not FTerminated do begin
    if (F40 <> nil) and (F40.dep_0078FFF4 > 0) and F40.dep_0078F8D4 then begin
      if F40.FA0 > F50 then begin
        F48 := F40.FA0 - F50;
        F50 := F40.FA0;
        for I := F40.dep_0078FFF4 - 1 downto 0 do begin
          F58 := I;
          dep_0042E240(dep_00790FA0);
          dep_0040842C(1);
        end;
      end;
      dep_0040842C(10);
    end else
      dep_0040842C(100);
  end;
end;
end.
