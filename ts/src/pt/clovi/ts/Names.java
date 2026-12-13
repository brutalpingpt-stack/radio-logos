package pt.clovi.ts;

import android.content.Context;
import android.content.SharedPreferences;

/** Names typed by the user for a frequency (they win over the radio's RDS name). */
public class Names {
    static SharedPreferences sPrefs;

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

    static String key(String freq) { return freq == null ? "" : freq.replace(".", "").replace(",", ""); }

    public static String manual(String freq) {
        SharedPreferences p = prefs();
        return p == null ? null : p.getString("m_" + key(freq), null);
    }

    public static void setManual(String freq, String name) {
        SharedPreferences p = prefs();
        if (p == null) return;
        name = clean(name);
        if (name.length() == 0) p.edit().remove("m_" + key(freq)).apply();
        else p.edit().putString("m_" + key(freq), name).apply();
    }

    /** Remember the last RDS name seen on a frequency, for stations not in a preset. */
    public static void learn(String freq, String ps) {
        ps = clean(ps);
        if (ps.length() < 2 || ps.contains("  ")) return;
        SharedPreferences p = prefs();
        if (p != null) p.edit().putString("r_" + key(freq), ps).apply();
    }

    public static String learned(String freq) {
        SharedPreferences p = prefs();
        return p == null ? null : p.getString("r_" + key(freq), null);
    }

    /** Every frequency (x100) with a name typed or seen on RDS. */
    public static java.util.TreeMap<Integer, String> known() {
        java.util.TreeMap<Integer, String> m = new java.util.TreeMap<>();
        SharedPreferences p = prefs();
        if (p == null) return m;
        try {
            for (java.util.Map.Entry<String, ?> e : p.getAll().entrySet()) {
                String k = e.getKey();
                if (!(k.startsWith("r_") || k.startsWith("m_")) || !(e.getValue() instanceof String)) continue;
                int f = Integer.parseInt(k.substring(2));
                if (f < 2000) f *= 10;
                String n = (String) e.getValue();
                if (k.startsWith("m_") || !m.containsKey(f)) m.put(f, k.startsWith("m_") ? n : Logos.display(n));
            }
        } catch (Throwable ignored) { }
        return m;
    }
}
