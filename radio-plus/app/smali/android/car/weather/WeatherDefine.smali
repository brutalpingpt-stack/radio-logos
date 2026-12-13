.class public Landroid/car/weather/WeatherDefine;
.super Ljava/lang/Object;
.source "WeatherDefine.java"


# static fields
.field public static final ACTION_CAR_WEATHER_RESULT:Ljava/lang/String; = "android.car.action.CAR_WEATHER_RESULT"

.field public static final ACTION_SEARCHER_FORECAST_WEATHER:Ljava/lang/String; = "android.car.action.searchForecastWeather"

.field public static final ACTION_SEARCHER_FORECAST_WEATHER_FINISH:Ljava/lang/String; = "android.car.action.searchForecastWeatherFinish"

.field public static final ACTION_SEARCHER_LIVE_WEATHER:Ljava/lang/String; = "android.car.action.searchLiveWeather"

.field public static final ACTION_SEARCHER_LIVE_WEATHER_FINISH:Ljava/lang/String; = "android.car.action.searchLiveWeatherFinish"

.field public static final ACTION_SEARCHER_WEATHER:Ljava/lang/String; = "android.car.action.searchWeather"

.field public static final ACTION_START_LOCATION:Ljava/lang/String; = "android.car.action.startLocation"

.field public static final ACTION_START_LOCATION_FINISH:Ljava/lang/String; = "android.car.action.startLocationFinish"

.field public static final ACTION_WEATHER_TEMP_UNIT_CHANGE:Ljava/lang/String; = "android.car.action.WEATHER_TEMP_UNIT_CHANGE"

.field public static final CMD_DEF:I = 0x0

.field public static final CMD_UPDATE_WEATHER:I = 0x1

.field public static final DATA_CITY:Ljava/lang/String; = "data.weather.city"

.field public static final DATA_TEMP:Ljava/lang/String; = "data.weather.temp"

.field public static final DATA_WEATHER:Ljava/lang/String; = "data.weather.weather"

.field public static final EXTRA_CITY:Ljava/lang/String; = "city"

.field public static final EXTRA_DATES:Ljava/lang/String; = "dates"

.field public static final EXTRA_FORECAST_KEYS:Ljava/lang/String; = "forecast_keys"

.field public static final EXTRA_FORECAST_WEATHER:Ljava/lang/String; = "forecast_weather"

.field public static final EXTRA_KEY_CACHE_DATA:Ljava/lang/String; = "cache_data"

.field public static final EXTRA_KEY_DATA:Ljava/lang/String; = "data"

.field public static final EXTRA_KEY_LOCATION_SDK:Ljava/lang/String; = "location_sdk"

.field public static final EXTRA_KEY_NEED_CACHE_DATA:Ljava/lang/String; = "need_cache_data"

.field public static final EXTRA_KEY_NEED_DATA:Ljava/lang/String; = "need_data"

.field public static final EXTRA_KEY_RESULT:Ljava/lang/String; = "result"

.field public static final EXTRA_KEY_TYPE:Ljava/lang/String; = "type"

.field public static final EXTRA_LOCATION:Ljava/lang/String; = "location"

.field public static final EXTRA_REALTIME_WEATHER:Ljava/lang/String; = "realtime_weather"

.field public static final KEY_HIGHEST_TEMP:Ljava/lang/String; = "highest_temp"

.field public static final KEY_LOCATION_CITY:Ljava/lang/String; = "city"

.field public static final KEY_LOCATION_COUNTRY:Ljava/lang/String; = "country"

.field public static final KEY_LOCATION_LAT:Ljava/lang/String; = "lat"

.field public static final KEY_LOCATION_LON:Ljava/lang/String; = "lon"

.field public static final KEY_LOWEST_TEMP:Ljava/lang/String; = "lowest_temp"

.field public static final KEY_REALTIME_TEMPERATURE:Ljava/lang/String; = "temperature"

.field public static final KEY_TEMP_UNIT:Ljava/lang/String; = "temp_unit"

.field public static final KEY_WEATHER_DATE:Ljava/lang/String; = "date"

.field public static final KEY_WEATHER_STATE:Ljava/lang/String; = "weather_state"

.field public static final KEY_WEATHER_WEEK:Ljava/lang/String; = "week"

.field public static final LOCATION_SDK_BAIDU:I = 0x100

.field public static final LOCATION_SDK_GAODE:I = 0x101

.field public static final ONE_HOUR:J = 0x36ee80L

.field public static final PREF_KEY_UPDATE_TIME:Ljava/lang/String; = "update_time"

.field public static final PREF_NAME:Ljava/lang/String; = "Weather"

.field public static final RESULT_LOCATION_ERROR:I = 0x1

.field public static final RESULT_NETWORK_ERROR:I = 0x3

.field public static final RESULT_OK:I = 0x0

.field public static final RESULT_WEATHER_ERROR:I = 0x2

.field public static final WEATHER_CLASS_NAME:Ljava/lang/String; = "android.car.server.weather.WeatherService"

.field public static final WEATHER_COMPONENT_NAME:Landroid/content/ComponentName;

.field public static final WEATHER_PACKAGE_NAME:Ljava/lang/String; = "android.car.server.weather"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "android.car.server.weather"

    const-string v2, "android.car.server.weather.WeatherService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Landroid/car/weather/WeatherDefine;->WEATHER_COMPONENT_NAME:Landroid/content/ComponentName;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
