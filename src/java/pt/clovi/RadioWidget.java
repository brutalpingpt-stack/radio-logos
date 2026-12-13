package pt.clovi;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.widget.RemoteViews;

/** Home-screen widget: logo, frequency and name of the station, arrows to change station. */
public class RadioWidget extends AppWidgetProvider {
    static String sLastShown = "";

    static int res(Context c, String name, String type) {
        int r = c.getResources().getIdentifier(name, type, "android.car.app.radio");
        if (r == 0) r = c.getResources().getIdentifier(name, type, c.getPackageName());
        return r;
    }

    @Override
    public void onUpdate(Context c, AppWidgetManager m, int[] ids) {
        update(c, true);
    }

    @Override
    public void onReceive(Context c, Intent i) {
        String a = i.getAction();
        if ("pt.clovi.radio.PREV".equals(a) || "pt.clovi.radio.NEXT".equals(a)) {
            // Ask the original radio to go to the previous/next station
            Intent cmd = new Intent("android.car.action.RADIO_CMD");
            cmd.setClassName("android.car.app.radio", "android.car.app.radio.RadioReceiver");
            cmd.putExtra("_cmd", "pt.clovi.radio.NEXT".equals(a) ? "next" : "prev");
            c.sendBroadcast(cmd);
            return;
        }
        super.onReceive(c, i);
    }

    /** Called by the app whenever the station changes. */
    public static void save(String freq, String name) {
        try {
            Context c = Names.app();
            if (c == null || freq == null) return;
            String key = freq + "|" + (name == null ? "" : name);
            if (key.equals(sLastShown)) return;
            sLastShown = key;
            c.getSharedPreferences("clovi_widget", 0).edit().putString("freq", freq).putString("name", name == null ? "" : name).apply();
            update(c, false);
        } catch (Throwable ignored) { }
    }

    static void update(Context c, boolean always) {
        try {
            AppWidgetManager m = AppWidgetManager.getInstance(c);
            int[] ids = m.getAppWidgetIds(new ComponentName(c, RadioWidget.class));
            if (ids == null || ids.length == 0) return;
            SharedPreferences p = c.getSharedPreferences("clovi_widget", 0);
            String freq = p.getString("freq", null);
            String name = p.getString("name", "");
            RemoteViews v = new RemoteViews(c.getPackageName(), res(c, "clovi_widget", "layout"));
            boolean fm = freq != null && freq.contains(".");
            v.setTextViewText(res(c, "clovi_w_freq", "id"), freq == null ? "Rádio" : freq + (fm ? " MHz" : " kHz"));
            v.setTextViewText(res(c, "clovi_w_name", "id"), name);
            Bitmap b = name.length() > 0 ? Logos.forName(name) : null;
            if (b != null) v.setImageViewBitmap(res(c, "clovi_w_logo", "id"), b);
            else v.setImageViewResource(res(c, "clovi_w_logo", "id"), res(c, "app_icon_radio", "drawable"));

            Intent open = new Intent();
            open.setClassName(c.getPackageName(), "android.car.app.radio.RadioMain");
            open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
            PendingIntent po = PendingIntent.getActivity(c, 1, open, PendingIntent.FLAG_UPDATE_CURRENT);
            v.setOnClickPendingIntent(res(c, "clovi_w_root", "id"), po);

            Intent prev = new Intent("pt.clovi.radio.PREV").setClass(c, RadioWidget.class);
            Intent next = new Intent("pt.clovi.radio.NEXT").setClass(c, RadioWidget.class);
            v.setOnClickPendingIntent(res(c, "clovi_w_prev", "id"), PendingIntent.getBroadcast(c, 2, prev, PendingIntent.FLAG_UPDATE_CURRENT));
            v.setOnClickPendingIntent(res(c, "clovi_w_next", "id"), PendingIntent.getBroadcast(c, 3, next, PendingIntent.FLAG_UPDATE_CURRENT));
            m.updateAppWidget(ids, v);
        } catch (Throwable ignored) { }
    }
}
