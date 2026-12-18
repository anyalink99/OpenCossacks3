# Draws the OpenCossacks3 icon (original artwork of this project) and writes a
# multi-size .ico: 16..64 px as 32-bit DIBs, 256 px as PNG.
#   powershell -NoProfile -File tools/installer/make_icon.ps1 -Out tools/installer/installer.ico [-PreviewDir dir]
param(
    [Parameter(Mandatory = $true)][string]$Out,
    [string]$PreviewDir = ''
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.IO;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;

public static class OC3Icon
{
    static PointF Bez(PointF a, PointF b, PointF c, PointF d, float t)
    {
        float u = 1 - t;
        return new PointF(
            u*u*u*a.X + 3*u*u*t*b.X + 3*u*t*t*c.X + t*t*t*d.X,
            u*u*u*a.Y + 3*u*u*t*b.Y + 3*u*t*t*c.Y + t*t*t*d.Y);
    }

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

    // curved sabre (shashka) along a cubic spine, edge on the convex side, tapering to the tip
    static void Sabre(Graphics g, float s, PointF[] spine, float width, Color blade, Color hilt, bool mirror)
    {
        int n = 40;
        var left = new PointF[n + 1];
        var right = new PointF[n + 1];
        for (int i = 0; i <= n; i++)
        {
            float t = i / (float)n;
            PointF p = Bez(spine[0], spine[1], spine[2], spine[3], t);
            PointF q = Bez(spine[0], spine[1], spine[2], spine[3], Math.Min(1f, t + 0.01f));
            PointF q0 = Bez(spine[0], spine[1], spine[2], spine[3], Math.Max(0f, t - 0.01f));
            float dx = q.X - q0.X, dy = q.Y - q0.Y;
            float len = (float)Math.Sqrt(dx*dx + dy*dy);
            float nx = -dy / len, ny = dx / len;
            if (mirror) { nx = -nx; ny = -ny; }
            float w = width * (t < 0.85f ? 1f - 0.25f * t : (1f - 0.25f * 0.85f) * (1f - t) / 0.15f);
            left[i] = new PointF((p.X + nx * w * 0.35f) * s, (p.Y + ny * w * 0.35f) * s);
            right[i] = new PointF((p.X - nx * w * 0.65f) * s, (p.Y - ny * w * 0.65f) * s);
        }
        var path = new GraphicsPath();
        path.AddLines(left);
        Array.Reverse(right);
        path.AddLines(right);
        path.CloseFigure();
        using (var b = new SolidBrush(blade)) g.FillPath(b, path);

        // shashka hilt: no guard, a grip that bends towards the edge and a split pommel
        PointF a = spine[0];
        PointF a2 = Bez(spine[0], spine[1], spine[2], spine[3], 0.02f);
        float ux = a2.X - a.X, uy = a2.Y - a.Y;
        float ul = (float)Math.Sqrt(ux*ux + uy*uy); ux /= ul; uy /= ul;
        float gx = -uy, gy = ux;
        if (mirror) { gx = -gx; gy = -gy; }
        float hl = width * 1.9f;
        var grip = new PointF[] {
            new PointF(a.X * s, a.Y * s),
            new PointF((a.X - ux*hl*0.5f) * s, (a.Y - uy*hl*0.5f) * s),
            new PointF((a.X - ux*hl*0.9f - gx*width*0.2f) * s, (a.Y - uy*hl*0.9f - gy*width*0.2f) * s),
            new PointF((a.X - ux*hl - gx*width*0.45f) * s, (a.Y - uy*hl - gy*width*0.45f) * s) };
        using (var pen = new Pen(hilt, width * 0.85f * s))
        {
            pen.StartCap = LineCap.Round; pen.EndCap = LineCap.Round;
            g.DrawBezier(pen, grip[0], grip[1], grip[2], grip[3]);
        }
        using (var pen = new Pen(Color.FromArgb(255, 0xE0, 0x9A, 0x10), width * 0.85f * s))
        {
            pen.StartCap = LineCap.Round; pen.EndCap = LineCap.Round;
            float r0 = width * 0.12f;
            g.DrawLine(pen, (a.X - ux*r0) * s, (a.Y - uy*r0) * s, (a.X + ux*r0) * s, (a.Y + uy*r0) * s);
        }
    }

    public static Bitmap Draw(int s)
    {
        var bmp = new Bitmap(s, s, PixelFormat.Format32bppArgb);
        using (var g = Graphics.FromImage(bmp))
        {
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
            g.Clear(Color.Transparent);

            float m = s <= 24 ? 0.5f : s * 0.03f;
            var r = new RectangleF(m, m, s - 2*m, s - 2*m);
            using (var bg = Rounded(r, s * 0.22f))
            {
                using (var br = new LinearGradientBrush(new PointF(0, 0), new PointF(s, s), Color.Black, Color.Black))
                {
                    var cb = new ColorBlend(3);
                    cb.Colors = new[] { Color.FromArgb(255, 0xFF, 0x4D, 0x6D), Color.FromArgb(255, 0xB0, 0x3C, 0xE8), Color.FromArgb(255, 0x3D, 0x7B, 0xFF) };
                    cb.Positions = new[] { 0f, 0.5f, 1f };
                    br.InterpolationColors = cb;
                    g.FillPath(br, bg);
                }
                g.SetClip(bg);
                if (s >= 32)
                {
                    using (var w = new SolidBrush(Color.FromArgb(34, 255, 255, 255)))
                    {
                        g.FillEllipse(w, s * 0.58f, -s * 0.18f, s * 0.62f, s * 0.62f);
                        g.FillEllipse(w, -s * 0.16f, s * 0.66f, s * 0.44f, s * 0.44f);
                    }
                }
            }

            // two crossed shashkas behind the numeral, hilts at the bottom, tips at the top corners
            float sw = s <= 24 ? 0.085f : 0.062f;
            var blade = Color.FromArgb(240, 255, 255, 255);
            var gold = Color.FromArgb(255, 0xFF, 0xD4, 0x3B);
            var sp1 = new[] { new PointF(0.25f, 0.80f), new PointF(0.42f, 0.66f), new PointF(0.62f, 0.40f), new PointF(0.78f, 0.13f) };
            var sp2 = new PointF[4];
            for (int i = 0; i < 4; i++) sp2[i] = new PointF(1f - sp1[i].X, sp1[i].Y);
            Sabre(g, s, sp1, sw, blade, gold, false);
            Sabre(g, s, sp2, sw, blade, gold, true);

            // numeral 3 with an outline in the background colour so it stays clear of the sabre
            using (var fam = new FontFamily("Arial Black"))
            using (var path = new GraphicsPath())
            {
                float em = s * 0.66f;
                path.FillMode = FillMode.Winding;
                path.AddString("3", fam, (int)FontStyle.Regular, em, new PointF(0, 0), StringFormat.GenericTypographic);
                RectangleF b = path.GetBounds();
                var mx = new Matrix();
                mx.Translate(s * 0.50f - (b.X + b.Width / 2), s * 0.52f - (b.Y + b.Height / 2));
                path.Transform(mx);
                // outline: the numeral drawn in the outline colour around a circle, then the
                // white numeral on top (the glyph's overlapping contours rule out stroking its path)
                float ow = Math.Max(1f, s * 0.035f);
                using (var outline = new SolidBrush(Color.FromArgb(255, 0x9A, 0x3F, 0xD9)))
                using (var w = new SolidBrush(Color.White))
                using (var font = new Font(fam, em, FontStyle.Regular, GraphicsUnit.Pixel))
                {
                    foreach (float rr in new[] { ow, ow * 0.66f, ow * 0.33f })
                        for (int k = 0; k < 36; k++)
                        {
                            double an = k * Math.PI / 18;
                            g.DrawString("3", font, outline, new PointF(mx.OffsetX + (float)Math.Cos(an) * rr, mx.OffsetY + (float)Math.Sin(an) * rr), StringFormat.GenericTypographic);
                        }
                    g.DrawString("3", font, w, new PointF(mx.OffsetX, mx.OffsetY), StringFormat.GenericTypographic);
                }
            }
        }
        return bmp;
    }

    static byte[] Dib(Bitmap b)
    {
        int s = b.Width;
        var ms = new MemoryStream();
        var w = new BinaryWriter(ms);
        w.Write(40); w.Write(s); w.Write(s * 2); w.Write((short)1); w.Write((short)32);
        w.Write(0); w.Write(0); w.Write(0); w.Write(0); w.Write(0); w.Write(0);
        for (int y = s - 1; y >= 0; y--)
            for (int x = 0; x < s; x++)
            {
                Color c = b.GetPixel(x, y);
                w.Write(c.B); w.Write(c.G); w.Write(c.R); w.Write(c.A);
            }
        int maskRow = ((s + 31) / 32) * 4;
        for (int y = s - 1; y >= 0; y--)
        {
            var row = new byte[maskRow];
            for (int x = 0; x < s; x++)
                if (b.GetPixel(x, y).A == 0) row[x / 8] |= (byte)(0x80 >> (x % 8));
            w.Write(row);
        }
        return ms.ToArray();
    }

    public static void Save(string path, string previewDir)
    {
        int[] sizes = { 16, 20, 24, 32, 40, 48, 64, 256 };
        var data = new byte[sizes.Length][];
        for (int i = 0; i < sizes.Length; i++)
        {
            using (var b = Draw(sizes[i]))
            {
                if (sizes[i] >= 256)
                {
                    var ms = new MemoryStream();
                    b.Save(ms, ImageFormat.Png);
                    data[i] = ms.ToArray();
                }
                else
                    data[i] = Dib(b);
                if (!string.IsNullOrEmpty(previewDir))
                    b.Save(Path.Combine(previewDir, "icon-" + sizes[i] + ".png"), ImageFormat.Png);
            }
        }
        using (var f = new BinaryWriter(File.Create(path)))
        {
            f.Write((short)0); f.Write((short)1); f.Write((short)sizes.Length);
            int off = 6 + 16 * sizes.Length;
            for (int i = 0; i < sizes.Length; i++)
            {
                f.Write((byte)(sizes[i] >= 256 ? 0 : sizes[i]));
                f.Write((byte)(sizes[i] >= 256 ? 0 : sizes[i]));
                f.Write((byte)0); f.Write((byte)0);
                f.Write((short)1); f.Write((short)32);
                f.Write(data[i].Length); f.Write(off);
                off += data[i].Length;
            }
            foreach (var d in data) f.Write(d);
        }
    }
}
'@
if ($PreviewDir) { New-Item -ItemType Directory -Force $PreviewDir | Out-Null }
[OC3Icon]::Save([IO.Path]::GetFullPath($Out), $(if ($PreviewDir) { [IO.Path]::GetFullPath($PreviewDir) } else { '' }))
"wrote $Out"
