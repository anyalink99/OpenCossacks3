# Draws the README download banner in the style of the updater's header:
# the header gradient, soft bubbles, the app icon and a white "Download" pill.
# Rendered at 2x for sharp text on high-DPI screens; the README shows it at half size.
#   powershell -NoProfile -File tools/installer/make_banner.ps1 -Out docs/images/download-banner.png
param(
    [Parameter(Mandatory = $true)][string]$Out,
    [string]$Ico = ''
)
$ErrorActionPreference = 'Stop'
if (-not $Ico) { $Ico = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'installer.ico' }
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.IO;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;

public static class OC3Banner
{
    const float W = 760, H = 180, S = 2;          // logical size, render scale

    static readonly Color[] Grad = {               // HeaderGrad of the updater
        Color.FromArgb(0xFF, 0x4D, 0x6D), Color.FromArgb(0xB0, 0x3C, 0xE8), Color.FromArgb(0x3D, 0x7B, 0xFF) };

    static GraphicsPath Rounded(RectangleF r, float rad)
    {
        var p = new GraphicsPath();
        float d = rad * 2;
        p.AddArc(r.X, r.Y, d, d, 180, 90);
        p.AddArc(r.Right - d, r.Y, d, d, 270, 90);
        p.AddArc(r.Right - d, r.Bottom - d, d, d, 0, 90);
        p.AddArc(r.X, r.Bottom - d, d, d, 90, 90);
        p.CloseFigure();
        return p;
    }

    static LinearGradientBrush GradBrush(RectangleF r)
    {
        var b = new LinearGradientBrush(new PointF(r.Left - 1, r.Top - 1), new PointF(r.Right + 1, r.Bottom + 1),
                                        Grad[0], Grad[2]);
        var blend = new ColorBlend(3);
        blend.Colors = Grad;
        blend.Positions = new float[] { 0f, 0.5f, 1f };
        b.InterpolationColors = blend;
        return b;
    }

    static void Circle(Graphics g, float x, float y, float r, int argb)
    {
        using (var b = new SolidBrush(Color.FromArgb(argb)))
            g.FillEllipse(b, x - r, y - r, r * 2, r * 2);
    }

    static Image IconFromIco(string path, int size)
    {
        byte[] f = File.ReadAllBytes(path);
        int n = BitConverter.ToUInt16(f, 4);
        for (int i = 0; i < n; i++)
        {
            int e = 6 + 16 * i, w = f[e] == 0 ? 256 : f[e];
            if (w != size) continue;
            int len = BitConverter.ToInt32(f, e + 8), off = BitConverter.ToInt32(f, e + 12);
            return Image.FromStream(new MemoryStream(f, off, len));
        }
        throw new Exception("no " + size + " px image in " + path);
    }

