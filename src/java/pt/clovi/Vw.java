package pt.clovi;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;

/**
 * New screen in the style of recent VW head units: black background, a small
 * tuning strip on top, the frequency between two arrows, and the six presets
 * as square logo tiles. Every button just presses the matching (hidden)
 * button of the original radio screen, so tuning keeps working exactly as before.
 */
public class Vw {
    static final int BLACK = 0xFF000000;
    static final int CARD = 0xFF16181D;
    static final int CARD_LINE = 0xFF2B2F38;
    static final int ACCENT = 0xFFE30613;   // red line, like the VW screens
    static final int GREY = 0xFFB9BEC7;

    static WeakReference<View> sRoot = new WeakReference<>(null);
    static NbView sNbPrev, sNbNext;
    static TextView sFreq, sName, sBand;
    static ImageView sNowLogo;
    static final View[] sCards = new View[6];
    static final ImageView[] sLogos = new ImageView[6];
    static final TextView[] sCardText = new TextView[6];
    static final TextView[] sLabels = new TextView[6];
    static final View[] sLines = new View[6];

    static int dp(Context c, float v) {
        return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, c.getResources().getDisplayMetrics());
    }

    static View find(View root, String name, int fallback) {
        return root.findViewById(Ui.rid(root, name, fallback));
    }

    static View cell(View root, int i) {
        return root.findViewById(Names.CELL_IDS[i]);
    }

    public static void install(Activity a) {
        try {
            final View root = a.getWindow().getDecorView();
            if (sRoot.get() == root) { refresh(); return; }
            View bgV = find(root, "layoutBg", Ui.ID_LAYOUT_BG);
            if (!(bgV instanceof LinearLayout)) return;
            LinearLayout bg = (LinearLayout) bgV;
            View up = find(root, "up_layout", Ui.ID_UP);
            View stores = find(root, "stores", 0x7f070039);
            if (up == null || stores == null) return;
            sRoot = new WeakReference<>(root);

            bg.setBackgroundColor(BLACK);
            int index = bg.indexOfChild(up);
            up.setVisibility(View.GONE);
            stores.setVisibility(View.GONE);
            View rule = find(root, "freqrule_bg", Ui.ID_RULE_BG);
            if (rule != null) rule.setAlpha(0.9f);
            View bottom = find(root, "include1", Ui.ID_BOTTOM);
            if (bottom != null) {
                bottom.setBackgroundColor(BLACK);
                Ui.watch(bottom);
            }
            final Activity act = a;
            View bandBtn = find(root, "btn_band", 0x7f070007);
            if (bandBtn != null) {
                bandBtn.setOnTouchListener(null);
                bandBtn.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) { Ui.band(act); }
                });
            }

            Context c = a;
            LinearLayout main = new LinearLayout(c);
            main.setOrientation(LinearLayout.VERTICAL);
            main.setPadding(dp(c, 24), 0, dp(c, 24), 0);

            // Header: < frequency / station name >
            LinearLayout header = new LinearLayout(c);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            final View prev = find(root, "btn_prev", Ui.ID_PREV);
            final View next = find(root, "btn_next", 0x7f070009);
            sNbPrev = nb(c, false, prev);
            header.addView(sNbPrev, new LinearLayout.LayoutParams(dp(c, 110), ViewGroup.LayoutParams.MATCH_PARENT));
            LinearLayout mid = new LinearLayout(c);
            mid.setOrientation(LinearLayout.VERTICAL);
            mid.setGravity(Gravity.CENTER);
            sFreq = text(c, 46, 0xFFFFFFFF);
            sFreq.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
            sName = text(c, 20, 0xFFFFFFFF);
            sBand = text(c, 13, GREY);
            mid.addView(sFreq);
            mid.addView(sName);
            mid.addView(sBand);
            try {
                Object edit = Class.forName("android.car.app.radio.CloviEdit").newInstance();
                mid.setOnLongClickListener((View.OnLongClickListener) edit);
            } catch (Throwable ignored) { }
            // Logo of the station playing now (also for stations not saved in a preset)
            LinearLayout centre = new LinearLayout(c);
            centre.setOrientation(LinearLayout.HORIZONTAL);
            centre.setGravity(Gravity.CENTER);
            sNowLogo = new ImageView(c);
            sNowLogo.setScaleType(ImageView.ScaleType.FIT_CENTER);
            sNowLogo.setVisibility(View.GONE);
            LinearLayout.LayoutParams lpl = new LinearLayout.LayoutParams(dp(c, 120), dp(c, 84));
            lpl.rightMargin = dp(c, 22);
            centre.addView(sNowLogo, lpl);
            centre.addView(mid, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));
            header.addView(centre, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
            sNbNext = nb(c, true, next);
            header.addView(sNbNext, new LinearLayout.LayoutParams(dp(c, 110), ViewGroup.LayoutParams.MATCH_PARENT));
            main.addView(header, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.1f));

            // Preset tiles
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            for (int i = 0; i < 6; i++) {
                row.addView(tile(c, root, i), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            }
            main.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1.6f));

            // thin red line above the bottom buttons
            View line = new View(c);
            line.setBackgroundColor(ACCENT);
            main.addView(line, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(c, 2)));

            bg.addView(main, index, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 4.2f));
            refresh();
        } catch (Throwable ignored) { }
    }

    static TextView text(Context c, float sp, int color) {
        TextView t = new TextView(c);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        return t;
    }

    static NbView nb(Context c, boolean up, final View target) {
        return new NbView(c, up,
            new Runnable() { public void run() { Ui.touched(); if (target != null) target.performClick(); } },
            new NbView.Tuner() { public void tune(int raw) {
                Ui.touched();
                try {
                    Class<?> k = Class.forName("android.car.app.radio.manager.RadioManager");
                    Object rm = k.getMethod("getInstance").invoke(null);
                    k.getMethod("setRadioFreq", int.class).invoke(rm, raw);
                } catch (Throwable t) { if (target != null) target.performClick(); }
            } });
    }

    static int raw(String f) {
        try { return f == null || !f.contains(".") ? -1 : (int) Math.round(Double.parseDouble(f) * 100); } catch (Throwable t) { return -1; }
    }

    static View arrow(Context c, String s, final View target) {
        TextView t = text(c, 64, 0xFFFFFFFF);
        t.setText(s);
        t.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        t.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { Ui.touched(); if (target != null) target.performClick(); }
        });
        t.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) { Ui.touched(); return target != null && target.performLongClick(); }
        });
        return t;
    }

    static View tile(final Context c, final View root, final int i) {
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(dp(c, 5), 0, dp(c, 5), 0);

        Square card = new Square(c);
        card.setPadding(dp(c, 8), dp(c, 8), dp(c, 8), dp(c, 8));
        ImageView logo = new ImageView(c);
        logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        card.addView(logo, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        TextView ct = text(c, 22, 0xFFFFFFFF);
        ct.setSingleLine(false);
        ct.setMaxLines(2);
        card.addView(ct, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        box.addView(card, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        View line = new View(c);
        box.addView(line, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(c, 3)));
        TextView label = text(c, 16, 0xFFFFFFFF);
        label.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(c, 6);
        box.addView(label, lp);

        sCards[i] = card;
        sLogos[i] = logo;
        sCardText[i] = ct;
        sLabels[i] = label;
        sLines[i] = line;

        box.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                Ui.touched();
                View cell = cell(root, i);
                if (cell != null) cell.performClick();
            }
        });
        box.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) {
                Ui.touched();
                View cell = cell(root, i);
                if (cell == null) return false;
                View btn = button(cell);
                return btn != null ? btn.performLongClick() : cell.performLongClick();
            }
        });
        return box;
    }

    static View button(View cell) {
        if (cell instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) cell;
            for (int k = 0; k < g.getChildCount(); k++) if (g.getChildAt(k) instanceof ImageButton) return g.getChildAt(k);
        }
        return null;
    }

    static String freqOf(View cell) {
        try {
            Method m = cell.getClass().getMethod("getFreqText");
            Object o = m.invoke(cell);
            return o == null ? null : o.toString();
        } catch (Throwable t) { return null; }
    }

    public static void refresh() {
        try {
            View root = sRoot.get();
            if (root == null || sFreq == null) return;
            Context c = root.getContext();
            String cur = Ui.sMainFreq;
            boolean fm = cur != null && cur.contains(".");
            if (cur != null) {
                android.text.SpannableString s = new android.text.SpannableString(cur + (fm ? " MHz" : " kHz"));
                s.setSpan(new android.text.style.RelativeSizeSpan(0.4f), cur.length(), s.length(), 33);
                sFreq.setText(s);
            }
            String name = cur == null ? null : Names.get(cur.replace(".", ""));
            if (name == null) {
                View ps = find(root, "rds_ps_name", Ui.ID_PS);
                if (ps instanceof TextView) {
                    String p = Names.clean(String.valueOf(((TextView) ps).getText()));
                    if (!p.equals("PS_NAME")) name = p;
                }
            }
            sName.setText(name == null ? "" : name);
            Bitmap now = name == null ? null : Logos.forName(name);
            if (now != null) {
                sNowLogo.setImageBitmap(now);
                sNowLogo.setVisibility(View.VISIBLE);
            } else {
                sNowLogo.setVisibility(View.GONE);
            }
            RadioWidget.save(cur, name);
            View band = find(root, "imgBandType", Ui.ID_BAND);
            sBand.setText(band instanceof TextView ? ((TextView) band).getText() : "");

            for (int i = 0; i < 6; i++) {
                View cell = cell(root, i);
                String f = cell == null ? null : freqOf(cell);
                String n = f == null ? null : Names.get(f.replace(".", ""));
                Bitmap b = n == null ? null : Logos.forName(n);
                boolean sel = f != null && f.equals(cur);
                if (b != null) {
                    boolean fill = Logos.opaque(b);
                    sLogos[i].setScaleType(fill ? ImageView.ScaleType.CENTER_CROP : ImageView.ScaleType.FIT_CENTER);
                    int pad = fill ? dp(c, 3) : dp(c, 12);
                    sCards[i].setPadding(pad, pad, pad, pad);
                    sLogos[i].setImageBitmap(b);
                    sLogos[i].setVisibility(View.VISIBLE);
                    sCardText[i].setVisibility(View.GONE);
                } else {
                    sLogos[i].setVisibility(View.GONE);
                    sCards[i].setPadding(dp(c, 8), dp(c, 8), dp(c, 8), dp(c, 8));
                    sCardText[i].setVisibility(View.VISIBLE);
                    String t = n != null ? n : (f != null ? f : "");
                    sCardText[i].setText(t);
                    boolean oneWord = !t.trim().contains(" ");
                    sCardText[i].setSingleLine(oneWord);
                    sCardText[i].setTextSize(TypedValue.COMPLEX_UNIT_SP, t.length() <= 5 ? 22 : t.length() <= 8 ? 16 : 13);
                }
                sLabels[i].setText(n != null ? n : (f != null ? f : ""));
                sLabels[i].setTextColor(sel ? 0xFFFFFFFF : GREY);
                GradientDrawable g = new GradientDrawable();
                g.setColor(CARD);
                g.setCornerRadius(dp(c, 6));
                g.setStroke(dp(c, sel ? 3 : 1), sel ? 0xFFFFFFFF : CARD_LINE);
                sCards[i].setBackgroundDrawable(g);
                sLines[i].setBackgroundColor(sel ? ACCENT : 0x00000000);
                sCards[i].setScaleX(sel ? 1.06f : 1f);
                sCards[i].setScaleY(sel ? 1.06f : 1f);
            }
            // previous / next known station on each side of the frequency
            if (sNbPrev != null) {
                java.util.TreeMap<Integer, String> known = null;
                if (fm) {
                    known = new java.util.TreeMap<>(Stations.BY_FREQ);
                    known.putAll(Names.known());
                }
                sNbPrev.update(fm ? raw(cur) : -1, known);
                sNbNext.update(fm ? raw(cur) : -1, known);
            }
        } catch (Throwable ignored) { }
    }

    /** A FrameLayout that is always as tall as it is wide. */
    public static class Square extends FrameLayout {
        public Square(Context c) { super(c); }
        @Override
        protected void onMeasure(int w, int h) {
            super.onMeasure(w, w);
        }
    }
}
