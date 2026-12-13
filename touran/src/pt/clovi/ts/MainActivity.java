package pt.clovi.ts;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableString;
import android.text.style.RelativeSizeSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Radio screen in the style of recent VW head units. */
public class MainActivity extends Activity {
    static final int CARD = 0xFF16181D, CARD_LINE = 0xFF2B2F38, ACCENT = 0xFFE30613, GREY = 0xFFB9BEC7;

    final Handler h = new Handler(Looper.getMainLooper());
    boolean resumed;
    public static volatile boolean sVisible;
    long lastFull;
    String shownKey = "";

    TextView tvFreq, tvName, tvBand, stBtn, stInd, afChip, taChip, ptyChip, autoChip;
    ImageView nowLogo;
    Dial dial;
    NbView nbPrev, nbNext;
    final View[] cards = new View[6];
    final ImageView[] logos = new ImageView[6];
    final TextView[] cardText = new TextView[6], labels = new TextView[6];
    final View[] lines = new View[6];

    int dp(float v) { return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, getResources().getDisplayMetrics()); }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        Logos.sOnUpdate = new Runnable() { public void run() { shownKey = ""; refresh(); } };
        Radio.sOnConnected = new Runnable() {
            public void run() { h.post(new Runnable() { public void run() { if (resumed) Radio.radioSound(); shownKey = ""; refresh(); } }); }
        };
        setContentView(build());
        Radio.connect(this);
    }

    @Override
    protected void onResume() {
        super.onResume();
        resumed = true;
        sVisible = true;
        Radio.connect(this);
        if (Radio.ok()) Radio.radioSound();
        shownKey = "";
        tick.run();
    }

    @Override
    protected void onPause() {
        resumed = false;
        sVisible = false;
        h.removeCallbacks(tick);
        super.onPause();
    }

    int lastFreq = -2, lastMem = -2, lastBand = -2;
    String lastPs = "";
    long freqChangedAt;

    /** Light check 3x a second: only redraw when something actually changed. */
    final Runnable tick = new Runnable() {
        public void run() {
            h.removeCallbacks(this);
            if (!resumed) return;
            if (Radio.ok()) {
                long now = System.currentTimeMillis();
                int f = Radio.disp(1), m = Radio.disp(3), b = Radio.disp(2);
                String ps = Radio.ps();
                if (ps == null) ps = "";
                if (f != lastFreq || m != lastMem || b != lastBand || !ps.equals(lastPs) || now - lastFull > 2000) {
                    if (f != lastFreq) freqChangedAt = now;
                    lastFreq = f; lastMem = m; lastBand = b; lastPs = ps;
                    lastFull = now;
                    refresh();
                }
            }
            h.postDelayed(this, 300);
        }
    };

    /** After a touch, look again quickly a few times so the screen follows at once. */
    void burst() {
        final long[] at = {120, 350, 700, 1200, 2000};
        for (long d : at) h.postDelayed(new Runnable() { public void run() { lastFull = 0; tick.run(); } }, d);
    }

    // ---------- screen ----------

    TextView text(float sp, int color) {
        TextView t = new TextView(this);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        return t;
    }

    View build() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.BLACK);
        root.setPadding(dp(18), dp(4), dp(18), 0);

        dial = new Dial(this);
        root.addView(dial, new LinearLayout.LayoutParams(-1, 0, 0.55f));

        // header
        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        nbPrev = nb(false);
        header.addView(nbPrev, new LinearLayout.LayoutParams(dp(110), -1));
        LinearLayout centre = new LinearLayout(this);
        centre.setGravity(Gravity.CENTER);
        nowLogo = new ImageView(this);
        nowLogo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        nowLogo.setVisibility(View.GONE);
        LinearLayout.LayoutParams lpl = new LinearLayout.LayoutParams(dp(110), dp(76));
        lpl.rightMargin = dp(20);
        centre.addView(nowLogo, lpl);
        LinearLayout mid = new LinearLayout(this);
        mid.setOrientation(LinearLayout.VERTICAL);
        mid.setGravity(Gravity.CENTER);
        tvFreq = text(44, Color.WHITE);
        tvFreq.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        tvName = text(19, Color.WHITE);
        tvBand = text(13, GREY);
        mid.addView(tvFreq);
        mid.addView(tvName);
        mid.addView(tvBand);
        centre.addView(mid, new LinearLayout.LayoutParams(-2, -1));
        centre.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) { editName(); return true; }
        });
        header.addView(centre, new LinearLayout.LayoutParams(0, -1, 1f));
        nbNext = nb(true);
        header.addView(nbNext, new LinearLayout.LayoutParams(dp(110), -1));
        root.addView(header, new LinearLayout.LayoutParams(-1, 0, 1.15f));

        // presets
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        for (int i = 0; i < 6; i++) row.addView(tile(i), new LinearLayout.LayoutParams(0, -2, 1f));
        root.addView(row, new LinearLayout.LayoutParams(-1, 0, 1.6f));

        View line = new View(this);
        line.setBackgroundColor(ACCENT);
        root.addView(line, new LinearLayout.LayoutParams(-1, dp(2)));

        // bottom buttons, same functions as the original radio screen
        LinearLayout bar = new LinearLayout(this);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        addBtn(bar, "VOL", new Runnable() { public void run() { Radio.volume(); } });
        stBtn = addBtn(bar, "ST", new Runnable() { public void run() { Radio.stereo(); } });
        addBtn(bar, "FM", new Runnable() { public void run() { Radio.fm(); } });
        addBtn(bar, "AM", new Runnable() { public void run() { Radio.am(); } });
        addBtn(bar, "BAND", new Runnable() { public void run() { Radio.nextBand(); } });
        addBtn(bar, "FREQ", new Runnable() { public void run() { enterFreq(); } });
        addBtn(bar, "AUTO", new Runnable() { public void run() { Radio.scan(); } });
        addBtn(bar, "EQ", new Runnable() { public void run() { Radio.eq(); } });
        View off = new PowerIcon(this);
        off.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { Radio.off(); finish(); } });
        bar.addView(off, new LinearLayout.LayoutParams(0, -1, 1f));
        root.addView(bar, new LinearLayout.LayoutParams(-1, dp(56)));

        // small row on top: RDS options + auto-open switch
        LinearLayout chips = new LinearLayout(this);
        chips.setGravity(Gravity.CENTER_VERTICAL);
        afChip = chip(chips, "AF", new Runnable() { public void run() { Radio.af(); } });
        taChip = chip(chips, "TA", new Runnable() { public void run() { Radio.ta(); } });
        ptyChip = chip(chips, "PTY", new Runnable() { public void run() { choosePty(); } });
        stInd = text(13, GREY);
        stInd.setText("ST");
        chips.addView(stInd, new LinearLayout.LayoutParams(dp(50), -1));
        chips.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1f));
        autoChip = chip(chips, "", new Runnable() { public void run() {
            android.content.SharedPreferences p = getSharedPreferences("clovi_auto", 0);
            p.edit().putBoolean("on", !p.getBoolean("on", true)).apply();
            showChips();
        } });
        root.addView(chips, 0, new LinearLayout.LayoutParams(-1, dp(34)));
        showChips();
        return root;
    }

    TextView addBtn(LinearLayout bar, String label, Runnable action) {
        TextView t = (TextView) button(label, action);
        bar.addView(t, new LinearLayout.LayoutParams(0, -1, 1f));
        return t;
    }

    TextView chip(LinearLayout row, String label, final Runnable action) {
        TextView t = text(13, Color.WHITE);
        t.setText(label);
        t.setPadding(dp(14), 0, dp(14), 0);
        t.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { action.run(); shownKey = ""; burst(); } });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, dp(26));
        lp.rightMargin = dp(8);
        row.addView(t, lp);
        return t;
    }

    void paintChip(TextView t, boolean on, boolean visible) {
        t.setVisibility(visible ? View.VISIBLE : View.INVISIBLE);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(dp(4));
        g.setColor(on ? ACCENT : CARD);
        g.setStroke(dp(1), on ? ACCENT : CARD_LINE);
        t.setBackgroundDrawable(g);
        t.setTextColor(on ? Color.WHITE : GREY);
    }

    void showChips() {
        int f = Radio.ok() ? Radio.flags() : 0;
        boolean rds = Radio.ok() && Radio.rdsOn();
        paintChip(afChip, (f & 32) != 0, rds);
        paintChip(taChip, (f & 64) != 0, rds);
        paintChip(ptyChip, false, rds);
        stInd.setTextColor((f & 1) != 0 ? Color.WHITE : 0xFF4B5060);
        stBtn.setTextColor((f & 2) != 0 ? Color.WHITE : GREY);
        stBtn.setText((f & 2) != 0 ? "ST" : "MONO");
        boolean on = getSharedPreferences("clovi_auto", 0).getBoolean("on", true);
        autoChip.setText(on ? "ABRIR AO LIGAR \u2713" : "ABRIR AO LIGAR \u2717");
        paintChip(autoChip, on, true);
    }

    void enterFreq() {
        if (!Radio.ok()) return;
        final boolean am = Radio.isAm();
        final EditText et = new EditText(this);
        et.setSingleLine(true);
        et.setInputType(android.text.InputType.TYPE_CLASS_NUMBER | android.text.InputType.TYPE_NUMBER_FLAG_DECIMAL);
        et.setHint(am ? "ex.: 1035" : "ex.: 104.6");
        new AlertDialog.Builder(this)
            .setTitle(am ? "Frequência (kHz)" : "Frequência (MHz)")
            .setView(et)
            .setPositiveButton("Sintonizar", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) {
                    try {
                        double v = Double.parseDouble(et.getText().toString().replace(',', '.'));
                        int raw = am ? (int) Math.round(v) : (int) Math.round(v * 100);
                        if (am ? (raw >= 500 && raw <= 1800) : (raw >= 6400 && raw <= 10800)) Radio.tuneTo(raw);
                    } catch (Throwable ignored) { }
                    burst();
                }
            })
            .setNegativeButton("Cancelar", null)
            .show();
    }

    void choosePty() {
        if (!Radio.ok()) return;
        String[] items = new String[30];
        for (int i = 0; i < 30; i++) items[i] = Radio.ptyName(i);
        new AlertDialog.Builder(this)
            .setTitle("Tipo de programa (PTY)")
            .setItems(items, new DialogInterface.OnClickListener() { public void onClick(DialogInterface d, int w) { Radio.pty(w); } })
            .show();
    }

    NbView nb(final boolean up) {
        return new NbView(this, up,
            new Runnable() { public void run() { Radio.seek(up); burst(); } },
            new NbView.Tuner() { public void tune(int raw) { Radio.tuneTo(raw); burst(); } });
    }

    void updateNeighbours(int cur, boolean am, String[] pf, String[] pn) {
        java.util.TreeMap<Integer, String> known = null;
        if (!am) {
            known = new java.util.TreeMap<>(Stations.BY_FREQ);
            known.putAll(Names.known());
            for (int i = 0; i < 6; i++) {
                if (pf[i] == null || pn[i] == null) continue;
                try { known.put((int) Math.round(Double.parseDouble(pf[i]) * 100), pn[i]); } catch (Throwable ignored) { }
            }
        }
        nbPrev.update(am ? -1 : cur, known);
        nbNext.update(am ? -1 : cur, known);
    }

    View arrow(String s, final boolean up) {
        TextView t = text(60, Color.WHITE);
        t.setText(s);
        t.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        t.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { Radio.seek(up); burst(); } });
        t.setOnLongClickListener(new View.OnLongClickListener() { public boolean onLongClick(View v) { Radio.step(up); burst(); return true; } });
        return t;
    }

    View button(String label, final Runnable action) {
        TextView t = text(17, Color.WHITE);
        t.setText(label);
        t.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { action.run(); burst(); } });
        return t;
    }

    View tile(final int i) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(dp(5), 0, dp(5), 0);
        Square card = new Square(this);
        ImageView logo = new ImageView(this);
        logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        card.addView(logo, new FrameLayout.LayoutParams(-1, -1));
        TextView ct = text(20, Color.WHITE);
        ct.setSingleLine(false);
        ct.setMaxLines(2);
        card.addView(ct, new FrameLayout.LayoutParams(-1, -1));
        box.addView(card, new LinearLayout.LayoutParams(-1, -2));
        View line = new View(this);
        box.addView(line, new LinearLayout.LayoutParams(-1, dp(3)));
        TextView label = text(15, Color.WHITE);
        label.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(5);
        box.addView(label, lp);
        cards[i] = card; logos[i] = logo; cardText[i] = ct; labels[i] = label; lines[i] = line;
        box.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { Radio.preset(i); burst(); } });
        box.setOnLongClickListener(new View.OnLongClickListener() { public boolean onLongClick(View v) { Radio.save(i); shownKey = ""; burst(); return true; } });
        return box;
    }

    // ---------- data ----------

    void refresh() {
        if (!Radio.ok() || tvFreq == null) return;
        String cur = Radio.freq();
        String ps = Radio.ps();
        int mem = Radio.mem();
        boolean am = Radio.isAm();
        String[] pf = new String[6], pn = new String[6];
        StringBuilder key = new StringBuilder().append(cur).append('|').append(ps).append('|').append(mem).append('|').append(Radio.band());
        for (int i = 0; i < 6; i++) {
            pf[i] = Radio.presetFreq(i);
            pn[i] = Radio.nameFor(pf[i], Radio.presetName(i));
            key.append('|').append(pf[i]).append(pn[i]);
        }
        // right after a change the radio may still report the previous station's RDS name
        long since = System.currentTimeMillis() - freqChangedAt;
        if (since < 1500) ps = null;
        if (cur != null && ps != null && since > 3000) Names.learn(cur, ps);
        key.append('|').append(Radio.flags());
        showChips();
        if (key.toString().equals(shownKey)) return;
        shownKey = key.toString();

        if (cur != null) {
            SpannableString s = new SpannableString(cur + (am ? " kHz" : " MHz"));
            s.setSpan(new RelativeSizeSpan(0.4f), cur.length(), s.length(), 33);
            tvFreq.setText(s);
        }
        String name = cur == null ? null : Radio.nameFor(cur, ps);
        if (name == null && mem >= 1 && mem <= 6) name = pn[mem - 1];
        tvName.setText(name == null ? "" : name);
        int band = Radio.band();
        tvBand.setText(am ? "AM" + (band - 3) : "FM" + (band + 1));
        Bitmap now = name == null ? null : Logos.forName(name);
        nowLogo.setVisibility(now != null ? View.VISIBLE : View.GONE);
        if (now != null) nowLogo.setImageBitmap(now);
        dial.set(Radio.disp(1), am);
        updateNeighbours(Radio.disp(1), am, pf, pn);
        RadioWidget.save(this, cur, name);

        for (int i = 0; i < 6; i++) {
            boolean sel = mem == i + 1;
            Bitmap b = pn[i] == null ? null : Logos.forName(pn[i]);
            String t = pn[i] != null ? pn[i] : (pf[i] != null ? pf[i] : "");
            if (b != null) {
                boolean fill = Logos.opaque(b);
                logos[i].setScaleType(fill ? ImageView.ScaleType.CENTER_CROP : ImageView.ScaleType.FIT_CENTER);
                int pad = fill ? dp(3) : dp(12);
                cards[i].setPadding(pad, pad, pad, pad);
                logos[i].setImageBitmap(b);
                logos[i].setVisibility(View.VISIBLE);
                cardText[i].setVisibility(View.GONE);
            } else {
                logos[i].setVisibility(View.GONE);
                cards[i].setPadding(dp(6), dp(6), dp(6), dp(6));
                cardText[i].setVisibility(View.VISIBLE);
                cardText[i].setSingleLine(!t.trim().contains(" "));
                cardText[i].setTextSize(TypedValue.COMPLEX_UNIT_SP, t.length() <= 5 ? 21 : t.length() <= 8 ? 16 : 13);
                cardText[i].setText(t);
            }
            labels[i].setText(t);
            labels[i].setTextColor(sel ? Color.WHITE : GREY);
            GradientDrawable g = new GradientDrawable();
            g.setColor(CARD);
            g.setCornerRadius(dp(6));
            g.setStroke(dp(sel ? 3 : 1), sel ? Color.WHITE : CARD_LINE);
            cards[i].setBackgroundDrawable(g);
            lines[i].setBackgroundColor(sel ? ACCENT : 0);
            cards[i].setScaleX(sel ? 1.06f : 1f);
            cards[i].setScaleY(sel ? 1.06f : 1f);
        }
    }

    void editName() {
        final String cur = Radio.ok() ? Radio.freq() : null;
        if (cur == null) return;
        final EditText et = new EditText(this);
        et.setSingleLine(true);
        String m = Names.manual(cur);
        if (m != null) { et.setText(m); et.setSelection(m.length()); }
        et.setHint("Nome da estação (vazio = RDS)");
        new AlertDialog.Builder(this)
            .setTitle("Nome para " + cur)
            .setView(et)
            .setPositiveButton("Guardar", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) { Names.setManual(cur, et.getText().toString()); shownKey = ""; refresh(); }
            })
            .setNegativeButton("Cancelar", null)
            .show();
    }

    /** Always as tall as it is wide. */
    static class Square extends FrameLayout {
        Square(Context c) { super(c); }
        @Override protected void onMeasure(int w, int h) { super.onMeasure(w, w); }
    }

    /** Small frequency scale with a red marker. */
    /** Power symbol drawn by hand (the radio's font has no power character). */
    class PowerIcon extends View {
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        PowerIcon(Context c) {
            super(c);
            p.setColor(0xFFFF7A1A);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeWidth(dp(2.5f));
        }
        @Override protected void onDraw(Canvas c) {
            float cx = getWidth() / 2f, cy = getHeight() / 2f, r = dp(11);
            c.drawArc(new android.graphics.RectF(cx - r, cy - r, cx + r, cy + r), -60, 300, false, p);
            c.drawLine(cx, cy - r - dp(2), cx, cy - dp(1), p);
        }
    }

    /** Frequency scale with a red marker; tap or drag it to tune, like the original ruler. */
    class Dial extends View {
        final Paint tick = new Paint(Paint.ANTI_ALIAS_FLAG), num = new Paint(Paint.ANTI_ALIAS_FLAG), mark = new Paint(Paint.ANTI_ALIAS_FLAG), tip = new Paint(Paint.ANTI_ALIAS_FLAG);
        int raw; boolean am;
        int dragStep = -1;
        Dial(Context c) {
            super(c);
            tick.setColor(0xFF6B7280); tick.setStrokeWidth(2);
            num.setColor(0xFFB9BEC7); num.setTextAlign(Paint.Align.CENTER);
            mark.setColor(ACCENT); mark.setStrokeWidth(5);
            tip.setColor(Color.WHITE); tip.setTextAlign(Paint.Align.CENTER);
        }
        void set(int r, boolean a) { if (r != raw || a != am) { raw = r; am = a; invalidate(); } }
        float min() { int f = Radio.ok() ? Radio.stepFreq(0) : -1; return f > 0 ? f : (am ? 522 : 8750); }
        float max() { int n = Radio.ok() ? Radio.steps() : 0; int f = n > 1 ? Radio.stepFreq(n - 1) : -1; return f > 0 ? f : (am ? 1620 : 10800); }
        int stepAt(float x) {
            int n = Radio.steps();
            if (n < 2) return -1;
            float t = Math.max(0, Math.min(1, (x - 10) / (getWidth() - 20f)));
            return Math.round(t * (n - 1));
        }
        @Override public boolean onTouchEvent(android.view.MotionEvent e) {
            if (!Radio.ok()) return false;
            switch (e.getActionMasked()) {
                case android.view.MotionEvent.ACTION_DOWN:
                case android.view.MotionEvent.ACTION_MOVE:
                    getParent().requestDisallowInterceptTouchEvent(true);
                    dragStep = stepAt(e.getX());
                    invalidate();
                    return true;
                case android.view.MotionEvent.ACTION_UP:
                    int st = stepAt(e.getX());
                    dragStep = -1;
                    if (st >= 0) { Radio.tuneStep(st); burst(); }
                    invalidate();
                    return true;
                case android.view.MotionEvent.ACTION_CANCEL:
                    dragStep = -1;
                    invalidate();
                    return true;
            }
            return false;
        }
        @Override protected void onDraw(Canvas c) {
            int w = getWidth(), hh = getHeight();
            float min = min(), max = max();
            if (max <= min) max = min + 1;
            num.setTextSize(hh * 0.28f);
            tip.setTextSize(hh * 0.34f);
            int n = 82;
            for (int i = 0; i <= n; i++) {
                float x = 10 + (w - 20) * i / (float) n;
                float len = i % 10 == 0 ? hh * 0.45f : hh * 0.25f;
                c.drawLine(x, hh * 0.08f, x, hh * 0.08f + len, tick);
                if (i % 20 == 0) {
                    float f = min + (max - min) * i / n;
                    c.drawText(am ? String.valueOf((int) f) : String.format(java.util.Locale.ROOT, "%.1f", f / 100f), x, hh * 0.95f, num);
                }
            }
            int shown = raw;
            if (dragStep >= 0) { int f = Radio.stepFreq(dragStep); if (f > 0) shown = f; }
            if (shown > 0) {
                float x = 10 + (w - 20) * Math.max(0, Math.min(1, (shown - min) / (max - min)));
                c.drawLine(x, 0, x, hh * 0.65f, mark);
                if (dragStep >= 0) {
                    String t = am ? String.valueOf(shown) : String.format(java.util.Locale.ROOT, "%.1f", shown / 100f);
                    c.drawText(t, Math.max(40, Math.min(w - 40, x)), hh * 0.95f, tip);
                }
            }
        }
    }
}
