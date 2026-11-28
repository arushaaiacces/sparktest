package com.spark;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import androidx.core.app.NotificationCompat;
import com.bumptech.glide.load.Key;
import com.google.android.gms.actions.SearchIntents;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class SparkMusicService extends Service {
    public static final String ACTION_MUSIC_STATE = "com.spark.music.STATE";
    public static final String ACTION_NEXT = "com.spark.music.NEXT";
    public static final String ACTION_PLAY_QUERY = "com.spark.music.PLAY_QUERY";
    public static final String ACTION_PREV = "com.spark.music.PREV";
    public static final String ACTION_SEEK = "com.spark.music.SEEK";
    public static final String ACTION_STOP = "com.spark.music.STOP";
    public static final String ACTION_TOGGLE = "com.spark.music.TOGGLE";
    private static final String APP_NAME = "Spark";
    public static final String CHANNEL_ID = "spark_music";
    public static final int NOTIF_ID = 7711;
    private String audiusHost;
    private Bitmap currentArt;
    private MediaPlayer player;
    private MediaSessionCompat session;
    private final List<Track> queue = new ArrayList();
    private int index = 0;
    private volatile boolean prepared = false;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService executor = Executors.newSingleThreadExecutor();
    private final OkHttpClient http = new OkHttpClient();
    private final Runnable progressRunnable = new Runnable() { // from class: com.spark.SparkMusicService.2
        @Override // java.lang.Runnable
        public void run() {
            if (SparkMusicService.this.player != null && SparkMusicService.this.prepared && SparkMusicService.this.player.isPlaying()) {
                SparkMusicService.this.broadcastState();
                SparkMusicService.this.main.postDelayed(this, 1000L);
            }
        }
    };

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    static class Track {
        String artist;
        String artworkUrl;
        String id;
        String streamUrl;
        String title;

        Track() {
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        createChannel();
        MediaPlayer mediaPlayer = new MediaPlayer();
        this.player = mediaPlayer;
        mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda11
            @Override // android.media.MediaPlayer.OnCompletionListener
            public final void onCompletion(MediaPlayer mediaPlayer2) {
                this.f$0.m۳۸۲lambda$onCreate$0$comsparkSparkMusicService(mediaPlayer2);
            }
        });
        this.player.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda4
            @Override // android.media.MediaPlayer.OnPreparedListener
            public final void onPrepared(MediaPlayer mediaPlayer2) {
                this.f$0.m۳۸۳lambda$onCreate$1$comsparkSparkMusicService(mediaPlayer2);
            }
        });
        this.player.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda5
            @Override // android.media.MediaPlayer.OnErrorListener
            public final boolean onError(MediaPlayer mediaPlayer2, int i, int i2) {
                return this.f$0.m۳۸۴lambda$onCreate$2$comsparkSparkMusicService(mediaPlayer2, i, i2);
            }
        });
        MediaSessionCompat mediaSessionCompat = new MediaSessionCompat(this, "SparkMusic");
        this.session = mediaSessionCompat;
        mediaSessionCompat.setCallback(new MediaSessionCompat.Callback() { // from class: com.spark.SparkMusicService.1
            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlay() {
                SparkMusicService.this.togglePlay();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPause() {
                SparkMusicService.this.togglePlay();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSkipToNext() {
                SparkMusicService.this.playNext();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSkipToPrevious() {
                SparkMusicService.this.playPrev();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onStop() {
                SparkMusicService.this.stopEverything();
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onSeekTo(long j) {
                SparkMusicService.this.seekTo((int) j);
            }
        });
        this.session.setActive(true);
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۲lambda$onCreate$0$comsparkSparkMusicService(MediaPlayer mediaPlayer) {
        playNext();
    }

    /* JADX INFO: renamed from: lambda$onCreate$1$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۳lambda$onCreate$1$comsparkSparkMusicService(MediaPlayer mediaPlayer) {
        this.prepared = true;
        mediaPlayer.start();
        updateSession(true);
        postProgress();
        broadcastState();
        updateNotification();
    }

    /* JADX INFO: renamed from: lambda$onCreate$2$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ boolean m۳۸۴lambda$onCreate$2$comsparkSparkMusicService(MediaPlayer mediaPlayer, int i, int i2) {
        playNext();
        return true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        startForeground(NOTIF_ID, buildNotification());
        if (intent != null && intent.getAction() != null) {
            String action = intent.getAction();
            action.hashCode();
            switch (action) {
                case "com.spark.music.PLAY_QUERY":
                    String stringExtra = intent.getStringExtra(SearchIntents.EXTRA_QUERY);
                    if (stringExtra != null && !stringExtra.trim().isEmpty()) {
                        searchAndPlay(stringExtra.trim());
                        break;
                    }
                    break;
                case "com.spark.music.TOGGLE":
                    togglePlay();
                    break;
                case "com.spark.music.NEXT":
                    playNext();
                    break;
                case "com.spark.music.PREV":
                    playPrev();
                    break;
                case "com.spark.music.SEEK":
                    seekTo(intent.getIntExtra("pos", 0));
                    break;
                case "com.spark.music.STOP":
                    stopEverything();
                    break;
            }
        }
        return 2;
    }

    private void searchAndPlay(final String str) {
        this.executor.execute(new Runnable() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۵lambda$searchAndPlay$3$comsparkSparkMusicService(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$searchAndPlay$3$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۵lambda$searchAndPlay$3$comsparkSparkMusicService(String str) {
        try {
            if (this.audiusHost == null) {
                this.audiusHost = resolveHost();
            }
            if (this.audiusHost == null) {
                return;
            }
            List<Track> listSearchTracks = searchTracks(str);
            if (listSearchTracks.isEmpty()) {
                return;
            }
            synchronized (this.queue) {
                this.queue.clear();
                this.queue.addAll(listSearchTracks);
                this.index = 0;
            }
            this.main.post(new Runnable() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.playCurrent();
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private String resolveHost() {
        try {
            Response responseExecute = this.http.newCall(new Request.Builder().url("https://api.audius.co").build()).execute();
            try {
                String strString = responseExecute.body() != null ? responseExecute.body().string() : null;
                if (strString == null) {
                    if (responseExecute != null) {
                        responseExecute.close();
                    }
                    return null;
                }
                JSONArray jSONArrayOptJSONArray = new JSONObject(strString).optJSONArray("data");
                if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0) {
                    if (responseExecute != null) {
                        responseExecute.close();
                    }
                    return null;
                }
                int i = 1;
                if (jSONArrayOptJSONArray.length() <= 1) {
                    i = 0;
                }
                String string = jSONArrayOptJSONArray.getString(i);
                if (responseExecute != null) {
                    responseExecute.close();
                }
                return string;
            } catch (Throwable th) {
                if (responseExecute != null) {
                    try {
                        responseExecute.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private List<Track> searchTracks(String str) {
        ArrayList arrayList = new ArrayList();
        try {
            Response responseExecute = this.http.newCall(new Request.Builder().url(this.audiusHost + "/v1/tracks/search?query=" + URLEncoder.encode(str, Key.STRING_CHARSET_NAME) + "&app_name=Spark").build()).execute();
            try {
                String strString = responseExecute.body() != null ? responseExecute.body().string() : null;
                if (strString == null) {
                    if (responseExecute != null) {
                        responseExecute.close();
                    }
                    return arrayList;
                }
                JSONArray jSONArrayOptJSONArray = new JSONObject(strString).optJSONArray("data");
                if (jSONArrayOptJSONArray == null) {
                    if (responseExecute != null) {
                        responseExecute.close();
                    }
                    return arrayList;
                }
                for (int i = 0; i < jSONArrayOptJSONArray.length() && i < 25; i++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i);
                    if (jSONObject.optBoolean("is_streamable", true)) {
                        Track track = new Track();
                        track.id = jSONObject.optString("id");
                        track.title = jSONObject.optString("title", "Track");
                        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("user");
                        String strOptString = "";
                        track.artist = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("name", "") : "";
                        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("artwork");
                        if (jSONObjectOptJSONObject2 != null) {
                            strOptString = jSONObjectOptJSONObject2.optString("480x480", jSONObjectOptJSONObject2.optString("150x150", ""));
                        }
                        track.artworkUrl = strOptString;
                        track.streamUrl = this.audiusHost + "/v1/tracks/" + track.id + "/stream?app_name=" + APP_NAME;
                        arrayList.add(track);
                    }
                }
                if (responseExecute != null) {
                    responseExecute.close();
                }
                return arrayList;
            } catch (Throwable th) {
                if (responseExecute != null) {
                    try {
                        responseExecute.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception unused) {
        }
        return arrayList;
    }

    private Track current() {
        synchronized (this.queue) {
            int i = this.index;
            if (i >= 0 && i < this.queue.size()) {
                return this.queue.get(this.index);
            }
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playCurrent() {
        Track trackCurrent = current();
        if (trackCurrent == null) {
            return;
        }
        this.prepared = false;
        this.currentArt = null;
        try {
            this.player.reset();
            this.player.setAudioStreamType(3);
            this.player.setDataSource(trackCurrent.streamUrl);
            this.player.prepareAsync();
        } catch (Exception e) {
            e.printStackTrace();
        }
        updateSession(false);
        broadcastState();
        updateNotification();
        loadArt(trackCurrent.artworkUrl);
    }

    private void loadArt(final String str) {
        if (str == null || str.isEmpty()) {
            return;
        }
        this.executor.execute(new Runnable() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۱lambda$loadArt$5$comsparkSparkMusicService(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$loadArt$5$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۱lambda$loadArt$5$comsparkSparkMusicService(String str) {
        try {
            Response responseExecute = this.http.newCall(new Request.Builder().url(str).build()).execute();
            try {
                if (responseExecute.body() == null) {
                    if (responseExecute != null) {
                        responseExecute.close();
                        return;
                    }
                    return;
                }
                byte[] bArrBytes = responseExecute.body().bytes();
                Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrBytes, 0, bArrBytes.length);
                if (bitmapDecodeByteArray != null) {
                    this.currentArt = bitmapDecodeByteArray;
                    this.main.post(new Runnable() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda6
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۳۸۰lambda$loadArt$4$comsparkSparkMusicService();
                        }
                    });
                }
                if (responseExecute != null) {
                    responseExecute.close();
                }
            } catch (Throwable th) {
                if (responseExecute != null) {
                    try {
                        responseExecute.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: lambda$loadArt$4$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۰lambda$loadArt$4$comsparkSparkMusicService() {
        updateSession(this.player.isPlaying());
        updateNotification();
        broadcastState();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playNext() {
        synchronized (this.queue) {
            if (this.queue.isEmpty()) {
                return;
            }
            this.index = (this.index + 1) % this.queue.size();
            playCurrent();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playPrev() {
        synchronized (this.queue) {
            if (this.queue.isEmpty()) {
                return;
            }
            this.index = ((this.index - 1) + this.queue.size()) % this.queue.size();
            playCurrent();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void togglePlay() {
        if (this.player == null || !this.prepared) {
            return;
        }
        try {
            if (this.player.isPlaying()) {
                this.player.pause();
            } else {
                this.player.start();
            }
        } catch (Exception unused) {
        }
        updateSession(this.player.isPlaying());
        broadcastState();
        updateNotification();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void seekTo(int i) {
        try {
            if (this.prepared) {
                this.player.seekTo(i);
            }
        } catch (Exception unused) {
        }
        broadcastState();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopEverything() {
        try {
            MediaPlayer mediaPlayer = this.player;
            if (mediaPlayer != null) {
                mediaPlayer.stop();
            }
        } catch (Exception unused) {
        }
        this.prepared = false;
        this.main.post(new Runnable() { // from class: com.spark.SparkMusicService$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۸۶lambda$stopEverything$6$comsparkSparkMusicService();
            }
        });
        stopForeground(true);
        stopSelf();
    }

    /* JADX INFO: renamed from: lambda$stopEverything$6$com-spark-SparkMusicService, reason: not valid java name */
    /* synthetic */ void m۳۸۶lambda$stopEverything$6$comsparkSparkMusicService() {
        Intent intent = new Intent(ACTION_MUSIC_STATE);
        intent.setPackage(getPackageName());
        intent.putExtra("closed", true);
        sendBroadcast(intent);
    }

    private void updateSession(boolean z) {
        Track trackCurrent = current();
        MediaMetadataCompat.Builder builder = new MediaMetadataCompat.Builder();
        if (trackCurrent != null) {
            builder.putString(MediaMetadataCompat.METADATA_KEY_TITLE, trackCurrent.title);
            builder.putString(MediaMetadataCompat.METADATA_KEY_ARTIST, trackCurrent.artist);
        }
        Bitmap bitmap = this.currentArt;
        if (bitmap != null) {
            builder.putBitmap(MediaMetadataCompat.METADATA_KEY_ALBUM_ART, bitmap);
        }
        long currentPosition = 0;
        try {
            builder.putLong(MediaMetadataCompat.METADATA_KEY_DURATION, this.prepared ? this.player.getDuration() : 0L);
        } catch (Exception unused) {
        }
        this.session.setMetadata(builder.build());
        int i = z ? 3 : 2;
        try {
            if (this.prepared) {
                currentPosition = this.player.getCurrentPosition();
            }
        } catch (Exception unused2) {
        }
        this.session.setPlaybackState(new PlaybackStateCompat.Builder().setActions(823L).setState(i, currentPosition, 1.0f).build());
    }

    private void postProgress() {
        this.main.removeCallbacks(this.progressRunnable);
        this.main.post(this.progressRunnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void broadcastState() {
        boolean z;
        int currentPosition;
        int duration;
        Track trackCurrent = current();
        Intent intent = new Intent(ACTION_MUSIC_STATE);
        intent.setPackage(getPackageName());
        intent.putExtra("title", trackCurrent != null ? trackCurrent.title : "");
        intent.putExtra("artist", trackCurrent != null ? trackCurrent.artist : "");
        intent.putExtra("artwork", trackCurrent != null ? trackCurrent.artworkUrl : "");
        boolean z2 = true;
        try {
            MediaPlayer mediaPlayer = this.player;
            z = mediaPlayer != null && mediaPlayer.isPlaying();
        } catch (Exception unused) {
        }
        try {
            currentPosition = this.prepared ? this.player.getCurrentPosition() : 0;
        } catch (Exception unused2) {
        }
        try {
            duration = this.prepared ? this.player.getDuration() : 0;
        } catch (Exception unused3) {
        }
        intent.putExtra("playing", z);
        intent.putExtra("position", currentPosition);
        intent.putExtra("duration", duration);
        synchronized (this.queue) {
            if (this.queue.size() <= 1) {
                z2 = false;
            }
            intent.putExtra("hasQueue", z2);
        }
        sendBroadcast(intent);
    }

    private PendingIntent actionIntent(String str) {
        return PendingIntent.getService(this, str.hashCode(), new Intent(this, (Class<?>) SparkMusicService.class).setAction(str), 201326592);
    }

    private Notification buildNotification() {
        boolean z;
        Track trackCurrent = current();
        try {
            MediaPlayer mediaPlayer = this.player;
            z = mediaPlayer != null && mediaPlayer.isPlaying();
        } catch (Exception unused) {
        }
        Intent intent = new Intent(this, (Class<?>) HomeActivity.class);
        intent.addFlags(268435456);
        NotificationCompat.Builder builderAddAction = new NotificationCompat.Builder(this, CHANNEL_ID).setContentTitle(trackCurrent != null ? trackCurrent.title : "Spark Music").setContentText(trackCurrent != null ? trackCurrent.artist : "").setSmallIcon(R.mipmap.ic_launcher).setLargeIcon(this.currentArt).setContentIntent(PendingIntent.getActivity(this, 0, intent, 67108864 | 134217728)).setVisibility(1).setOngoing(z).setOnlyAlertOnce(true).addAction(android.R.drawable.ic_media_previous, "prev", actionIntent(ACTION_PREV)).addAction(z ? android.R.drawable.ic_media_pause : android.R.drawable.ic_media_play, "toggle", actionIntent(ACTION_TOGGLE)).addAction(android.R.drawable.ic_media_next, "next", actionIntent(ACTION_NEXT)).addAction(android.R.drawable.ic_menu_close_clear_cancel, "close", actionIntent(ACTION_STOP));
        builderAddAction.setStyle(new androidx.media.app.NotificationCompat.MediaStyle().setMediaSession(this.session.getSessionToken()).setShowActionsInCompactView(0, 1, 2).setShowCancelButton(true).setCancelButtonIntent(actionIntent(ACTION_STOP)));
        return builderAddAction.build();
    }

    private void updateNotification() {
        NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.notify(NOTIF_ID, buildNotification());
        }
    }

    private void createChannel() {
        NotificationManager notificationManager;
        if (Build.VERSION.SDK_INT < 26 || (notificationManager = (NotificationManager) getSystemService("notification")) == null || notificationManager.getNotificationChannel(CHANNEL_ID) != null) {
            return;
        }
        NotificationChannel notificationChannelM = FileUtil$$ExternalSyntheticApiModelOutline0.m(CHANNEL_ID, "Spark Music", 2);
        notificationChannelM.setShowBadge(false);
        notificationManager.createNotificationChannel(notificationChannelM);
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        this.main.removeCallbacks(this.progressRunnable);
        try {
            MediaPlayer mediaPlayer = this.player;
            if (mediaPlayer != null) {
                mediaPlayer.release();
                this.player = null;
            }
        } catch (Exception unused) {
        }
        try {
            MediaSessionCompat mediaSessionCompat = this.session;
            if (mediaSessionCompat != null) {
                mediaSessionCompat.setActive(false);
                this.session.release();
            }
        } catch (Exception unused2) {
        }
        this.executor.shutdownNow();
    }
}