    public static void Save(string outPath, string icoPath)
    {
        using (var bmp = new Bitmap((int)(W * S), (int)(H * S), PixelFormat.Format32bppArgb))
        using (var g = Graphics.FromImage(bmp))
        {
            g.ScaleTransform(S, S);
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.TextRenderingHint = TextRenderingHint.AntiAlias;
            g.Clear(Color.Transparent);

            var card = new RectangleF(0, 0, W, H);
            using (var shape = Rounded(card, 26))
            {
                using (var b = GradBrush(card)) g.FillPath(b, shape);
                g.SetClip(shape);

                // bubbles, as in the header
                Circle(g, 40, 160, 46, 0x22FFFFFF);
                Circle(g, 225, -14, 62, 0x1AFFFFFF);
                Circle(g, 360, 150, 30, 0x24FFFFFF);
                Circle(g, 470, 30, 22, 0x2AFFFFFF);
                Circle(g, 610, 170, 70, 0x1EFFFFFF);
                Circle(g, 735, 18, 40, 0x22FFFFFF);
                Circle(g, 430, 150, 6, unchecked((int)0xD9FFD43B));
                Circle(g, 560, 34, 5, unchecked((int)0xD963E6BE));
                Circle(g, 320, 34, 5, unchecked((int)0xBFFF8FA3));
                Circle(g, 700, 150, 7, unchecked((int)0xB366D9FF));
                Circle(g, 470, 104, 4, unchecked((int)0xCCFFFFFF));
                Circle(g, 255, 150, 4, unchecked((int)0xCCFFFFFF));
                g.ResetClip();
            }

            // app icon with a soft white halo
            var icon = new RectangleF(34, 40, 100, 100);
            Circle(g, icon.X + 50, icon.Y + 50, 62, 0x26FFFFFF);
            using (var img = IconFromIco(icoPath, 256))
            {
                using (var sh = Rounded(new RectangleF(icon.X - 4, icon.Y + 2, icon.Width + 8, icon.Height + 8), 28))
                using (var b = new SolidBrush(Color.FromArgb(0x30, 0x30, 0x0A, 0x60)))
                    g.FillPath(b, sh);
                using (var rim = Rounded(RectangleF.Inflate(icon, 4, 4), 28))
                using (var b = new SolidBrush(Color.FromArgb(0xF2, 0xFF, 0xFF, 0xFF)))
                    g.FillPath(b, rim);
                g.DrawImage(img, icon);
            }

            // title and subtitle
            using (var black = new Font("Segoe UI Black", 36, FontStyle.Regular, GraphicsUnit.Pixel))
            using (var semi = new Font("Segoe UI Semibold", 17, FontStyle.Regular, GraphicsUnit.Pixel))
            using (var white = new SolidBrush(Color.White))
            using (var soft = new SolidBrush(Color.FromArgb(0xE6, 0xFF, 0xFF, 0xFF)))
            {
                g.DrawString("OpenCossacks3", black, white, 158, 50);
                g.DrawString("Install and update for Windows", semi, soft, 162, 104);
            }

            // white "Download" pill with a gradient label
            using (var bold = new Font("Segoe UI", 22, FontStyle.Bold, GraphicsUnit.Pixel))
            {
                const string label = "Download";
                float tw = g.MeasureString(label, bold, PointF.Empty, StringFormat.GenericTypographic).Width;
                float pw = 30 + 24 + 12 + tw + 32, ph = 60;
                var pill = new RectangleF(W - 36 - pw, (H - ph) / 2, pw, ph);
                using (var sh = Rounded(new RectangleF(pill.X, pill.Y + 4, pill.Width, pill.Height), ph / 2))
                using (var b = new SolidBrush(Color.FromArgb(0x24, 0x30, 0x0A, 0x60)))
                    g.FillPath(b, sh);
                using (var p = Rounded(pill, ph / 2))
                using (var b = new SolidBrush(Color.White))
                    g.FillPath(b, p);

                var ink = new RectangleF(pill.X + 30, pill.Y, 24 + 12 + tw, ph);
                using (var b = GradBrush(ink))
                {
                    // download glyph: arrow into a tray
                    float ax = pill.X + 30 + 12, top = pill.Y + 17, bot = pill.Y + 37;
                    using (var pen = new Pen(b, 3.4f))
                    {
                        pen.StartCap = pen.EndCap = LineCap.Round;
                        pen.LineJoin = LineJoin.Round;
                        g.DrawLine(pen, ax, top, ax, bot);
                        g.DrawLines(pen, new[] { new PointF(ax - 7, bot - 7), new PointF(ax, bot), new PointF(ax + 7, bot - 7) });
                        g.DrawLines(pen, new[] { new PointF(ax - 12, bot + 1), new PointF(ax - 12, bot + 7),
                                                 new PointF(ax + 12, bot + 7), new PointF(ax + 12, bot + 1) });
                    }
                    var sf = StringFormat.GenericTypographic;
                    g.DrawString(label, bold, b, pill.X + 30 + 24 + 12, pill.Y + (ph - bold.GetHeight(g)) / 2 + 1, sf);
                }
            }
            bmp.Save(outPath, ImageFormat.Png);
        }
    }
}
'@
$dir = Split-Path -Parent ([IO.Path]::GetFullPath($Out))
New-Item -ItemType Directory -Force $dir | Out-Null
[OC3Banner]::Save([IO.Path]::GetFullPath($Out), [IO.Path]::GetFullPath($Ico))
"wrote $Out"
