# Draws the README download banner (1520x360, rendered at 2x for width=760)
# and optionally the GitHub repository social preview banner (1280x640) in the
# Cossacks 3-inspired wrought-iron, antique bronze, and dusk battlefield style.
#   powershell -NoProfile -File tools/installer/make_banner.ps1 -Out docs/images/download-banner.png [-SocialOut docs/images/social-preview.png]
param(
    [Parameter(Mandatory = $true)][string]$Out,
    [string]$SocialOut = '',
    [string]$HeaderArt = '',
    [string]$SocialArt = '',
    [string]$Wordmark = ''
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
if (-not $HeaderArt) { $HeaderArt = Join-Path $here 'header_art.jpg' }
if (-not $SocialArt) { $SocialArt = Join-Path $here 'social_art.jpg' }
if (-not $Wordmark)  { $Wordmark  = Join-Path $here 'logo_wordmark.png' }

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

    static void Rivet(Graphics g, float cx, float cy, float r)
    {
        using (var sh = new SolidBrush(Color.FromArgb(0xB0, 0x05, 0x03, 0x02)))
            g.FillEllipse(sh, cx - r, cy - r + 0.9f, r * 2, r * 2);
        using (var p = new GraphicsPath())
        {
            p.AddEllipse(cx - r, cy - r, r * 2, r * 2);
            using (var br = new PathGradientBrush(p))
            {
                br.CenterPoint = new PointF(cx - r * 0.3f, cy - r * 0.35f);
                br.CenterColor = Color.FromArgb(0xFF, 0xD2, 0xAE, 0x7A);
                br.SurroundColors = new[] { Color.FromArgb(0xFF, 0x3E, 0x2D, 0x20) };
                g.FillEllipse(br, cx - r, cy - r, r * 2, r * 2);
            }
        }
    }

    static void CornerOrnament(Graphics g, float x, float y, float dx, float dy, float scale)
    {
        using (var pen = new Pen(Color.FromArgb(0xCC, 0xB8, 0x8B, 0x52), 1.6f * scale))
        {
            pen.StartCap = pen.EndCap = LineCap.Round;
            g.DrawLine(pen, x, y + dy * 14 * scale, x, y + dy * 3 * scale);
            g.DrawLine(pen, x + dx * 3 * scale, y, x + dx * 14 * scale, y);
            float a = 8 * scale;
            g.DrawArc(pen,
                dx > 0 ? x : x - a,
                dy > 0 ? y : y - a,
                a, a,
                dx > 0 ? (dy > 0 ? 180 : 90) : (dy > 0 ? 270 : 0), 90);
        }
        Rivet(g, x + dx * 18 * scale, y + dy * 1.5f * scale, 2.2f * scale);
        Rivet(g, x + dx * 1.5f * scale, y + dy * 18 * scale, 2.2f * scale);
    }

    static void DrawFrame(Graphics g, float W, float H, float pad, float outerRad, float innerRad, float scale)
    {
        var outer = new RectangleF(1, 1, W - 2, H - 2);
        using (var framePath = Rounded(outer, outerRad))
        {
            using (var frameBrush = new LinearGradientBrush(
                new PointF(0, 0), new PointF(0, H),
                Color.FromArgb(0xFF, 0x4A, 0x39, 0x2B),
                Color.FromArgb(0xFF, 0x1D, 0x15, 0x10)))
            {
                var cb = new ColorBlend(3);
                cb.Colors = new[] {
                    Color.FromArgb(0xFF, 0x57, 0x44, 0x33),
                    Color.FromArgb(0xFF, 0x2A, 0x20, 0x18),
                    Color.FromArgb(0xFF, 0x1A, 0x13, 0x0E)
                };
                cb.Positions = new[] { 0f, 0.5f, 1f };
                frameBrush.InterpolationColors = cb;
                g.FillPath(frameBrush, framePath);
            }
            using (var edgePen = new Pen(Color.FromArgb(0xFF, 0x8F, 0x6B, 0x3E), 1.5f * scale))
                g.DrawPath(edgePen, framePath);
        }
    }

    public static void SaveDownload(string outPath, string artPath, string wordmarkPath)
    {
        const float W = 760, H = 180, S = 2;
        using (var bmp = new Bitmap((int)(W * S), (int)(H * S), PixelFormat.Format32bppArgb))
        using (var g = Graphics.FromImage(bmp))
        {
            g.ScaleTransform(S, S);
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
            g.Clear(Color.Transparent);

            var inner = new RectangleF(8, 8, W - 16, H - 16);
            DrawFrame(g, W, H, 8, 14, 9, 1.0f);

            using (var innerPath = Rounded(inner, 9))
            {
                g.SetClip(innerPath);
                if (File.Exists(artPath))
                {
                    using (var art = Image.FromFile(artPath))
                        g.DrawImage(art, inner);
                }

                // Warm dark readability vignette on left + subtle edge darkening on right
                using (var vig = new LinearGradientBrush(
                    new PointF(inner.Left, 0), new PointF(inner.Right, 0),
                    Color.FromArgb(0xE0, 0x12, 0x0B, 0x07),
                    Color.FromArgb(0x88, 0x12, 0x0B, 0x07)))
                {
                    var cb = new ColorBlend(4);
                    cb.Colors = new[] {
                        Color.FromArgb(0xE0, 0x12, 0x0B, 0x07),
                        Color.FromArgb(0xAC, 0x15, 0x0D, 0x09),
                        Color.FromArgb(0x2A, 0x18, 0x0E, 0x08),
                        Color.FromArgb(0x9C, 0x12, 0x0B, 0x07)
                    };
                    cb.Positions = new[] { 0f, 0.46f, 0.72f, 1f };
                    vig.InterpolationColors = cb;
                    g.FillRectangle(vig, inner);
                }

                using (var topSh = new LinearGradientBrush(new PointF(0, inner.Top), new PointF(0, inner.Top + 16),
                    Color.FromArgb(0x96, 0x08, 0x05, 0x03), Color.FromArgb(0x00, 0x08, 0x05, 0x03)))
                    g.FillRectangle(topSh, inner.Left, inner.Top, inner.Width, 16);
                using (var botSh = new LinearGradientBrush(new PointF(0, inner.Bottom - 18), new PointF(0, inner.Bottom),
                    Color.FromArgb(0x00, 0x08, 0x05, 0x03), Color.FromArgb(0xA8, 0x08, 0x05, 0x03)))
                    g.FillRectangle(botSh, inner.Left, inner.Bottom - 18, inner.Width, 18);

                float[,] sparks = {
                    { 148, 152, 0.9f }, { 295, 148, 0.85f }, { 430, 154, 1.0f },
                    { 490, 34, 0.9f },  { 555, 152, 0.95f }, { 385, 24, 0.85f }
                };
                for (int i = 0; i < sparks.GetLength(0); i++)
                {
                    float sx = sparks[i, 0], sy = sparks[i, 1], sr = sparks[i, 2];
                    using (var gb = new SolidBrush(Color.FromArgb(0x48, 0xFF, 0x6E, 0x1A)))
                        g.FillEllipse(gb, sx - sr * 3.0f, sy - sr * 3.0f, sr * 6.0f, sr * 6.0f);
                    using (var cb = new SolidBrush(Color.FromArgb(0xD8, 0xFF, 0xD2, 0x7A)))
                        g.FillEllipse(cb, sx - sr, sy - sr, sr * 2.0f, sr * 2.0f);
                }

                g.ResetClip();
                using (var innerRim = new Pen(Color.FromArgb(0xC8, 0x7C, 0x5B, 0x36), 1.3f))
                    g.DrawPath(innerRim, innerPath);
            }

            CornerOrnament(g, 5, 5, 1, 1, 1.0f);
            CornerOrnament(g, W - 5, 5, -1, 1, 1.0f);
            CornerOrnament(g, 5, H - 5, 1, -1, 1.0f);
            CornerOrnament(g, W - 5, H - 5, -1, -1, 1.0f);
            foreach (float rx in new[] { 120f, 250f, 380f, 510f, 640f })
            {
                Rivet(g, rx, 4.5f, 2.0f);
                Rivet(g, rx, H - 4.5f, 2.0f);
            }
            Rivet(g, 4.5f, H / 2, 2.0f);
            Rivet(g, W - 4.5f, H / 2, 2.0f);

            // Forged metallic OPENCOSSACKS 3 wordmark on the left
            float lx0 = 32;
            if (File.Exists(wordmarkPath))
            {
                using (var wm = Image.FromFile(wordmarkPath))
                {
                    float ww = 396f;
                    float wh = ww * wm.Height / wm.Width;
                    g.DrawImage(wm, new RectangleF(lx0, 22, ww, wh));
                }
            }

            var sf = StringFormat.GenericTypographic;
            using (var subFont = new Font("Georgia", 15.5f, FontStyle.Regular, GraphicsUnit.Pixel))
            using (var tagFont = new Font("Segoe UI Semibold", 11.2f, FontStyle.Regular, GraphicsUnit.Pixel))
            {
                float tx = lx0 + 4;
                using (var sh = new SolidBrush(Color.FromArgb(0xCC, 0x05, 0x03, 0x02)))
                    g.DrawString("Native Win64 Engine  |  Installer & Updater", subFont, sh, tx + 1.2f, 111.5f, sf);
                using (var gold = new SolidBrush(Color.FromArgb(0xFF, 0xE8, 0xCA, 0x96)))
                    g.DrawString("Native Win64 Engine  |  Installer & Updater", subFont, gold, tx, 110.5f, sf);

                using (var rule = new LinearGradientBrush(new PointF(tx, 0), new PointF(tx + 340, 0),
                    Color.FromArgb(0xB8, 0xC8, 0x96, 0x54), Color.FromArgb(0x00, 0xC8, 0x96, 0x54)))
                using (var rp = new Pen(rule, 1.1f))
                    g.DrawLine(rp, tx, 134, tx + 340, 134);

                using (var sh2 = new SolidBrush(Color.FromArgb(0xD8, 0x05, 0x03, 0x02)))
                    g.DrawString("WINDOWS X64  |  STEAM & GOG AUTO-DETECT  |  1-CLICK INSTALL", tagFont, sh2, tx + 1, 142, sf);
                using (var muted = new SolidBrush(Color.FromArgb(0xE0, 0xD2, 0xB8, 0x90)))
                    g.DrawString("WINDOWS X64  |  STEAM & GOG AUTO-DETECT  |  1-CLICK INSTALL", tagFont, muted, tx, 141, sf);
            }

            // Forged ember-bronze "Download" CTA button on the right
            using (var btnFont = new Font("Georgia", 20, FontStyle.Bold, GraphicsUnit.Pixel))
            {
                const string label = "Download";
                float tw = g.MeasureString(label, btnFont, PointF.Empty, sf).Width;
                float pw = 24 + 22 + 12 + tw + 26, ph = 56;
                var btn = new RectangleF(W - 32 - pw, (H - ph) / 2, pw, ph);

                using (var sh = Rounded(new RectangleF(btn.X - 2, btn.Y + 4, btn.Width + 4, btn.Height + 2), 9))
                using (var sb = new SolidBrush(Color.FromArgb(0xB8, 0x05, 0x02, 0x01)))
                    g.FillPath(sb, sh);
                using (var glow = Rounded(RectangleF.Inflate(btn, 3, 3), 10))
                using (var gp = new Pen(Color.FromArgb(0x68, 0xFF, 0x7A, 0x1A), 3f))
                    g.DrawPath(gp, glow);

                using (var bp = Rounded(btn, 7))
                {
                    using (var bb = new LinearGradientBrush(new PointF(0, btn.Top), new PointF(0, btn.Bottom),
                        Color.FromArgb(0xFF, 0xC8, 0x5E, 0x1B), Color.FromArgb(0xFF, 0x5E, 0x23, 0x0A)))
                    {
                        var cb = new ColorBlend(3);
                        cb.Colors = new[] {
                            Color.FromArgb(0xFF, 0xD8, 0x6D, 0x24),
                            Color.FromArgb(0xFF, 0x9B, 0x3D, 0x12),
                            Color.FromArgb(0xFF, 0x54, 0x1F, 0x09)
                        };
                        cb.Positions = new[] { 0f, 0.52f, 1f };
                        bb.InterpolationColors = cb;
                        g.FillPath(bb, bp);
                    }
                    g.SetClip(bp);
                    using (var sheen = new LinearGradientBrush(new PointF(0, btn.Top), new PointF(0, btn.Top + btn.Height * 0.45f),
                        Color.FromArgb(0x40, 0xFF, 0xE2, 0xA8), Color.FromArgb(0x00, 0xFF, 0xE2, 0xA8)))
                        g.FillRectangle(sheen, btn.X, btn.Y, btn.Width, btn.Height * 0.45f);
                    g.ResetClip();

                    using (var rim = new Pen(Color.FromArgb(0xFF, 0xE3, 0xAE, 0x62), 1.8f))
                        g.DrawPath(rim, bp);
                }

                Rivet(g, btn.Left + 7, btn.Top + 7, 1.7f);
                Rivet(g, btn.Right - 7, btn.Top + 7, 1.7f);
                Rivet(g, btn.Left + 7, btn.Bottom - 7, 1.7f);
                Rivet(g, btn.Right - 7, btn.Bottom - 7, 1.7f);

                Color inkCol = Color.FromArgb(0xFF, 0xFF, 0xF1, 0xD6);
                float ax = btn.X + 24 + 11, top = btn.Y + 16, bot = btn.Y + 34;
                using (var pen = new Pen(Color.FromArgb(0xB0, 0x14, 0x07, 0x02), 3.4f))
                {
                    pen.StartCap = pen.EndCap = LineCap.Round;
                    pen.LineJoin = LineJoin.Round;
                    g.DrawLine(pen, ax + 1, top + 1.5f, ax + 1, bot + 1.5f);
                    g.DrawLines(pen, new[] { new PointF(ax - 5.5f, bot - 5), new PointF(ax + 1, bot + 1.5f), new PointF(ax + 7.5f, bot - 5) });
                    g.DrawLines(pen, new[] { new PointF(ax - 10, bot + 2.5f), new PointF(ax - 10, bot + 7.5f),
                                             new PointF(ax + 12, bot + 7.5f), new PointF(ax + 12, bot + 2.5f) });
                }
                using (var pen = new Pen(inkCol, 2.8f))
                {
                    pen.StartCap = pen.EndCap = LineCap.Round;
                    pen.LineJoin = LineJoin.Round;
                    g.DrawLine(pen, ax, top, ax, bot);
                    g.DrawLines(pen, new[] { new PointF(ax - 6, bot - 6), new PointF(ax, bot), new PointF(ax + 6, bot - 6) });
                    g.DrawLines(pen, new[] { new PointF(ax - 11, bot + 1), new PointF(ax - 11, bot + 6),
                                             new PointF(ax + 11, bot + 6), new PointF(ax + 11, bot + 1) });
                }
                float lx = btn.X + 24 + 22 + 12;
                float ly = btn.Y + (ph - btnFont.GetHeight(g)) / 2 - 0.5f;
                using (var sh = new SolidBrush(Color.FromArgb(0xC0, 0x12, 0x06, 0x02)))
                    g.DrawString(label, btnFont, sh, lx + 1.2f, ly + 1.6f, sf);
                using (var ib = new SolidBrush(inkCol))
                    g.DrawString(label, btnFont, ib, lx, ly, sf);
            }

            bmp.Save(outPath, ImageFormat.Png);
        }
    }

    public static void SaveSocial(string outPath, string artPath, string wordmarkPath)
    {
        const float W = 1280, H = 640;
        using (var bmp = new Bitmap((int)W, (int)H, PixelFormat.Format32bppArgb))
        using (var g = Graphics.FromImage(bmp))
        {
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
            g.Clear(Color.FromArgb(0xFF, 0x14, 0x0E, 0x0A));

            var inner = new RectangleF(16, 16, W - 32, H - 32);
            DrawFrame(g, W, H, 16, 20, 12, 1.5f);

            using (var innerPath = Rounded(inner, 12))
            {
                g.SetClip(innerPath);
                if (File.Exists(artPath))
                {
                    using (var art = Image.FromFile(artPath))
                        g.DrawImage(art, inner);
                }

                // Cinematic dusk vignette: darker at top/bottom/edges so centered wordmark pops vividly
                using (var vVig = new LinearGradientBrush(new PointF(0, inner.Top), new PointF(0, inner.Bottom),
                    Color.FromArgb(0xC8, 0x10, 0x0A, 0x07), Color.FromArgb(0xEA, 0x10, 0x0A, 0x07)))
                {
                    var cb = new ColorBlend(4);
                    cb.Colors = new[] {
                        Color.FromArgb(0x78, 0x10, 0x0A, 0x07),
                        Color.FromArgb(0x36, 0x14, 0x0C, 0x08),
                        Color.FromArgb(0x84, 0x12, 0x0B, 0x07),
                        Color.FromArgb(0xEA, 0x10, 0x09, 0x06)
                    };
                    cb.Positions = new[] { 0f, 0.34f, 0.68f, 1f };
                    vVig.InterpolationColors = cb;
                    g.FillRectangle(vVig, inner);
                }
                using (var hVig = new LinearGradientBrush(new PointF(inner.Left, 0), new PointF(inner.Right, 0),
                    Color.FromArgb(0x90, 0x10, 0x0A, 0x07), Color.FromArgb(0x90, 0x10, 0x0A, 0x07)))
                {
                    var cb = new ColorBlend(3);
                    cb.Colors = new[] {
                        Color.FromArgb(0x88, 0x10, 0x0A, 0x07),
                        Color.FromArgb(0x10, 0x10, 0x0A, 0x07),
                        Color.FromArgb(0x88, 0x10, 0x0A, 0x07)
                    };
                    cb.Positions = new[] { 0f, 0.5f, 1f };
                    hVig.InterpolationColors = cb;
                    g.FillRectangle(hVig, inner);
                }

                // Subtle ember dust across the dark dusk
                float[,] sparks = {
                    { 180, 120, 1.8f }, { 320, 520, 1.6f }, { 520, 140, 1.5f },
                    { 840, 110, 1.7f }, { 1090, 190, 1.8f }, { 980, 495, 1.6f },
                    { 240, 440, 1.5f }, { 640, 535, 1.5f }, { 1120, 450, 1.7f }
                };
                for (int i = 0; i < sparks.GetLength(0); i++)
                {
                    float sx = sparks[i, 0], sy = sparks[i, 1], sr = sparks[i, 2];
                    using (var gb = new SolidBrush(Color.FromArgb(0x4A, 0xFF, 0x6E, 0x1A)))
                        g.FillEllipse(gb, sx - sr * 3.5f, sy - sr * 3.5f, sr * 7.0f, sr * 7.0f);
                    using (var cb = new SolidBrush(Color.FromArgb(0xE0, 0xFF, 0xD2, 0x7A)))
                        g.FillEllipse(cb, sx - sr, sy - sr, sr * 2.0f, sr * 2.0f);
                }

                g.ResetClip();
                using (var innerRim = new Pen(Color.FromArgb(0xD0, 0x8F, 0x6B, 0x3E), 2.0f))
                    g.DrawPath(innerRim, innerPath);
            }

            CornerOrnament(g, 9, 9, 1, 1, 1.6f);
            CornerOrnament(g, W - 9, 9, -1, 1, 1.6f);
            CornerOrnament(g, 9, H - 9, 1, -1, 1.6f);
            CornerOrnament(g, W - 9, H - 9, -1, -1, 1.6f);
            for (float rx = 180; rx <= W - 180; rx += 184)
            {
                Rivet(g, rx, 8.5f, 3.2f);
                Rivet(g, rx, H - 8.5f, 3.2f);
            }
            for (float ry = 160; ry <= H - 160; ry += 160)
            {
                Rivet(g, 8.5f, ry, 3.2f);
                Rivet(g, W - 8.5f, ry, 3.2f);
            }

            // Warm subtle glow behind the centered forged wordmark
            using (var gp = new GraphicsPath())
            {
                gp.AddEllipse(170, 120, 940, 260);
                using (var glow = new PathGradientBrush(gp))
                {
                    glow.CenterColor = Color.FromArgb(0x52, 0x10, 0x08, 0x05);
                    glow.SurroundColors = new[] { Color.FromArgb(0x00, 0x10, 0x08, 0x05) };
                    g.FillPath(glow, gp);
                }
            }

            if (File.Exists(wordmarkPath))
            {
                using (var wm = Image.FromFile(wordmarkPath))
                {
                    float ww = 920f;
                    float wh = ww * wm.Height / wm.Width;
                    g.DrawImage(wm, new RectangleF((W - ww) / 2, 162, ww, wh));
                }
            }

            var sfCenter = new StringFormat(StringFormat.GenericTypographic) { Alignment = StringAlignment.Center };
            using (var subFont = new Font("Georgia", 28f, FontStyle.Regular, GraphicsUnit.Pixel))
            using (var pillFont = new Font("Segoe UI Semibold", 17f, FontStyle.Regular, GraphicsUnit.Pixel))
            {
                const string sub = "Open-Source Native Win64 Object Pascal Engine for Cossacks 3";
                using (var sh = new SolidBrush(Color.FromArgb(0xE0, 0x05, 0x03, 0x02)))
                    g.DrawString(sub, subFont, sh, W / 2 + 2, 390, sfCenter);
                using (var gold = new SolidBrush(Color.FromArgb(0xFF, 0xEE, 0xD2, 0xA0)))
                    g.DrawString(sub, subFont, gold, W / 2, 388, sfCenter);

                // Ornamental bronze rule under tagline
                using (var rule = new LinearGradientBrush(new PointF(280, 0), new PointF(W - 280, 0),
                    Color.FromArgb(0x00, 0xC8, 0x96, 0x54), Color.FromArgb(0x00, 0xC8, 0x96, 0x54)))
                {
                    var cb = new ColorBlend(3);
                    cb.Colors = new[] {
                        Color.FromArgb(0x00, 0xC8, 0x96, 0x54),
                        Color.FromArgb(0xD0, 0xD8, 0xA6, 0x60),
                        Color.FromArgb(0x00, 0xC8, 0x96, 0x54)
                    };
                    cb.Positions = new[] { 0f, 0.5f, 1f };
                    rule.InterpolationColors = cb;
                    using (var rp = new Pen(rule, 1.8f))
                        g.DrawLine(rp, 280, 444, W - 280, 444);
                }

                // Four forged antique-bronze feature plaques along the bottom
                string[] tags = { "Native x86-64", "x64 Script JIT", "Hardware Instancing", "100% Lockstep" };
                float gap = 18f, ph = 42f, py = 478f;
                float[] widths = new float[tags.Length];
                float totalW = 0;
                for (int i = 0; i < tags.Length; i++)
                {
                    widths[i] = g.MeasureString(tags[i], pillFont, PointF.Empty, StringFormat.GenericTypographic).Width + 44f;
                    totalW += widths[i] + (i > 0 ? gap : 0);
                }
                float cx = (W - totalW) / 2;
                for (int i = 0; i < tags.Length; i++)
                {
                    var pr = new RectangleF(cx, py, widths[i], ph);
                    using (var pp = Rounded(pr, 7))
                    {
                        using (var pb = new LinearGradientBrush(new PointF(0, pr.Top), new PointF(0, pr.Bottom),
                            Color.FromArgb(0xD8, 0x33, 0x24, 0x1A), Color.FromArgb(0xE8, 0x1A, 0x12, 0x0D)))
                            g.FillPath(pb, pp);
                        using (var rim = new Pen(Color.FromArgb(0xC8, 0xA8, 0x7E, 0x48), 1.4f))
                            g.DrawPath(rim, pp);
                    }
                    Rivet(g, pr.Left + 7, pr.Top + 7, 1.6f);
                    Rivet(g, pr.Right - 7, pr.Top + 7, 1.6f);
                    Rivet(g, pr.Left + 7, pr.Bottom - 7, 1.6f);
                    Rivet(g, pr.Right - 7, pr.Bottom - 7, 1.6f);
                    float ty = pr.Top + (ph - pillFont.GetHeight(g)) / 2 - 0.5f;
                    using (var tb = new SolidBrush(Color.FromArgb(0xFF, 0xF0, 0xDF, 0xBF)))
                        g.DrawString(tags[i], pillFont, tb, pr.X + pr.Width / 2, ty, sfCenter);
                    cx += widths[i] + gap;
                }
            }

            bmp.Save(outPath, ImageFormat.Png);
        }
    }
}
'@
$dir = Split-Path -Parent ([IO.Path]::GetFullPath($Out))
New-Item -ItemType Directory -Force $dir | Out-Null
[OC3Banner]::SaveDownload([IO.Path]::GetFullPath($Out), [IO.Path]::GetFullPath($HeaderArt), [IO.Path]::GetFullPath($Wordmark))
"wrote $Out"
if ($SocialOut) {
    $sdir = Split-Path -Parent ([IO.Path]::GetFullPath($SocialOut))
    New-Item -ItemType Directory -Force $sdir | Out-Null
    [OC3Banner]::SaveSocial([IO.Path]::GetFullPath($SocialOut), [IO.Path]::GetFullPath($SocialArt), [IO.Path]::GetFullPath($Wordmark))
    "wrote $SocialOut"
}
