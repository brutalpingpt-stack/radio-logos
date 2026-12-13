package pt.clovi;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.SpannableString;
import android.text.style.RelativeSizeSpan;
import android.text.style.StyleSpan;
import android.view.View;
import java.lang.reflect.Method;

public class Names {
    private static SharedPreferences sPrefs;
    static final int[] CELL_IDS = {0x7f07003c, 0x7f07003d, 0x7f07003e, 0x7f07003f, 0x7f070040, 0x7f070041};

    static Context app() {
        try {
            return (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        } catch (Throwable t) { return null; }
    }

    static SharedPreferences prefs() {
        if (sPrefs == null) {
            Context c = app();
            if (c != null) sPrefs = c.getSharedPreferences("clovi_names", 0);
        }
        return sPrefs;
    }

    public static String clean(String s) {
        if (s == null) return "";
        return s.replaceAll("[\\x00-\\x1F]", " ").trim();
    }

    public static void learn(int freq, String ps) {
        try {
            ps = clean(ps);
            int len = ps.length();
            if (len < 3 || ps.contains("  ") || freq <= 0) return;
            SharedPreferences p = prefs();
            if (p == null) return;
            String f = String.valueOf(freq);
            if (p.getBoolean("L_" + f, false)) return;
            String ck = "c_" + f + "_" + ps;
            int cnt = p.getInt(ck, 0) + 1;
            int score = cnt * len;
            int best = p.getInt("bc_" + f, 0);
            SharedPreferences.Editor e = p.edit();
            e.putInt(ck, cnt);
            if (score > best) {
                e.putInt("bc_" + f, score);
                e.putString("b_" + f, ps);
            }
            e.apply();
        } catch (Throwable ignored) { }
    }

    public static String get(String key) {
        try {
            SharedPreferences p = prefs();
            if (p == null) return null;
            String n = p.getString("b_" + key, null);
            // RDS names are 8 letters at most; show the full name of known stations
            if (n != null && !p.getBoolean("L_" + key, false)) n = Logos.display(n);
            if (n == null || n.length() == 0) n = Stations.name(key);   // no RDS name: use the frequency list
            return n;
        } catch (Throwable t) { return null; }
    }

    public static void setManual(String key, String name) {
        try {
            name = clean(name);
            SharedPreferences p = prefs();
            if (p == null) return;
            SharedPreferences.Editor e = p.edit();
            if (name.length() == 0) {
                e.remove("b_" + key).remove("L_" + key).remove("bc_" + key);
            } else {
                e.putString("b_" + key, name).putBoolean("L_" + key, true);
            }
            e.commit();
        } catch (Throwable ignored) { }
    }

    public static CharSequence label(String freqText) {
        if (freqText == null) return null;
        try {
            String name = get(freqText.replace(".", ""));
            if (name == null || name.length() == 0) return freqText;
            String all = name + "\n" + freqText;
            SpannableString s = new SpannableString(all);
            s.setSpan(new StyleSpan(1), 0, name.length(), 33);
            s.setSpan(new RelativeSizeSpan(0.6f), name.length() + 1, all.length(), 33);
            return s;
        } catch (Throwable t) { return freqText; }
    }

    /** Re-applies the text of the six preset cells (after a rename or a logo download). */
    public static void refreshAll(View any) {
        try {
            View root = any.getRootView();
            for (int id : CELL_IDS) {
                View v = root.findViewById(id);
                if (v == null) continue;
                Method g = v.getClass().getMethod("getFreqText");
                Method s = v.getClass().getMethod("setFreqText", String.class);
                Object t = g.invoke(v);
                if (t != null) s.invoke(v, t);
            }
            Vw.refresh();
        } catch (Throwable ignored) { }
    }

    /** Every frequency (x100) with a name typed or seen on RDS. */
    public static java.util.TreeMap<Integer, String> known() {
        java.util.TreeMap<Integer, String> m = new java.util.TreeMap<>();
        try {
            SharedPreferences p = prefs();
            if (p == null) return m;
            for (java.util.Map.Entry<String, ?> e : p.getAll().entrySet()) {
                String k = e.getKey();
                if (!k.startsWith("b_") || !(e.getValue() instanceof String)) continue;
                String key = k.substring(2);
                int f = Integer.parseInt(key);
                if (f < 2000) f *= 10;
                String n = get(key);
                if (n != null && n.length() > 0) m.put(f, n);
            }
        } catch (Throwable ignored) { }
        return m;
    }
}
