unit MatrixEuler91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type TMatrixEuler91=array[0..3,0..3]of Single;
procedure MatrixEuler(const M:TMatrixEuler91;var Angles:TVector3;Order:Byte);
function ClampEuler91(Value,Low,High:Single):Single;
function ASinEuler32(Value:Single):Single;
function ASinEuler80(Value:Extended):Extended;
function ATanEuler32(Y,X:Single):Single;
function ATanEuler80(Y,X:Extended):Extended;
implementation
function ClampEuler91(Value,Low,High:Single):Single;begin raise Exception.Create('Native scalar clamp boundary');end;
function ASinEuler32(Value:Single):Single;begin raise Exception.Create('Native single inverse sine boundary');end;
function ASinEuler80(Value:Extended):Extended;begin raise Exception.Create('Native extended inverse sine boundary');end;
function ATanEuler32(Y,X:Single):Single;begin raise Exception.Create('Native single inverse tangent boundary');end;
function ATanEuler80(Y,X:Extended):Extended;begin raise Exception.Create('Native extended inverse tangent boundary');end;
procedure MatrixEuler(const M:TMatrixEuler91;var Angles:TVector3;Order:Byte);
var M11,M12,M13,M21,M22,M23,M31,M32,M33:Single;
begin
 M11:=M[0,0];M12:=M[0,1];M13:=M[0,2];
 M21:=M[1,0];M22:=M[1,1];M23:=M[1,2];
 M31:=M[2,0];M32:=M[2,1];M33:=M[2,2];
 if Order=0 then begin
  Angles.Y:=ASinEuler32(ClampEuler91(M13,-1,1));
  if Abs(M13)<0.99999 then begin
   Angles.X:=ATanEuler80(-M23,M33);Angles.Z:=ATanEuler80(-M12,M11);
  end else begin Angles.X:=ATanEuler32(M32,M22);Angles.Z:=0;end;
 end else if Order=2 then begin
  Angles.X:=ASinEuler80(-ClampEuler91(M23,-1,1));
  if Abs(M23)<0.99999 then begin
   Angles.Y:=ATanEuler32(M13,M33);Angles.Z:=ATanEuler32(M21,M22);
  end else begin Angles.Y:=ATanEuler80(-M31,M11);Angles.Z:=0;end;
 end else if Order=4 then begin
  Angles.X:=ASinEuler32(ClampEuler91(M32,-1,1));
  if Abs(M32)<0.99999 then begin
   Angles.Y:=ATanEuler80(-M31,M33);Angles.Z:=ATanEuler80(-M12,M22);
  end else begin Angles.Y:=0;Angles.Z:=ATanEuler32(M21,M11);end;
 end else if Order=5 then begin
  Angles.Y:=ASinEuler80(-ClampEuler91(M31,-1,1));
  if Abs(M31)<0.99999 then begin
   Angles.X:=ATanEuler32(M32,M33);Angles.Z:=ATanEuler32(M21,M11);
  end else begin Angles.X:=0;Angles.Z:=ATanEuler80(-M12,M22);end;
 end else if Order=3 then begin
  Angles.Z:=ASinEuler32(ClampEuler91(M21,-1,1));
  if Abs(M21)<0.99999 then begin
   Angles.X:=ATanEuler80(-M23,M22);Angles.Y:=ATanEuler80(-M31,M11);
  end else begin Angles.X:=0;Angles.Y:=ATanEuler32(M13,M33);end;
 end else if Order=1 then begin
  Angles.Z:=ASinEuler80(-ClampEuler91(M12,-1,1));
  if Abs(M12)<0.99999 then begin
   Angles.X:=ATanEuler32(M32,M22);Angles.Y:=ATanEuler32(M13,M11);
  end else begin Angles.X:=ATanEuler80(-M23,M33);Angles.Y:=0;end;
 end;
end;
end.
