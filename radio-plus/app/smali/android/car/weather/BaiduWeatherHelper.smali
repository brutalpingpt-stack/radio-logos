.class public Landroid/car/weather/BaiduWeatherHelper;
.super Ljava/lang/Object;
.source "BaiduWeatherHelper.java"


# static fields
.field static final DEBUG:Z = false

.field static TAG:Ljava/lang/String; = "android.car.weather.BaiduWeatherHelper"

.field public static final TEMP_RANGE_CONNECT:Ljava/lang/String; = "~"

.field public static final TEMP_UNIT:Ljava/lang/String; = "\u2103"

.field static sBaiduNowTempPattern:Ljava/util/regex/Pattern;

.field static sBaiduTempRangePattern:Ljava/util/regex/Pattern;

.field static sBaiduWeatherWeekPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\u5b9e\u65f6.(\\d+)"

    .line 25
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduNowTempPattern:Ljava/util/regex/Pattern;

    const-string v0, "(\\d+)\\D+(\\d+)"

    .line 26
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduTempRangePattern:Ljava/util/regex/Pattern;

    const-string v0, "\u5468(\\S)"

    .line 27
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduWeatherWeekPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getUpdateTime(Landroid/content/Context;)J
    .locals 3

    const-string v0, "Weather"

    const/4 v1, 0x0

    .line 86
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "update_time"

    const-wide/16 v1, 0x0

    .line 87
    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static loadWeatherFromPref(Landroid/content/Context;)Landroid/car/weather/BaiduWeatherInfo;
    .locals 1

    .line 73
    new-instance v0, Landroid/car/weather/BaiduWeatherInfo;

    invoke-direct {v0}, Landroid/car/weather/BaiduWeatherInfo;-><init>()V

    .line 74
    invoke-static {p0, v0}, Landroid/car/weather/BaiduWeatherHelper;->loadWeatherFromPref(Landroid/content/Context;Landroid/car/weather/BaiduWeatherInfo;)Landroid/car/weather/BaiduWeatherInfo;

    move-result-object p0

    return-object p0
.end method

.method public static loadWeatherFromPref(Landroid/content/Context;Landroid/car/weather/BaiduWeatherInfo;)Landroid/car/weather/BaiduWeatherInfo;
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    const-string v1, "Weather"

    .line 79
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 80
    invoke-virtual {p1, p0}, Landroid/car/weather/BaiduWeatherInfo;->fromPref(Landroid/content/SharedPreferences;)V

    :cond_0
    return-object p1
.end method

.method public static parseBaiduNowTemp(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 34
    sget-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduNowTempPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 35
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 36
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2103"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static parseBaiduTempRange(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 47
    sget-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduTempRangePattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 48
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 49
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 50
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "~"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2103"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static parseBaiduWeatherWeek(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 61
    sget-object v0, Landroid/car/weather/BaiduWeatherHelper;->sBaiduWeatherWeekPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 63
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static writeToPref(Landroid/content/Context;Landroid/car/weather/BaiduWeatherInfo;)V
    .locals 2

    const-string v0, "Weather"

    const/4 v1, 0x0

    .line 91
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 92
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 93
    invoke-virtual {p1, p0}, Landroid/car/weather/BaiduWeatherInfo;->writeToPref(Landroid/content/SharedPreferences$Editor;)V

    .line 94
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string p1, "update_time"

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 95
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
