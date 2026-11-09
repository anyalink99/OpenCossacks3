unit TailFilers76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,Effects76,Animated76;
type TNamedDecalObjectView=class public R004:array[4..167]of Byte;Name:AnsiString;end;
 TDecalChild=record Reserved:Pointer;Owner:TNamedDecalObjectView;Data:array[0..11]of Byte;end;PDecalChild=^TDecalChild;
 TDecalChildArray=array[0..MaxInt div 8-1]of PDecalChild;PDecalChildArray=^TDecalChildArray;
 TDecalListView=class public Reserved:Pointer;Items:PDecalChildArray;Count:Integer;end;
 TDecalBehaviourView=class(TStateView)
 public Children:TDecalListView;Flag:Boolean;R011:array[17..19]of Byte;
 procedure WriteState(Writer:TWriterAccess);
 end;
 TParticleEffectView=class(TEffectStateView)
 public Manager:Pointer;EffectScale:Single;
 procedure WriteState(Writer:TWriter);
 procedure ReadState(Reader:TReader);
 end;
implementation
procedure TDecalBehaviourView.WriteState(Writer:TWriterAccess);
var I:Integer;Child:PDecalChild;
begin inherited WriteState(Writer);Writer.WriteInteger(0);Writer.WriteBoolean(Flag);Writer.WriteInteger(Children.Count);
for I:=0 to Children.Count-1 do begin Child:=Children.Items[I];if Child.Owner<>nil then Writer.WriteString(Child.Owner.Name)else Writer.WriteString('');Writer.Write(Child.Data,12);end;end;
procedure TParticleEffectView.WriteState(Writer:TWriter);
begin inherited;Writer.WriteInteger(2);Writer.WriteFloat(EffectScale);end;
procedure TParticleEffectView.ReadState(Reader:TReader);
begin inherited;Reader.ReadInteger;EffectScale:=Reader.ReadFloat;end;
end.
