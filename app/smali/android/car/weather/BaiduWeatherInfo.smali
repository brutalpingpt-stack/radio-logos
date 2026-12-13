.class public Landroid/car/weather/BaiduWeatherInfo;
.super Ljava/lang/Object;
.source "BaiduWeatherInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/weather/BaiduWeatherInfo$WeatherData;,
        Landroid/car/weather/BaiduWeatherInfo$IndexInfo;
    }
.end annotation


# static fields
.field static final EMPTY:Ljava/lang/String; = ""

.field static final KEY_CURRENT_CITY:Ljava/lang/String; = "currentCity"

.field static final KEY_DATE:Ljava/lang/String; = "date"

.field static final KEY_ERROR:Ljava/lang/String; = "error"

.field static final KEY_PM25:Ljava/lang/String; = "pm25"

.field static final KEY_STATUS:Ljava/lang/String; = "status"

.field static final KEY_TEMPERATURE:Ljava/lang/String; = "temperature"

.field static final KEY_WEATHER:Ljava/lang/String; = "weather"

.field static final KEY_WEATHER_COUNT:Ljava/lang/String; = "weather_count"

.field static final KEY_WIND:Ljava/lang/String; = "wind"

.field static sDataFormat:Ljava/text/SimpleDateFormat;


# instance fields
.field public currentCity:Ljava/lang/String;

.field public date:Ljava/lang/String;

.field public error:I

.field public final indexs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/weather/BaiduWeatherInfo$IndexInfo;",
            ">;"
        }
    .end annotation
.end field

.field mCalendar:Ljava/util/Calendar;

.field public pm25:Ljava/lang/String;

.field public status:Ljava/lang/String;

.field public updateMessage:Ljava/lang/String;

.field public updateTime:J

.field public final weathers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/car/weather/BaiduWeatherInfo$WeatherData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 46
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/car/weather/BaiduWeatherInfo;->sDataFormat:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v0, ""

    .line 26
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->indexs:Ljava/util/ArrayList;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    .line 44
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->mCalendar:Ljava/util/Calendar;

    .line 50
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    return-void
.end method

.method private reset()V
    .locals 1

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v0, ""

    .line 55
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    .line 57
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    .line 58
    iput-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    .line 59
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->indexs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 60
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 61
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    return-void
.end method


# virtual methods
.method public fromBundle(Landroid/os/Bundle;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 115
    :cond_0
    invoke-direct {p0}, Landroid/car/weather/BaiduWeatherInfo;->reset()V

    const/4 v0, 0x0

    const-string v1, "error"

    .line 116
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v1, ""

    const-string v2, "status"

    .line 117
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    const-string v2, "date"

    .line 118
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    const-string v2, "currentCity"

    .line 119
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    const-string v2, "pm25"

    .line 120
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    const-string v1, "weather_count"

    .line 121
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 123
    invoke-static {v0, p1}, Landroid/car/weather/BaiduWeatherInfo$WeatherData;->fromBundle(ILandroid/os/Bundle;)Landroid/car/weather/BaiduWeatherInfo$WeatherData;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 125
    iget-object v3, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 128
    :cond_2
    invoke-virtual {p0}, Landroid/car/weather/BaiduWeatherInfo;->generateCalendar()V

    return-void
.end method

.method public fromPref(Landroid/content/SharedPreferences;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-direct {p0}, Landroid/car/weather/BaiduWeatherInfo;->reset()V

    const/4 v0, 0x0

    const-string v1, "error"

    .line 153
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v1, ""

    const-string v2, "status"

    .line 154
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    const-string v2, "date"

    .line 155
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    const-string v2, "currentCity"

    .line 156
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    const-string v2, "pm25"

    .line 157
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    const-string v1, "weather_count"

    .line 158
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 160
    invoke-static {v0, p1}, Landroid/car/weather/BaiduWeatherInfo$WeatherData;->fromPref(ILandroid/content/SharedPreferences;)Landroid/car/weather/BaiduWeatherInfo$WeatherData;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 162
    iget-object v3, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 165
    :cond_2
    invoke-virtual {p0}, Landroid/car/weather/BaiduWeatherInfo;->generateCalendar()V

    return-void
.end method

.method public generateCalendar()V
    .locals 2

    .line 66
    :try_start_0
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    sget-object v0, Landroid/car/weather/BaiduWeatherInfo;->sDataFormat:Ljava/text/SimpleDateFormat;

    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 68
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 71
    invoke-virtual {v0}, Ljava/text/ParseException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public getWeatherDate(I)Ljava/util/Calendar;
    .locals 2

    .line 76
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Calendar;

    const/4 v1, 0x6

    .line 77
    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->add(II)V

    return-object v0
.end method

.method public toBundle()Landroid/os/Bundle;
    .locals 4

    .line 95
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 96
    iget v1, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v2, "error"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 97
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    const-string v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    const-string v2, "date"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    const-string v2, "currentCity"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    const-string v2, "pm25"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "weather_count"

    .line 102
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 104
    iget-object v3, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/weather/BaiduWeatherInfo$WeatherData;

    if-eqz v3, :cond_0

    .line 106
    invoke-virtual {v3, v2, v0}, Landroid/car/weather/BaiduWeatherInfo$WeatherData;->putToBundle(ILandroid/os/Bundle;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BaiduWeatherInfo{error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", date=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", currentCity=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", pm25=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", indexs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->indexs:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", weathers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToPref(Landroid/content/SharedPreferences$Editor;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 133
    iget v0, p0, Landroid/car/weather/BaiduWeatherInfo;->error:I

    const-string v1, "error"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 134
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->status:Ljava/lang/String;

    const-string v1, "status"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 135
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->date:Ljava/lang/String;

    const-string v1, "date"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 136
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->currentCity:Ljava/lang/String;

    const-string v1, "currentCity"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->pm25:Ljava/lang/String;

    const-string v1, "pm25"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 138
    iget-object v0, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "weather_count"

    .line 139
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 141
    iget-object v2, p0, Landroid/car/weather/BaiduWeatherInfo;->weathers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/weather/BaiduWeatherInfo$WeatherData;

    if-eqz v2, :cond_0

    .line 143
    invoke-virtual {v2, v1, p1}, Landroid/car/weather/BaiduWeatherInfo$WeatherData;->writeToPref(ILandroid/content/SharedPreferences$Editor;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
