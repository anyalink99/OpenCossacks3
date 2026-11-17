unit DsArraySupport;
interface
uses SysUtils,C3DescriptorCore,C3TypeDescriptors;
{$A8}{$R-}{$Q-}
type TArraySupport=class(C3DescriptorCore.TType)
 LowBound,HighBound:Integer;
 ElementType:C3DescriptorCore.TType;
 constructor Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);override;
 function TypeText:AnsiString;override;
 procedure Prepare;override;
end;
implementation
constructor TArraySupport.Create(const AName:AnsiString;AFlags:TFlags;AOwner:TBase);
begin inherited Create(AName,AFlags,AOwner);end;
function TArraySupport.TypeText:AnsiString;
begin
 if ElementType<>nil then Result:='array ['+IntToStr(LowBound)+'..'+IntToStr(HighBound)+'] of '+ElementType.TypeText
 else Result:='array ['+IntToStr(LowBound)+'..'+IntToStr(HighBound)+'] of void';
end;
procedure TArraySupport.Prepare;
begin
 if not(2 in Flags)then begin
  C3TypeDescriptors.TDescriptor(Self).CompleteMembers;
  ElementType.Prepare;
 end;
end;
end.
