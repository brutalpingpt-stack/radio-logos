package pt.clovi.ts;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.widget.RemoteViews;

/** Home-screen widget: logo, frequency and name, arrows to change station. */
public class RadioWidget extends AppWidgetProvider {
    static String sLast = "";

    static int res(Context c, String name, String type) { return c.getResources().getIdentifier(name, type, c.getPackageName()); }

    @Override public void onUpdate(Context c, AppWidgetManager m, int[] ids) { update(c); }

    @Override
    public void onReceive(final Context c, Intent i) {
        String a = i.getAction();
        if ("pt.clovi.ts.PREV".equals(a) || "pt.clovi.ts.NEXT".equals(a)) {
            final boolean up = "pt.clovi.ts.NEXT".equals(a);
            final PendingResult pr = goAsync();
            Radio.sOnConnected = null;
            if (Radio.ok()) { Radio.seek(up); pr.finish(); return; }
            Radio.sOnConnected = new Runnable() { public void run() { Radio.seek(up); pr.finish(); } };
            Radio.connect(c);
            return;
        }
        super.onReceive(c, i);
    }

    public static void save(Context c, String freq, String name) {
        if (freq == null) return;
        String k = freq + "|" + name;
        if (k.equals(sLast)) return;
        sLast = k;
        c.getSharedPreferences("clovi_widget", 0).edit().putString("freq", freq).putString("name", name == null ? "" : name).apply();
        update(c);
    }

    static void update(Context c) {
        try {
            AppWidgetManager m = AppWidgetManager.getInstance(c);
            int[] ids = m.getAppWidgetIds(new ComponentName(c, RadioWidget.class));
            if (ids == null || ids.length == 0) return;
            SharedPreferences p = c.getSharedPreferences("clovi_widget", 0);
            String freq = p.getString("freq", null), name = p.getString("name", "");
            RemoteViews v = new RemoteViews(c.getPackageName(), res(c, "clovi_widget", "layout"));
            boolean fm = freq != null && freq.contains(".");
            v.setTextViewText(res(c, "clovi_w_freq", "id"), freq == null ? "Rádio" : freq + (fm ? " MHz" : " kHz"));
            v.setTextViewText(res(c, "clovi_w_name", "id"), name);
            Bitmap b = name.length() > 0 ? Logos.forName(name) : null;
            if (b != null) v.setImageViewBitmap(res(c, "clovi_w_logo", "id"), b);
            else v.setImageViewResource(res(c, "clovi_w_logo", "id"), res(c, "ic_radio", "drawable"));
            Intent open = new Intent(c, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            v.setOnClickPendingIntent(res(c, "clovi_w_root", "id"), PendingIntent.getActivity(c, 1, open, PendingIntent.FLAG_UPDATE_CURRENT));
            v.setOnClickPendingIntent(res(c, "clovi_w_prev", "id"), PendingIntent.getBroadcast(c, 2, new Intent("pt.clovi.ts.PREV").setClass(c, RadioWidget.class), PendingIntent.FLAG_UPDATE_CURRENT));
            v.setOnClickPendingIntent(res(c, "clovi_w_next", "id"), PendingIntent.getBroadcast(c, 3, new Intent("pt.clovi.ts.NEXT").setClass(c, RadioWidget.class), PendingIntent.FLAG_UPDATE_CURRENT));
            m.updateAppWidget(ids, v);
        } catch (Throwable ignored) { }
    }
}
