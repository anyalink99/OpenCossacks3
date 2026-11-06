unit C3GLInfo;
{$C-}{$R-}
interface
uses SysUtils,C3GLNative;
type TGLVendor=(gvUnknown,gvATI,gvNVidia,gvIntel,gvVMware);
var CachedVendor:TGLVendor=gvUnknown;
 CachedGLVersion:Integer=-1;CachedRendererDigits:Integer=-1;
function GetGLVendor:TGLVendor;
function GetGLVersionDigits:Integer;
function GetRendererDigits:Integer;
implementation
function GetGLVendor:TGLVendor;
var VendorName:AnsiString;
begin
 if CachedVendor=gvUnknown then begin
  VendorName:=LowerCase(glGetString($1f00));
  if Pos('nvidia',VendorName)>0 then CachedVendor:=gvNVidia
  else if Pos('intel',VendorName)>0 then CachedVendor:=gvIntel
  else if Pos('ati',VendorName)>0 then CachedVendor:=gvATI
  else if Pos('vmware',VendorName)>0 then CachedVendor:=gvVMware;
 end;
 Result:=CachedVendor;
end;
function GetGLVersionDigits:Integer;
var Buffer,Digits:AnsiString;I:Integer;
begin
 if CachedGLVersion=-1 then begin
  Buffer:=glGetString($1f02);I:=1;Digits:='';
  while I<=Length(Buffer)do begin
   if VersionCharIsDigit(Buffer[I])then Digits:=Digits+Buffer[I];Inc(I);
  end;
  CachedGLVersion:=StrToIntDef(Digits,-1);
 end;
 Result:=CachedGLVersion;
end;
function GetRendererDigits:Integer;
var Buffer,Digits:AnsiString;I:Integer;
begin
 if CachedRendererDigits=-1 then begin
  Buffer:=glGetString($1f01);I:=1;Digits:='';
  while(I<=Length(Buffer))and(Length(Digits)<4)do begin
   if RendererCharIsDigit(Buffer[I])then Digits:=Digits+Buffer[I];Inc(I);
  end;
  CachedRendererDigits:=StrToIntDef(Digits,-1);
 end;
 Result:=CachedRendererDigits;
end;
end.
