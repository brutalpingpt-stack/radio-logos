package pt.clovi.ts;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.Normalizer;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;

/** Maps a station name (RDS or typed by the user) to a logo. */
public class Logos {
    // {match type, text, logo key}; "=" exact, "^" starts with, "~" contains. Checked in order.
    static final String[][] RULES = {
        // Portugal
        {"~", "superfm", "pt_superfm"}, {"~", "antena1", "pt_antena1"}, {"~", "antena2", "pt_antena2"}, {"~", "antena3", "pt_antena3"},
        {"=", "a1", "pt_antena1"}, {"=", "a2", "pt_antena2"}, {"=", "a3", "pt_antena3"},
        {"^", "rfm", "pt_rfm"}, {"~", "radiorfm", "pt_rfm"}, {"~", "comercial", "pt_comercial"}, {"~", "m80", "pt_m80"},
        {"~", "cidade", "pt_cidade"}, {"=", "cdd", "pt_cidade"}, {"=", "cddfm", "pt_cidade"},
        {"~", "renascen", "pt_renascenca"}, {"=", "rr", "pt_renascenca"},
        {"~", "megahits", "pt_megahits"}, {"^", "mega", "pt_megahits"},
        {"~", "tsf", "pt_tsf"}, {"~", "smooth", "pt_smooth"}, {"~", "observador", "pt_observador"},
        {"~", "oxigen", "pt_oxigenio"}, {"~", "batida", "pt_batida"},
        {"~", "nove3cinco", "pt_nove3cinco"}, {"~", "935", "pt_nove3cinco"}, {"~", "amalia", "pt_amalia"},
        {"~", "noar", "pt_noar"}, {"=", "rqc", "pt_quintadoconde"}, {"~", "quintadoconde", "pt_quintadoconde"},
        {"~", "cascais", "pt_cascais"}, {"~", "1054", "pt_cascais"},
        {"~", "afric", "pt_rdpafrica"}, {"~", "cmradio", "pt_cmradio"}, {"~", "correio", "pt_cmradio"}, {"=", "cmr", "pt_cmradio"},
        {"~", "sesimbra", "pt_sesimbra"}, {"~", "leziria", "pt_leziria"}, {"=", "rds", "pt_rds"}, {"~", "popular", "pt_popular"}, {"~", "capsao", "pt_capsao"}, {"^", "rdsradio", "pt_rds"}, {"=", "radiords", "pt_rds"}, {"^", "radar", "pt_radar"}, {"~", "maria", "pt_radiomaria"}, {"=", "rm", "pt_radiomaria"},

        // Espanha
        {"~", "los40classic", "es_los40classic"}, {"~", "los40", "es_los40"}, {"~", "40principales", "es_los40"},
        {"~", "cadenaser", "es_ser"}, {"=", "ser", "es_ser"}, {"~", "cope", "es_cope"}, {"~", "ondacero", "es_ondacero"},
        {"~", "dial", "es_dial"}, {"~", "cadena100", "es_cadena100"}, {"=", "c100", "es_cadena100"},
        {"~", "europafm", "es_europafm"}, {"~", "rockfm", "es_rockfm"}, {"~", "kiss", "es_kissfm"},
        {"~", "hitfm", "es_hitfm"}, {"~", "marca", "es_marca"}, {"~", "radio5", "es_radio5"}, {"~", "rne5", "es_radio5"},
        {"~", "radio3", "es_radio3"}, {"~", "rne3", "es_radio3"}, {"~", "clasica", "es_clasica"},
        {"~", "rne", "es_rne"}, {"~", "radionacional", "es_rne"}, {"~", "megastar", "es_megastar"},
        {"~", "radiole", "es_radiole"}, {"~", "melodia", "es_melodia"}, {"~", "flaix", "es_flaixbac"},
        {"~", "rac1", "es_rac1"}, {"~", "catradio", "es_catradio"}, {"~", "catalunya", "es_catradio"},
        {"~", "galega", "es_galega"}, {"~", "esradio", "es_esradio"}, {"~", "locafm", "es_locafm"},
        {"~", "euskadi", "es_euskadi"}, {"~", "canalsur", "es_canalsur"},
    };

