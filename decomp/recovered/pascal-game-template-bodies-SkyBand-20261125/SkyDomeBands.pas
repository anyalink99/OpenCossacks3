{ Adapted from GLScene GLSkydome.pas, TSkyDomeBand.BuildList, December 2003. }
unit SkyDomeBands;

interface

type
  TVector = array[0..3] of Single;
  TColor = class
    Reserved: array[4..23] of Byte;
    Color: TVector;
  end;
  TSkyBand = class
    StartAngle, StopAngle: Single;
    StartColor, StopColor: TColor;
    Slices, Stacks: Integer;
    procedure Draw;
    procedure DrawWithAlpha(Alpha: Single);
  end;

implementation

{ Register and stdcall declarations describe the native rendering boundaries. }
procedure glBegin(Mode: Cardinal); stdcall; begin end;
procedure glColor4fv(Vector: Pointer); stdcall; begin end;
procedure glVertex3f(X,Y,Z: Single); stdcall; begin end;
procedure glVertex4fv(Vector: Pointer); stdcall; begin end;
procedure glEnd; stdcall; begin end;
function DegToRad(const Degrees: Single): Single; begin Result := 0 end;
procedure SinCos(const Angle: Single; var Sine,Cosine: Single); overload; begin end;
procedure SinCosRadius(const Angle,Radius: Single; var Sine,Cosine: Single); begin end;
function Lerp(const First,Last,T: Single): Single; begin Result := 0 end;
function VectorLerp(const First,Last: TVector; const T: Single): TVector; begin end;
const
  GL_TRIANGLE_FAN = 6;
  GL_TRIANGLE_STRIP = 5;

procedure TSkyBand.Draw;
   procedure RenderBand(start, stop : Single; const colStart, colStop : TVector);
   var
      i : Integer;
      f, r, r2 : Single;
      vertex1, vertex2 : TVector;
   begin
      vertex1[3]:=1;
      if start=-90 then begin
         // triangle fan with south pole
         glBegin(GL_TRIANGLE_FAN);
            glColor4fv(@colStart);
            glVertex3f(0, -1, 0);
            f:=2*PI/Slices;
            SinCos(DegToRad(stop), vertex1[1], r);
            glColor4fv(@colStop);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glVertex4fv(@vertex1);
            end;
         glEnd;
      end else if stop=90 then begin
         // triangle fan with north pole
         glBegin(GL_TRIANGLE_FAN);
            glColor4fv(@colStop);
            glVertex3f(0, 1, 0);
            f:=2*PI/Slices;
            SinCos(DegToRad(start), vertex1[1], r);
            glColor4fv(@colStart);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glVertex4fv(@vertex1);
            end;
         glEnd;
      end else begin
         vertex2[3]:=1;
         // triangle strip
         glBegin(GL_TRIANGLE_STRIP);
            f:=2*PI/Slices;
            SinCos(DegToRad(start), vertex1[1], r);
            SinCos(DegToRad(stop), vertex2[1], r2);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glColor4fv(@colStart);
               glVertex4fv(@vertex1);
               SinCosRadius(i*f, r2, vertex2[2], vertex2[0]);
               glColor4fv(@colStop);
               glVertex4fv(@vertex2);
            end;
         glEnd;
      end;
   end;
var
   n : Integer;
   t, t2 : Single;
begin
   if StartAngle=StopAngle then Exit;
   for n:=0 to Stacks-1 do begin
      t:=n/Stacks;
      t2:=(n+1)/Stacks;
      RenderBand(Lerp(StartAngle, StopAngle, t),
                 Lerp(StartAngle, StopAngle, t2),
                 VectorLerp(StartColor.Color, StopColor.Color, t),
                 VectorLerp(StartColor.Color, StopColor.Color, t2));
   end;
end;

procedure TSkyBand.DrawWithAlpha(Alpha: Single);
   procedure RenderAlphaBand(start, stop : Single; const colStart, colStop : TVector);
   var
      i : Integer;
      f, r, r2 : Single;
      vertex1, vertex2 : TVector;
   begin
      vertex1[3]:=1;
      if start=-90 then begin
         // triangle fan with south pole
         glBegin(GL_TRIANGLE_FAN);
            glColor4fv(@colStart);
            glVertex3f(0, -1, 0);
            f:=2*PI/Slices;
            SinCos(DegToRad(stop), vertex1[1], r);
            glColor4fv(@colStop);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glVertex4fv(@vertex1);
            end;
         glEnd;
      end else if stop=90 then begin
         // triangle fan with north pole
         glBegin(GL_TRIANGLE_FAN);
            glColor4fv(@colStop);
            glVertex3f(0, 1, 0);
            f:=2*PI/Slices;
            SinCos(DegToRad(start), vertex1[1], r);
            glColor4fv(@colStart);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glVertex4fv(@vertex1);
            end;
         glEnd;
      end else begin
         vertex2[3]:=1;
         // triangle strip
         glBegin(GL_TRIANGLE_STRIP);
            f:=2*PI/Slices;
            SinCos(DegToRad(start), vertex1[1], r);
            SinCos(DegToRad(stop), vertex2[1], r2);
            for i:=0 to Slices do begin
               SinCosRadius(i*f, r, vertex1[2], vertex1[0]);
               glColor4fv(@colStart);
               glVertex4fv(@vertex1);
               SinCosRadius(i*f, r2, vertex2[2], vertex2[0]);
               glColor4fv(@colStop);
               glVertex4fv(@vertex2);
            end;
         glEnd;
      end;
   end;
var
   n : Integer;
   t, t2 : Single;
   First, Last: TVector;
begin
   if StartAngle=StopAngle then Exit;
   for n:=0 to Stacks-1 do begin
      t:=n/Stacks;
      t2:=(n+1)/Stacks;
      First := StartColor.Color;
      Last := StopColor.Color;
      First[3] := Alpha;
      Last[3] := Alpha;
      RenderAlphaBand(Lerp(StartAngle, StopAngle, t),
                 Lerp(StartAngle, StopAngle, t2),
                 VectorLerp(First, Last, t),
                 VectorLerp(First, Last, t2));
   end;
end;

end.
