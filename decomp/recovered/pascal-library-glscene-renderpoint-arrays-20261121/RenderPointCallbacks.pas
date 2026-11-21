unit RenderPointCallbacks;

interface

uses Classes, SysUtils, GLScene;

type
  { Borrowed view of a live TOSWRenderPoint. The native constructor and
    destructor own this object. Use only the two callback arrays. }
  TRenderPointView = class
  private
    FInheritedFields: array[0..$A3] of Byte;
    FCallBacks: array of TDirectRenderEvent;
    FFreeCallBacks: array of TNotifyEvent;
  public
    procedure RegisterCallBack(renderEvent: TDirectRenderEvent;
      renderPointFreed: TNotifyEvent);
    procedure UnRegisterCallBack(renderEvent: TDirectRenderEvent);
    procedure Clear;
  end;

implementation

procedure TRenderPointView.RegisterCallBack(renderEvent : TDirectRenderEvent;
                                          renderPointFreed : TNotifyEvent);
var
   n : Integer;
begin
   n:=Length(FCallBacks);
   SetLength(FCallBacks, n+1);
   SetLength(FFreeCallBacks, n+1);
   FCallBacks[n]:=renderEvent;
   FFreeCallBacks[n]:=renderPointFreed;
end;

// UnRegisterCallBack
//
procedure TRenderPointView.UnRegisterCallBack(renderEvent : TDirectRenderEvent);
type
   TEventContainer = record
      event : TDirectRenderEvent;
   end;
var
   i, j, n : Integer;
   refContainer, listContainer : TEventContainer;
begin
   refContainer.event:=renderEvent;
   n:=Length(FCallBacks);
   for i:=0 to n-1 do begin
      listContainer.event:=FCallBacks[i];
      if CompareMem(@listContainer, @refContainer, SizeOf(TEventContainer)) then begin
         for j:=i+1 to n-1 do begin
            FCallBacks[j-1]:=FCallBacks[j];
            FFreeCallBacks[j-1]:=FFreeCallBacks[j];
         end;
         SetLength(FCallBacks, n-1);
         SetLength(FFreeCallBacks, n-1);
         Break;
      end;
   end;
end;

// BuildList
//
procedure TRenderPointView.Clear;
begin
   while Length(FCallBacks)>0 do begin
      FFreeCallBacks[High(FCallBacks)](Self);
      SetLength(FCallBacks, Length(FCallBacks)-1);
   end;
end;

end.