    // Logos not bundled in the app: downloaded once on the radio and kept.
    static final HashMap<String, String> URLS = new HashMap<>();
    static {
        URLS.put("pt_radiomaria", "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/9e/68/e4/9e68e4a7-ad73-eb9b-0507-fe694496f796/Placeholder.mill/512x512bb.png");
        // TuneIn station logos (large version)
        URLS.put("pt_cmradio", "https://cdn-profiles.tunein.com/s335608/images/logog.jpg");
        URLS.put("pt_sesimbra", "https://cdn-radiotime-logos.tunein.com/s107328g.png");
        URLS.put("pt_rds", "https://rds.pt/wp-content/uploads/2026/02/logo-rds-white_2.png");
        URLS.put("pt_popular", "https://cdn.onlineradiobox.com/img/l/7/19607.v3.png");
        URLS.put("pt_capsao", "https://cdn.tuningaradio.com/20260212/channel_i3Dy8lzT_19dc7d56ed50ead91bc769dbbf4ec455.png");
        URLS.put("pt_radar", "https://cdn-profiles.tunein.com/s84192/images/logog.png");
        String fb = "https://graph.facebook.com/";
        String sz = "/picture?width=200&height=200";
        URLS.put("es_ser", fb + "cadenaser" + sz);
        URLS.put("es_cope", fb + "COPE" + sz);
        URLS.put("es_ondacero", fb + "ondacero" + sz);
        URLS.put("es_rne", fb + "radionacionalrne" + sz);
        URLS.put("es_los40", fb + "los40" + sz);
        URLS.put("es_los40classic", fb + "Los40Classic.Oficial" + sz);
        URLS.put("es_dial", fb + "cadenadial" + sz);
        URLS.put("es_cadena100", fb + "CADENA100" + sz);
        URLS.put("es_europafm", fb + "tueuropafm" + sz);
        URLS.put("es_rockfm", fb + "RockFM" + sz);
        URLS.put("es_kissfm", fb + "kissfm.es" + sz);
        URLS.put("es_hitfm", fb + "hitfm.es" + sz);
        URLS.put("es_marca", fb + "RadioMARCA" + sz);
        URLS.put("es_radio5", "https://pbs.twimg.com/profile_images/1405097207339028480/H7nP_7Ti_200x200.jpg");
        URLS.put("es_radio3", fb + "radio3" + sz);
        URLS.put("es_clasica", fb + "radioclasicartve" + sz);
        URLS.put("es_megastar", fb + "MegaStarFM" + sz);
        URLS.put("es_radiole", fb + "radiole" + sz);
        URLS.put("es_melodia", fb + "tumelodiafm" + sz);
        URLS.put("es_flaixbac", "https://pbs.twimg.com/profile_images/1164926188307001344/PtDeZDOO_200x200.jpg");
        URLS.put("es_rac1", fb + "rac1oficial" + sz);
        URLS.put("es_catradio", fb + "catradio" + sz);
        URLS.put("es_galega", fb + "aradiogalega" + sz);
        URLS.put("es_esradio", fb + "esradio" + sz);
        URLS.put("es_locafm", fb + "LocaFmOficial" + sz);
        URLS.put("es_euskadi", fb + "radioeuskadi.RE" + sz);
        URLS.put("es_canalsur", fb + "CanalSurRadioAndalucia" + sz);
    }

    public static Runnable sOnUpdate;
    static final HashMap<String, Bitmap> CACHE = new HashMap<>();
    static final HashSet<String> MISSING = new HashSet<>();
    static final HashSet<String> LOADING = new HashSet<>();
    static final HashMap<String, Long> FAILED = new HashMap<>();

