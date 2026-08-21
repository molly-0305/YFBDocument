using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;
using System.Linq;

public class FontReplaceHelper
{
    public static Color MedianColor(List<Color> colors)
    {
        if (colors == null || colors.Count == 0) return Color.White;
        int r = colors.Select(c => (int)c.R).OrderBy(v => v).ElementAt(colors.Count / 2);
        int g = colors.Select(c => (int)c.G).OrderBy(v => v).ElementAt(colors.Count / 2);
        int b = colors.Select(c => (int)c.B).OrderBy(v => v).ElementAt(colors.Count / 2);
        return Color.FromArgb(255, r, g, b);
    }

    public static int Dist(Color a, Color b)
    {
        int dr = a.R - b.R, dg = a.G - b.G, db = a.B - b.B;
        return dr * dr + dg * dg + db * db;
    }

    public static void SampleRegion(Bitmap bmp, Rectangle rect, out Color bg, out Color fg)
    {
        int w = bmp.Width, h = bmp.Height;
        int x0 = Math.Max(0, rect.X);
        int y0 = Math.Max(0, rect.Y);
        int x1 = Math.Min(w - 1, rect.Right);
        int y1 = Math.Min(h - 1, rect.Bottom);
        var border = new List<Color>();
        var inner = new List<Color>();
        int pad = Math.Max(2, Math.Min(rect.Width, rect.Height) / 12);
        for (int y = y0; y <= y1; y++)
        {
            for (int x = x0; x <= x1; x++)
            {
                bool isBorder = x < x0 + pad || x > x1 - pad || y < y0 + pad || y > y1 - pad;
                Color c = bmp.GetPixel(x, y);
                if (isBorder) border.Add(c);
                else inner.Add(c);
            }
        }
        Color bgLocal = MedianColor(border.Count > 0 ? border : inner);
        bg = bgLocal;
        if (inner.Count == 0) { fg = Color.White; return; }
        var far = inner.Where(c => Dist(c, bgLocal) > 900).ToList();
        if (far.Count == 0) far = inner.OrderByDescending(c => Dist(c, bgLocal)).Take(Math.Max(1, inner.Count / 5)).ToList();
        fg = MedianColor(far);
    }

    public static void EraseForeground(Bitmap bmp, Rectangle rect, Color bg, Color fg)
    {
        int w = bmp.Width, h = bmp.Height;
        int x0 = Math.Max(0, rect.X);
        int y0 = Math.Max(0, rect.Y);
        int x1 = Math.Min(w - 1, rect.Right);
        int y1 = Math.Min(h - 1, rect.Bottom);
        int thresh = Math.Max(1600, Dist(fg, bg) / 4);
        for (int y = y0; y <= y1; y++)
        {
            for (int x = x0; x <= x1; x++)
            {
                Color c = bmp.GetPixel(x, y);
                if (Dist(c, fg) <= thresh || Dist(c, bg) > Dist(c, fg))
                {
                    // only replace pixels closer to fg than bg
                    if (Dist(c, fg) < Dist(c, bg) + 400)
                        bmp.SetPixel(x, y, bg);
                }
            }
        }
    }

    static PrivateFontCollection yaheiFonts;

    static Font CreateYaHei(float size, FontStyle style)
    {
        if (yaheiFonts == null)
        {
            yaheiFonts = new PrivateFontCollection();
            yaheiFonts.AddFontFile(@"C:\Windows\Fonts\msyh.ttc");
            try { yaheiFonts.AddFontFile(@"C:\Windows\Fonts\msyhbd.ttc"); } catch { }
        }
        FontFamily family = yaheiFonts.Families[0];
        if (!family.IsStyleAvailable(style))
            style = FontStyle.Regular;
        return new Font(family, size, style, GraphicsUnit.Pixel);
    }

    public static void DrawYaHei(Bitmap bmp, string text, Rectangle rect, Color color, bool bold)
    {
        if (string.IsNullOrWhiteSpace(text)) return;
        text = System.Text.RegularExpressions.Regex.Replace(
            text, @"(?<=[\u4e00-\u9fff])\s+(?=[\u4e00-\u9fff])", "");
        if (text.Length == 0) return;
        using (var g = Graphics.FromImage(bmp))
        {
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
            float size = Math.Max(8f, rect.Height * 0.88f);
            FontStyle style = bold || rect.Height >= 26 ? FontStyle.Bold : FontStyle.Regular;
            using (var font = CreateYaHei(size, style))
            using (var brush = new SolidBrush(color))
            {
                var sf = new StringFormat();
                sf.Alignment = StringAlignment.Center;
                sf.LineAlignment = StringAlignment.Center;
                sf.FormatFlags = StringFormatFlags.NoWrap;
                sf.Trimming = StringTrimming.None;
                SizeF measured = g.MeasureString(text, font, int.MaxValue, sf);
                if (measured.Width > rect.Width * 1.08f && size > 8)
                {
                    float scaled = size * (rect.Width / measured.Width) * 0.98f;
                    using (var font2 = CreateYaHei(Math.Max(8f, scaled), style))
                    {
                        g.DrawString(text, font2, brush, rect, sf);
                        return;
                    }
                }
                g.DrawString(text, font, brush, rect, sf);
            }
        }
    }

    public static string Normalize(string s)
    {
        if (string.IsNullOrEmpty(s)) return "";
        var chars = new List<char>();
        foreach (char c in s.ToLowerInvariant())
        {
            if (char.IsLetterOrDigit(c) || (c >= 0x4e00 && c <= 0x9fff))
                chars.Add(c);
        }
        return new string(chars.ToArray());
    }

    public static double Similarity(string a, string b)
    {
        a = Normalize(a);
        b = Normalize(b);
        if (a.Length == 0 || b.Length == 0) return 0;
        if (a == b) return 1;
        int lcs = Lcs(a, b);
        return (2.0 * lcs) / (a.Length + b.Length);
    }

    static int Lcs(string a, string b)
    {
        int n = a.Length, m = b.Length;
        int[] prev = new int[m + 1];
        int[] cur = new int[m + 1];
        for (int i = 1; i <= n; i++)
        {
            for (int j = 1; j <= m; j++)
            {
                if (a[i - 1] == b[j - 1]) cur[j] = prev[j - 1] + 1;
                else cur[j] = Math.Max(prev[j], cur[j - 1]);
            }
            var tmp = prev; prev = cur; cur = tmp;
            Array.Clear(cur, 0, cur.Length);
        }
        return prev[m];
    }
}