    static final HashMap<Bitmap, Integer> TILE = new HashMap<>();

    static final HashMap<Bitmap, Boolean> OPAQUE = new HashMap<>();

    /** True for square pictures with their own background (they fill the whole tile). */
    public static synchronized boolean opaque(Bitmap b) {
        Boolean o = OPAQUE.get(b);
        if (o != null) return o;
        int w = b.getWidth(), h = b.getHeight();
        int[][] pts = {{1, 1}, {w - 2, 1}, {1, h - 2}, {w - 2, h - 2}, {w / 2, 1}, {w / 2, h - 2}};
        int solid = 0;
        for (int[] p : pts) if ((b.getPixel(p[0], p[1]) >>> 24) > 200) solid++;
        o = solid >= 5 && Math.abs(w - h) < Math.max(w, h) / 6;
        OPAQUE.put(b, o);
        return o;
    }

    public static String norm(String s) {
        if (s == null) return "";
        String n = Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{M}", "");
        return n.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]", "");
    }

    public static String keyFor(String name) {
        String n = norm(name);
        if (n.length() == 0) return null;
        for (String[] r : RULES) {
            boolean ok = r[0].equals("=") ? n.equals(r[1]) : r[0].equals("^") ? n.startsWith(r[1]) : n.contains(r[1]);
            if (ok) return r[2];
        }
        // RDS names are cut to 8 letters, usually by dropping vowels (COMRCIAL, OBSRVDOR):
        // compare the names without vowels.
        String c = consonants(n);
        if (c.length() >= 4) {
            for (String[] r : RULES) {
                if (r[0].equals("=") || r[0].equals("^")) continue;
                String rc = consonants(r[1]);
                if (rc.length() >= 4 && (c.contains(rc) || (c.length() >= 5 && rc.startsWith(c)))) return r[2];
            }
        }
        return null;
    }

    /** Full station name for a (possibly cut) RDS name, or the name itself. */
    static final java.util.HashMap<String, String> FULL = new java.util.HashMap<>();
    static {
        String[][] f = {{"pt_superfm", "Super FM"}, {"pt_antena1", "Antena 1"}, {"pt_antena2", "Antena 2"}, {"pt_antena3", "Antena 3"},
            {"pt_rfm", "RFM"}, {"pt_comercial", "Comercial"}, {"pt_m80", "M80"}, {"pt_cidade", "Cidade FM"},
            {"pt_renascenca", "Renascença"}, {"pt_megahits", "Mega Hits"}, {"pt_tsf", "TSF"}, {"pt_smooth", "Smooth FM"},
            {"pt_observador", "Observador"}, {"pt_oxigenio", "Oxigénio"}, {"pt_batida", "Batida FM"},
            {"pt_amalia", "Amália"}, {"pt_rdpafrica", "RDP África"}, {"pt_cmradio", "CM Rádio"}, {"pt_sesimbra", "Sesimbra FM"}, {"pt_radar", "Radar"}, {"pt_leziria", "Rádio Lezíria"}, {"pt_rds", "RDS Rádio"}, {"pt_popular", "Popular FM"}, {"pt_capsao", "Capsão"}, {"pt_radiomaria", "Rádio Maria"}};
        for (String[] e : f) FULL.put(e[0], e[1]);
    }

    public static String display(String name) {
        if (name == null) return null;
        String k = keyFor(name);
        String f = k == null ? null : FULL.get(k);
        return f != null ? f : name;
    }

    static String consonants(String n) { return n.replaceAll("[aeiouy]", ""); }

    /** Logo for a station name, or null. May start a download and refresh the screen later. */
    public static Bitmap forName(String name) {
        Bitmap u = user(name);
        if (u != null) return u;
        String key = keyFor(name);
        if (key != null) return get(key);
        return online(name);
    }

    // ---- Stations without a built-in logo: look the name up once in Radio Browser (open database) ----
    static final java.util.HashSet<String> ASKED = new java.util.HashSet<>();

    static synchronized Bitmap online(final String name) {
        final String n = norm(name);
        if (n.length() < 3 || n.matches("[0-9]+")) return null;
        final String key = "rb_" + n;
        if (CACHE.containsKey(key)) return CACHE.get(key);
        final Context c = Names.app();
        if (c == null) return null;
        File f = new File(new File(c.getFilesDir(), "logos"), key + ".png");
        if (f.exists()) {
            Bitmap b = BitmapFactory.decodeFile(f.getAbsolutePath());
            if (b != null) { CACHE.put(key, b); return b; }
        }
        if (ASKED.contains(key) || LOADING.contains(key)) return null;
        final android.content.SharedPreferences p = c.getSharedPreferences("clovi_rb", 0);
        if (System.currentTimeMillis() - p.getLong(key, 0) < 3L * 24 * 3600 * 1000) { ASKED.add(key); return null; }
        ASKED.add(key);
        new Thread(new Runnable() { public void run() {
            String url = null;
            try {
                String core = name.replaceAll("(?i)\\b(r[aá]dio|fm)\\b", " ").trim().replaceAll("\\s+", " ");
                String[] tries = {name.trim(), core, "Radio " + name.trim()};
                for (String q : tries) {
                    if (q.length() < 2) continue;
                    url = orb(q, n);
                    if (url != null) break;
                }
                if (url == null) for (String q : tries) {
                    if (q.length() < 2) continue;
                    url = search(q, n);
                    if (url != null) break;
                }
                if (url == null) for (String q : tries) {
                    if (q.length() < 2) continue;
                    url = tunein(q, n);
                    if (url != null) break;
                }
            } catch (Throwable ignored) { }
            if (url == null) { p.edit().putLong(key, System.currentTimeMillis()).apply(); return; }
            synchronized (Logos.class) { LOADING.add(key); }
            download(c, key, url);
        } }).start();
        return null;
    }

    /** True when a database name is the same station as the RDS name (ignoring "radio", "fm" and numbers). */
    static String bare(String n) { return n.replace("radio", "").replace("fm", "").replaceAll("[0-9]", ""); }
    static boolean same(String found, String want) {
        String f = bare(found), w = bare(want);
        if (w.length() < 2 || f.length() == 0) return false;
        if (f.equals(w)) return true;
        if (w.length() >= 5 && (f.startsWith(w) || w.startsWith(f) && f.length() >= 5)) return true;
        String fc = consonants(f), wc = consonants(w);
        return wc.length() >= 4 && fc.equals(wc);
    }

    static String fetchText(String u) throws Exception {
        HttpURLConnection con = (HttpURLConnection) new URL(u).openConnection();
        con.setConnectTimeout(8000);
        con.setReadTimeout(8000);
        con.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) RadioLogos/1.0");
        InputStream in = con.getInputStream();
        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        for (int r; (r = in.read(buf)) > 0; ) bo.write(buf, 0, r);
        in.close();
        con.disconnect();
        return bo.toString("UTF-8");
    }

    /** Logo from Online Radio Box, searching only Portuguese stations. */
    static String orb(String q, String want) throws Exception {
        String html = fetchText("https://onlineradiobox.com/search?c=pt&q=" + java.net.URLEncoder.encode(q, "UTF-8"));
        java.util.regex.Matcher m = java.util.regex.Pattern
            .compile("<img[^>]*src=\"(//cdn\\.onlineradiobox\\.com/img/(?:l|logo)/[^\"]+)\"[^>]*alt=\"([^\"]*)\"").matcher(html);
        while (m.find()) {
            String name = android.text.Html.fromHtml(m.group(2)).toString();
            if (same(norm(name), want)) return "https:" + m.group(1);
        }
        return null;
    }

    /** True when TuneIn says the station is in Portugal. */
    static boolean inPortugal(String id) {
        if (id.length() == 0) return false;
        try {
            String t = fetchText("http://opml.radiotime.com/Describe.ashx?render=json&id=" + id);
            return t.contains("Portugal");
        } catch (Throwable e) { return false; }
    }

    /** Logo from TuneIn's station search, only when the station name really contains the RDS name. */
    static String tunein(String q, String want) throws Exception {
        String u = "http://opml.radiotime.com/Search.ashx?render=json&types=station&query=" + java.net.URLEncoder.encode(q, "UTF-8");
        HttpURLConnection con = (HttpURLConnection) new URL(u).openConnection();
        con.setConnectTimeout(8000);
        con.setReadTimeout(8000);
        con.setRequestProperty("User-Agent", "RadioLogos/1.0");
        InputStream in = con.getInputStream();
        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        for (int r; (r = in.read(buf)) > 0; ) bo.write(buf, 0, r);
        in.close();
        con.disconnect();
        org.json.JSONArray a = new org.json.JSONObject(bo.toString("UTF-8")).optJSONArray("body");
        if (a == null) return null;
        String wc = consonants(want);
        for (int i = 0; i < a.length(); i++) {
            org.json.JSONObject o = a.getJSONObject(i);
            if (!"station".equals(o.optString("item"))) continue;
            String img = o.optString("image", "");
            if (!img.startsWith("http")) continue;
            String rn = norm(o.optString("text", ""));
            if (same(rn, want) && inPortugal(o.optString("guide_id", ""))) {
                // bigger picture: ".../logoq.png" -> ".../logog.png", ".../s123q.png" -> ".../s123g.png"
                return img.replace("/logoq.", "/logog.").replaceAll("q\\.(png|jpg)", "g.$1");
            }
        }
        return null;
    }

    /** Favicon of the most listened Portuguese station whose name matches, or null. */
    static String search(String q, String want) throws Exception {
        String u = "https://all.api.radio-browser.info/json/stations/search?countrycode=PT&hidebroken=true&order=clickcount&reverse=true&limit=10&name="
            + java.net.URLEncoder.encode(q, "UTF-8");
        HttpURLConnection con = (HttpURLConnection) new URL(u).openConnection();
        con.setConnectTimeout(8000);
        con.setReadTimeout(8000);
        con.setRequestProperty("User-Agent", "RadioLogos/1.0");
        InputStream in = con.getInputStream();
        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        for (int r; (r = in.read(buf)) > 0; ) bo.write(buf, 0, r);
        in.close();
        con.disconnect();
        org.json.JSONArray a = new org.json.JSONArray(bo.toString("UTF-8"));
        String wc = consonants(want);
        for (int i = 0; i < a.length(); i++) {
            org.json.JSONObject o = a.getJSONObject(i);
            String fav = o.optString("favicon", "");
            if (!fav.startsWith("http") || fav.contains("ui-avatars") || fav.contains("fbcdn")) continue;
            String rn = norm(o.optString("name", ""));
            // the station name must really contain the RDS name (letters or consonants)
            if (same(rn, want)) return fav;
        }
        return null;
    }

    // ---- Logos chosen by the user: pictures in the "RadioLogos" folder of the radio ----
    static java.io.File[] sUserFiles;
    static long sUserScan;
    static final HashMap<String, Bitmap> USER = new HashMap<>();

    static java.io.File userDir() {
        return new java.io.File(android.os.Environment.getExternalStorageDirectory(), "RadioLogos");
    }

    /** A picture named like the station (e.g. "Radio Maria.png" or "maria.jpg") wins over the built-in logos. */
    static synchronized Bitmap user(String name) {
        try {
            String n = norm(name);
            if (n.length() == 0) return null;
            long now = System.currentTimeMillis();
            if (sUserFiles == null || now - sUserScan > 30000) {
                sUserScan = now;
                java.io.File d = userDir();
                if (!d.isDirectory()) d.mkdirs();
                sUserFiles = d.listFiles();
                USER.clear();
            }
            if (sUserFiles == null) return null;
            java.io.File best = null;
            for (java.io.File f : sUserFiles) {
                String fn = f.getName();
                int dot = fn.lastIndexOf('.');
                if (dot <= 0) continue;
                String ext = fn.substring(dot + 1).toLowerCase(Locale.ROOT);
                if (!ext.equals("png") && !ext.equals("jpg") && !ext.equals("jpeg") && !ext.equals("webp")) continue;
                String b = norm(fn.substring(0, dot));
                if (b.length() == 0) continue;
                if (b.equals(n)) { best = f; break; }
                if (b.length() >= 3 && n.contains(b) && best == null) best = f;
            }
            if (best == null) return null;
            String k = best.getAbsolutePath();
            Bitmap bm = USER.get(k);
            if (bm == null) {
                bm = BitmapFactory.decodeFile(k);
                if (bm != null) USER.put(k, bm);
            }
            return bm;
        } catch (Throwable t) { return null; }
    }

    /** Removes logos downloaded by older test versions that turned out wrong. */
    static boolean sCleaned;
    static void cleanup(Context c) {
        if (sCleaned) return;
        sCleaned = true;

    }

    public static synchronized Bitmap get(final String key) {
        if (CACHE.containsKey(key)) return CACHE.get(key);
        if (MISSING.contains(key)) return null;
        Context c = Names.app();
        if (c == null) return null;
        cleanup(c);
        Bitmap b = null;
        try {
            InputStream in = c.getAssets().open("logos/" + key + ".png");
            b = BitmapFactory.decodeStream(in);
            in.close();
        } catch (Throwable ignored) { }
        if (b == null) {
            File f = new File(new File(c.getFilesDir(), "logos"), key + ".png");
            if (f.exists()) b = BitmapFactory.decodeFile(f.getAbsolutePath());
        }
        if (b != null) { CACHE.put(key, b); return b; }
        final String url = URLS.get(key);
        if (url == null) { MISSING.add(key); return null; }
        Long failedAt = FAILED.get(key);
        if (failedAt != null && System.currentTimeMillis() - failedAt < 10 * 60 * 1000L) return null;
        if (!LOADING.contains(key)) {
            LOADING.add(key);
            final Context ctx = c;
            new Thread(new Runnable() {
                public void run() { download(ctx, key, url); }
            }).start();
        }
        return null;
    }

    static void download(Context c, String key, String url) {
        try {
            String u = url;
            HttpURLConnection con = null;
            for (int i = 0; i < 5; i++) {
                con = (HttpURLConnection) new URL(u).openConnection();
                con.setInstanceFollowRedirects(false);
                con.setConnectTimeout(8000);
                con.setReadTimeout(8000);
                con.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) RadioPlus");
                int code = con.getResponseCode();
                if (code >= 300 && code < 400) {
                    u = new URL(new URL(u), con.getHeaderField("Location")).toString();
                    con.disconnect();
                    continue;
                }
                break;
            }
            InputStream in = con.getInputStream();
            Bitmap b = BitmapFactory.decodeStream(in);
            in.close();
            con.disconnect();
            if (b == null) throw new Exception("not an image");
            File dir = new File(c.getFilesDir(), "logos");
            dir.mkdirs();
            FileOutputStream out = new FileOutputStream(new File(dir, key + ".png"));
            b.compress(Bitmap.CompressFormat.PNG, 100, out);
            out.close();
            synchronized (Logos.class) { CACHE.put(key, b); LOADING.remove(key); }
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                public void run() { if (sOnUpdate != null) sOnUpdate.run(); }
            });
        } catch (Throwable t) {
            // No internet now: try again next time the app opens.
            synchronized (Logos.class) { LOADING.remove(key); FAILED.put(key, System.currentTimeMillis()); }
        }
    }
}
