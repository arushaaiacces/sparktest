package com.spark;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;
import android.widget.TextView;
import androidx.core.text.util.LocalePreferences;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.HttpUrl;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class SparkAccessibilityService extends AccessibilityService {
    private static final int MAX_STEPS = 50;
    private static SparkAccessibilityService instance;
    private Call currentCall;
    private AgentCallback currentCallback;
    private View floatingOverlayView;
    private MediaPlayer overlayVideoPlayer;
    private TextView tvOverlayStatus;
    private WindowManager windowManager;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final OkHttpClient httpClient = new OkHttpClient();
    private final SparseArray<AccessibilityNodeInfo> screenNodeMap = new SparseArray<>();
    private int elementIdCounter = 1;
    private String currentGoal = "";
    private final List<String> actionHistory = new ArrayList();
    private int agentStepCounter = 0;
    private volatile boolean agentActive = false;
    private final Runnable stepRunnable = new Runnable() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda10
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.executeAgentNextStep();
        }
    };

    public interface AgentCallback {
        void onComplete(String str);

        void onStatus(String str);
    }

    @Override // android.accessibilityservice.AccessibilityService
    public void onAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
    }

    private static class NodeMeta {
        final Rect bounds;
        final boolean isEditable;
        final String viewId;

        NodeMeta(Rect rect, String str, boolean z) {
            this.bounds = rect;
            this.viewId = str;
            this.isEditable = z;
        }
    }

    @Override // android.accessibilityservice.AccessibilityService
    public void onServiceConnected() {
        super.onServiceConnected();
        instance = this;
    }

    private void showFloatingOverlay() {
        this.mainHandler.post(new Runnable() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۷۶lambda$showFloatingOverlay$1$comsparkSparkAccessibilityService();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showFloatingOverlay$1$com-spark-SparkAccessibilityService, reason: not valid java name */
    /* synthetic */ void m۳۷۶lambda$showFloatingOverlay$1$comsparkSparkAccessibilityService() {
        if (this.floatingOverlayView != null) {
            return;
        }
        this.windowManager = (WindowManager) getSystemService("window");
        View viewInflate = LayoutInflater.from(this).inflate(R.layout.floating_agent_overlay, (ViewGroup) null);
        this.floatingOverlayView = viewInflate;
        this.tvOverlayStatus = (TextView) viewInflate.findViewById(R.id.overlayTvStatus);
        TextureView textureView = (TextureView) this.floatingOverlayView.findViewById(R.id.overlayVideoBall);
        View viewFindViewById = this.floatingOverlayView.findViewById(R.id.overlayBtnClose);
        final boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(getSharedPreferences("sh", 0).getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۷۵lambda$showFloatingOverlay$0$comsparkSparkAccessibilityService(zEquals, view);
            }
        });
        setupOverlayVideo(textureView);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, 2032, 296, -3);
        layoutParams.gravity = 49;
        layoutParams.y = 70;
        try {
            this.windowManager.addView(this.floatingOverlayView, layoutParams);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: lambda$showFloatingOverlay$0$com-spark-SparkAccessibilityService, reason: not valid java name */
    /* synthetic */ void m۳۷۵lambda$showFloatingOverlay$0$comsparkSparkAccessibilityService(boolean z, View view) {
        finishAgent(z ? "عملیات توسط کاربر لغو شد." : "Task cancelled by user.");
    }

    private void updateFloatingText(final String str) {
        this.mainHandler.post(new Runnable() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۷۷lambda$updateFloatingText$2$comsparkSparkAccessibilityService(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$updateFloatingText$2$com-spark-SparkAccessibilityService, reason: not valid java name */
    /* synthetic */ void m۳۷۷lambda$updateFloatingText$2$comsparkSparkAccessibilityService(String str) {
        TextView textView = this.tvOverlayStatus;
        if (textView != null) {
            textView.setText(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideFloatingOverlay() {
        this.mainHandler.post(new Runnable() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۷۴lambda$hideFloatingOverlay$3$comsparkSparkAccessibilityService();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$hideFloatingOverlay$3$com-spark-SparkAccessibilityService, reason: not valid java name */
    /* synthetic */ void m۳۷۴lambda$hideFloatingOverlay$3$comsparkSparkAccessibilityService() {
        WindowManager windowManager;
        MediaPlayer mediaPlayer = this.overlayVideoPlayer;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.stop();
                this.overlayVideoPlayer.release();
            } catch (Exception unused) {
            }
            this.overlayVideoPlayer = null;
        }
        View view = this.floatingOverlayView;
        if (view == null || (windowManager = this.windowManager) == null) {
            return;
        }
        try {
            windowManager.removeView(view);
        } catch (Exception unused2) {
        }
        this.floatingOverlayView = null;
    }

    private void setupOverlayVideo(TextureView textureView) {
        textureView.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() { // from class: com.spark.SparkAccessibilityService.1
            @Override // android.view.TextureView.SurfaceTextureListener
            public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
                return true;
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
                try {
                    String string = SparkAccessibilityService.this.getSharedPreferences("sh", 0).getString("model", "a");
                    File cachedAssetFile = SparkAccessibilityService.this.getCachedAssetFile("sc/" + string, "video_" + string + ".mp4");
                    if (cachedAssetFile == null || !cachedAssetFile.exists()) {
                        return;
                    }
                    SparkAccessibilityService.this.overlayVideoPlayer = new MediaPlayer();
                    SparkAccessibilityService.this.overlayVideoPlayer.setDataSource(cachedAssetFile.getAbsolutePath());
                    SparkAccessibilityService.this.overlayVideoPlayer.setSurface(new Surface(surfaceTexture));
                    SparkAccessibilityService.this.overlayVideoPlayer.setLooping(true);
                    SparkAccessibilityService.this.overlayVideoPlayer.setVolume(0.0f, 0.0f);
                    SparkAccessibilityService.this.overlayVideoPlayer.setOnPreparedListener(new BaseAssistantActivity$3$$ExternalSyntheticLambda0());
                    SparkAccessibilityService.this.overlayVideoPlayer.prepareAsync();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File getCachedAssetFile(String str, String str2) {
        InputStream inputStreamOpen;
        File file = new File(getCacheDir(), str2);
        if (file.exists() && file.length() > 0) {
            return file;
        }
        try {
            try {
                inputStreamOpen = getAssets().open(str);
            } catch (Exception unused) {
                inputStreamOpen = getAssets().open(str.replace("sc/", ""));
            }
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStreamOpen.read(bArr);
                    if (i == -1) {
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        inputStreamOpen.close();
                        return file;
                    }
                    fileOutputStream.write(bArr, 0, i);
                    return null;
                }
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    @Override // android.accessibilityservice.AccessibilityService
    public void onInterrupt() {
        instance = null;
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        instance = null;
        return super.onUnbind(intent);
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        hideFloatingOverlay();
        instance = null;
    }

    public static SparkAccessibilityService getInstance() {
        return instance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isPersianPref() {
        return LocalePreferences.CalendarType.PERSIAN.equals(getSharedPreferences("sh", 0).getString("s_language", LocalePreferences.CalendarType.PERSIAN));
    }

    public void startAutonomousAgent(String str, AgentCallback agentCallback) {
        this.currentGoal = str;
        this.currentCallback = agentCallback;
        this.actionHistory.clear();
        this.agentStepCounter = 0;
        this.agentActive = true;
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(getSharedPreferences("sh", 0).getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        showFloatingOverlay();
        if (agentCallback != null) {
            agentCallback.onStatus(zEquals ? "در حال آماده\u200cسازی..." : "Preparing...");
        }
        StringBuilder sb = zEquals ? new StringBuilder("در حال اجرای: ") : new StringBuilder("Executing: ");
        sb.append(str);
        updateFloatingText(sb.toString());
        executeAgentNextStep();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void executeAgentNextStep() {
        if (this.agentActive) {
            int i = this.agentStepCounter + 1;
            this.agentStepCounter = i;
            if (i > 50) {
                finishAgent(isPersianPref() ? "تعداد گام\u200cها بیش از حد مجاز شد." : "Exceeded the maximum number of steps.");
                return;
            }
            AccessibilityNodeInfo activeApplicationRoot = getActiveApplicationRoot();
            String string = (activeApplicationRoot == null || activeApplicationRoot.getPackageName() == null) ? "Unknown" : activeApplicationRoot.getPackageName().toString();
            String strSerializeCurrentScreen = serializeCurrentScreen(activeApplicationRoot);
            AgentCallback agentCallback = this.currentCallback;
            if (agentCallback != null) {
                agentCallback.onStatus(isPersianPref() ? "در حال بررسی صفحه..." : "Analyzing the screen...");
            }
            sendStateToAgentBackend(string, strSerializeCurrentScreen);
        }
    }

    private void traverseAndIndexNode(AccessibilityNodeInfo accessibilityNodeInfo, StringBuilder sb, int i) {
        String string;
        if (accessibilityNodeInfo == null || i > 35) {
            return;
        }
        String viewIdResourceName = accessibilityNodeInfo.getViewIdResourceName();
        if (viewIdResourceName == null || !(viewIdResourceName.contains("overlay") || viewIdResourceName.contains("floatingRoot"))) {
            CharSequence text = accessibilityNodeInfo.getText();
            CharSequence contentDescription = accessibilityNodeInfo.getContentDescription();
            boolean zIsClickable = accessibilityNodeInfo.isClickable();
            boolean zIsEditable = accessibilityNodeInfo.isEditable();
            if (zIsClickable || zIsEditable || ((text != null && text.length() > 0) || ((contentDescription != null && contentDescription.length() > 0) || (viewIdResourceName != null && viewIdResourceName.length() > 0)))) {
                int i2 = this.elementIdCounter;
                this.elementIdCounter = i2 + 1;
                this.screenNodeMap.put(i2, accessibilityNodeInfo);
                if (text != null) {
                    string = text.toString();
                } else {
                    string = contentDescription != null ? contentDescription.toString() : "";
                }
                String strTrim = string.replace("\n", " ").trim();
                sb.append("[");
                sb.append(i2);
                sb.append("] ");
                sb.append(accessibilityNodeInfo.getClassName() != null ? accessibilityNodeInfo.getClassName().toString().replace("android.widget.", "") : "View");
                if (viewIdResourceName != null && !viewIdResourceName.isEmpty()) {
                    if (viewIdResourceName.contains(":id/")) {
                        viewIdResourceName = viewIdResourceName.substring(viewIdResourceName.indexOf(":id/") + 4);
                    }
                    sb.append(" (id: ");
                    sb.append(viewIdResourceName);
                    sb.append(")");
                }
                if (!strTrim.isEmpty()) {
                    sb.append(" \"");
                    sb.append(strTrim);
                    sb.append("\"");
                }
                if (zIsClickable) {
                    sb.append(" (clickable)");
                }
                if (zIsEditable) {
                    sb.append(" (editable)");
                }
                sb.append("\n");
            }
            for (int i3 = 0; i3 < accessibilityNodeInfo.getChildCount(); i3++) {
                AccessibilityNodeInfo child = accessibilityNodeInfo.getChild(i3);
                if (child != null) {
                    traverseAndIndexNode(child, sb, i + 1);
                }
            }
        }
    }

    private AccessibilityNodeInfo getActiveApplicationRoot() {
        AccessibilityNodeInfo root;
        AccessibilityNodeInfo rootInActiveWindow = getRootInActiveWindow();
        if (rootInActiveWindow != null) {
            return rootInActiveWindow;
        }
        List<AccessibilityWindowInfo> windows = getWindows();
        if (windows == null) {
            return null;
        }
        for (AccessibilityWindowInfo accessibilityWindowInfo : windows) {
            if (accessibilityWindowInfo.getType() == 1 && (root = accessibilityWindowInfo.getRoot()) != null) {
                return root;
            }
        }
        return null;
    }

    private void sendStateToAgentBackend(String str, String str2) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("goal", this.currentGoal);
            jSONObject.put("current_app", str);
            jSONObject.put("elements", str2);
            jSONObject.put("history", new JSONArray((Collection) this.actionHistory));
            jSONObject.put("installed_apps", getInstalledAppsJson());
            Call callNewCall = this.httpClient.newCall(new Request.Builder().url("https://litebase.ir/assistant/agent.php").post(RequestBody.create(jSONObject.toString(), MediaType.parse("application/json; charset=utf-8"))).build());
            this.currentCall = callNewCall;
            callNewCall.enqueue(new AnonymousClass2());
        } catch (Exception unused) {
            finishAgent(isPersianPref() ? "خطای سیستمی." : "System error.");
        }
    }

    /* JADX INFO: renamed from: com.spark.SparkAccessibilityService$2, reason: invalid class name */
    class AnonymousClass2 implements Callback {
        AnonymousClass2() {
        }

        @Override // okhttp3.Callback
        public void onFailure(Call call, IOException iOException) {
            if (SparkAccessibilityService.this.agentActive) {
                SparkAccessibilityService.this.finishAgent(LocalePreferences.CalendarType.PERSIAN.equals(SparkAccessibilityService.this.getSharedPreferences("sh", 0).getString("s_language", LocalePreferences.CalendarType.PERSIAN)) ? "خطا در ارتباط با سرور." : "Server connection error.");
            }
        }

        @Override // okhttp3.Callback
        public void onResponse(Call call, Response response) throws IOException {
            if (SparkAccessibilityService.this.agentActive) {
                if (!response.isSuccessful() || response.body() == null) {
                    SparkAccessibilityService.this.mainHandler.post(new Runnable() { // from class: com.spark.SparkAccessibilityService$2$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۳۷۹lambda$onResponse$1$comsparkSparkAccessibilityService$2();
                        }
                    });
                } else {
                    final String strString = response.body().string();
                    SparkAccessibilityService.this.mainHandler.post(new Runnable() { // from class: com.spark.SparkAccessibilityService$2$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۳۷۸lambda$onResponse$0$comsparkSparkAccessibilityService$2(strString);
                        }
                    });
                }
            }
        }

        /* JADX INFO: renamed from: lambda$onResponse$0$com-spark-SparkAccessibilityService$2, reason: not valid java name */
        /* synthetic */ void m۳۷۸lambda$onResponse$0$comsparkSparkAccessibilityService$2(String str) {
            SparkAccessibilityService.this.handleAgentDecision(str);
        }

        /* JADX INFO: renamed from: lambda$onResponse$1$com-spark-SparkAccessibilityService$2, reason: not valid java name */
        /* synthetic */ void m۳۷۹lambda$onResponse$1$comsparkSparkAccessibilityService$2() {
            SparkAccessibilityService sparkAccessibilityService = SparkAccessibilityService.this;
            sparkAccessibilityService.finishAgent(sparkAccessibilityService.isPersianPref() ? "پاسخ نامعتبر از مدل." : "Invalid response from the model.");
        }
    }

    private void launchAppByPackage(String str) {
        if (str == null || str.trim().isEmpty()) {
            return;
        }
        try {
            Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(str.trim());
            if (launchIntentForPackage != null) {
                launchIntentForPackage.addFlags(270532608);
                startActivity(launchIntentForPackage);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private JSONArray getInstalledAppsJson() {
        try {
            JSONArray jSONArray = new JSONArray(getSharedPreferences("sh", 0).getString("apps", HttpUrl.PATH_SEGMENT_ENCODE_SET_URI));
            if (jSONArray.length() > 0) {
                return jSONArray;
            }
        } catch (Exception unused) {
        }
        JSONArray jSONArray2 = new JSONArray();
        try {
            PackageManager packageManager = getPackageManager();
            Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
            intent.addCategory("android.intent.category.LAUNCHER");
            for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(intent, 0)) {
                if (resolveInfo.activityInfo != null) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("name", resolveInfo.loadLabel(packageManager).toString());
                    jSONObject.put("package", resolveInfo.activityInfo.packageName);
                    jSONArray2.put(jSONObject);
                }
            }
        } catch (Exception unused2) {
        }
        return jSONArray2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x009a  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public void handleAgentDecision(String str) {
        byte b;
        String lowerCase = "";
        if (this.agentActive) {
            try {
                JSONObject jSONObject = new JSONObject(str);
                String strOptString = jSONObject.optString("action", "finish");
                String strOptString2 = jSONObject.optString("thought", "");
                this.actionHistory.add("[" + this.agentStepCounter + "] " + strOptString + ": " + strOptString2);
                if (!strOptString2.isEmpty()) {
                    updateFloatingText(strOptString2);
                    AgentCallback agentCallback = this.currentCallback;
                    if (agentCallback != null) {
                        agentCallback.onStatus(strOptString2);
                    }
                }
                switch (strOptString.hashCode()) {
                    case -1274442605:
                        if (!strOptString.equals("finish")) {
                            b = -1;
                        } else {
                            b = 5;
                        }
                        break;
                    case -907680051:
                        if (!strOptString.equals("scroll")) {
                            b = -1;
                        } else {
                            b = 2;
                        }
                        break;
                    case -504325460:
                        if (!strOptString.equals("open_app")) {
                            b = -1;
                        } else {
                            b = 3;
                        }
                        break;
                    case 3575610:
                        if (!strOptString.equals("type")) {
                            b = -1;
                        } else {
                            b = 1;
                        }
                        break;
                    case 94750088:
                        if (!strOptString.equals("click")) {
                            b = -1;
                        } else {
                            b = 0;
                        }
                        break;
                    case 2102494577:
                        if (!strOptString.equals("navigate")) {
                            b = -1;
                        } else {
                            b = 4;
                        }
                        break;
                    default:
                        b = -1;
                        break;
                }
                if (b == 0) {
                    int iOptInt = jSONObject.optInt("element_id", -1);
                    if (!performGuaranteedClick(iOptInt)) {
                        this.actionHistory.add("Notice: Element " + iOptInt + " was not responsive.");
                    }
                    scheduleNextStep(950L);
                    return;
                }
                if (b == 1) {
                    performTypeById(jSONObject.optInt("element_id", -1), jSONObject.optString("text", ""));
                    scheduleNextStep(800L);
                    return;
                }
                if (b == 2) {
                    if ("down".equalsIgnoreCase(jSONObject.optString("direction", "down"))) {
                        scrollDown();
                    } else {
                        scrollUp();
                    }
                    scheduleNextStep(900L);
                    return;
                }
                if (b != 3) {
                    if (b != 4) {
                        finishAgent(jSONObject.optString("message", isPersianPref() ? "تسک انجام شد." : "Task completed."));
                        return;
                    }
                    if ("home".equalsIgnoreCase(jSONObject.optString("button", "back"))) {
                        goHome();
                    } else {
                        goBack();
                    }
                    scheduleNextStep(800L);
                    return;
                }
                String strOptString3 = jSONObject.optString("package_name", "");
                if (strOptString3.isEmpty()) {
                    strOptString3 = jSONObject.optString("app_name", "");
                }
                if (strOptString2.isEmpty()) {
                    strOptString2 = isPersianPref() ? "در حال باز کردن برنامه..." : "Opening the app...";
                }
                updateFloatingText(strOptString2);
                AccessibilityNodeInfo activeApplicationRoot = getActiveApplicationRoot();
                if (activeApplicationRoot != null && activeApplicationRoot.getPackageName() != null) {
                    lowerCase = activeApplicationRoot.getPackageName().toString().toLowerCase();
                }
                if (!lowerCase.isEmpty() && lowerCase.equalsIgnoreCase(strOptString3)) {
                    scheduleNextStep(1000L);
                } else {
                    launchAppByPackage(strOptString3);
                    scheduleNextStep(2300L);
                }
            } catch (Exception unused) {
                finishAgent(isPersianPref() ? "خطا در پردازش دستور هوش مصنوعی." : "Error processing the AI command.");
            }
        }
    }

    private void scheduleNextStep(long j) {
        if (this.agentActive) {
            this.mainHandler.removeCallbacks(this.stepRunnable);
            this.mainHandler.postDelayed(this.stepRunnable, j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishAgent(String str) {
        boolean z = this.agentActive;
        this.agentActive = false;
        this.mainHandler.removeCallbacks(this.stepRunnable);
        Call call = this.currentCall;
        if (call != null) {
            try {
                call.cancel();
            } catch (Exception unused) {
            }
            this.currentCall = null;
        }
        if (z || this.currentCallback != null) {
            updateFloatingText(str);
            AgentCallback agentCallback = this.currentCallback;
            if (agentCallback != null) {
                agentCallback.onComplete(str);
                this.currentCallback = null;
            }
            this.mainHandler.postDelayed(new Runnable() { // from class: com.spark.SparkAccessibilityService$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.hideFloatingOverlay();
                }
            }, 2200L);
        }
    }

    private String normalizeAppName(String str) {
        if (str == null) {
            return "";
        }
        String lowerCase = str.trim().toLowerCase();
        lowerCase.hashCode();
        switch (lowerCase) {
            case "تلگرام":
                return "telegram";
            case "توییتر":
            case "ایکس":
                return "twitter";
            case "اینستا":
            case "اینستاگرام":
                return "instagram";
            case "روبیکا":
                return "rubika";
            case "یوتیوب":
                return "youtube";
            case "بله":
                return "bale";
            case "ایتا":
                return "eitaa";
            case "سروش":
                return "soroush";
            case "کروم":
                return "chrome";
            case "واتساپ":
            case "واتس‌اپ":
                return "whatsapp";
            case "تنظیمات":
                return "settings";
            default:
                return lowerCase;
        }
    }

    private String serializeCurrentScreen(AccessibilityNodeInfo accessibilityNodeInfo) {
        this.screenNodeMap.clear();
        this.elementIdCounter = 1;
        if (accessibilityNodeInfo == null) {
            return "[1] View \"Loading screen...\" (clickable)";
        }
        StringBuilder sb = new StringBuilder();
        traverseAndIndexNode(accessibilityNodeInfo, sb, 0);
        if (sb.length() == 0) {
            sb.append("[1] View \"Loading screen...\" (clickable)\n");
        }
        return sb.toString();
    }

    private boolean performGuaranteedClick(int i) {
        AccessibilityNodeInfo accessibilityNodeInfo = this.screenNodeMap.get(i);
        if (accessibilityNodeInfo == null) {
            return false;
        }
        if (accessibilityNodeInfo.isClickable() && accessibilityNodeInfo.performAction(16)) {
            return true;
        }
        for (AccessibilityNodeInfo parent = accessibilityNodeInfo.getParent(); parent != null; parent = parent.getParent()) {
            if (parent.isClickable() && parent.performAction(16)) {
                return true;
            }
        }
        Rect rect = new Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        if (rect.width() <= 0 || rect.height() <= 0) {
            return false;
        }
        tapAtScreenCoordinates(rect.centerX(), rect.centerY());
        return true;
    }

    private void tapAtScreenCoordinates(float f, float f2) {
        if (Build.VERSION.SDK_INT >= 24) {
            Path path = new Path();
            path.moveTo(f, f2);
            GestureDescription.Builder builderM = FileUtil$$ExternalSyntheticApiModelOutline0.m();
            builderM.addStroke(FileUtil$$ExternalSyntheticApiModelOutline0.m(path, 0L, 80L));
            dispatchGesture(builderM.build(), null, null);
        }
    }

    private boolean performTypeById(int i, String str) {
        AccessibilityNodeInfo rootInActiveWindow;
        AccessibilityNodeInfo accessibilityNodeInfoFindFocus = this.screenNodeMap.get(i);
        if (accessibilityNodeInfoFindFocus == null && (rootInActiveWindow = getRootInActiveWindow()) != null) {
            accessibilityNodeInfoFindFocus = rootInActiveWindow.findFocus(1);
        }
        if (accessibilityNodeInfoFindFocus == null) {
            return false;
        }
        accessibilityNodeInfoFindFocus.performAction(1);
        accessibilityNodeInfoFindFocus.performAction(16);
        Bundle bundle = new Bundle();
        bundle.putCharSequence(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, str);
        boolean zPerformAction = accessibilityNodeInfoFindFocus.performAction(2097152, bundle);
        if (!zPerformAction) {
            try {
                ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
                if (clipboardManager != null) {
                    clipboardManager.setPrimaryClip(ClipData.newPlainText("text", str));
                    accessibilityNodeInfoFindFocus.performAction(32768);
                }
            } catch (Exception unused) {
            }
        }
        return zPerformAction;
    }

    private AccessibilityNodeInfo findNodeByBounds(AccessibilityNodeInfo accessibilityNodeInfo, Rect rect) {
        if (accessibilityNodeInfo != null && rect != null) {
            Rect rect2 = new Rect();
            accessibilityNodeInfo.getBoundsInScreen(rect2);
            if (rect2.equals(rect)) {
                return accessibilityNodeInfo;
            }
            for (int i = 0; i < accessibilityNodeInfo.getChildCount(); i++) {
                AccessibilityNodeInfo accessibilityNodeInfoFindNodeByBounds = findNodeByBounds(accessibilityNodeInfo.getChild(i), rect);
                if (accessibilityNodeInfoFindNodeByBounds != null) {
                    return accessibilityNodeInfoFindNodeByBounds;
                }
            }
        }
        return null;
    }

    private AccessibilityNodeInfo findFirstEditableNode(AccessibilityNodeInfo accessibilityNodeInfo) {
        if (accessibilityNodeInfo == null) {
            return null;
        }
        if (accessibilityNodeInfo.isEditable()) {
            return accessibilityNodeInfo;
        }
        for (int i = 0; i < accessibilityNodeInfo.getChildCount(); i++) {
            AccessibilityNodeInfo accessibilityNodeInfoFindFirstEditableNode = findFirstEditableNode(accessibilityNodeInfo.getChild(i));
            if (accessibilityNodeInfoFindFirstEditableNode != null) {
                return accessibilityNodeInfoFindFirstEditableNode;
            }
        }
        return null;
    }

    private void launchAppByName(String str) {
        PackageManager packageManager = getPackageManager();
        Intent intent = new Intent("android.intent.action.MAIN", (Uri) null);
        intent.addCategory("android.intent.category.LAUNCHER");
        List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0);
        String strTrim = str.toLowerCase().trim();
        String strNormalizeAppName = normalizeAppName(str);
        for (ResolveInfo resolveInfo : listQueryIntentActivities) {
            String lowerCase = resolveInfo.loadLabel(packageManager).toString().toLowerCase();
            String lowerCase2 = resolveInfo.activityInfo.packageName.toLowerCase();
            if (lowerCase.contains(strTrim) || lowerCase.contains(strNormalizeAppName) || lowerCase2.contains(strTrim) || lowerCase2.contains(strNormalizeAppName)) {
                Intent launchIntentForPackage = packageManager.getLaunchIntentForPackage(resolveInfo.activityInfo.packageName);
                if (launchIntentForPackage != null) {
                    launchIntentForPackage.addFlags(270532608);
                    startActivity(launchIntentForPackage);
                    return;
                }
            }
        }
    }

    public void goHome() {
        performGlobalAction(2);
    }

    public void goBack() {
        performGlobalAction(1);
    }

    public void scrollDown() {
        AccessibilityNodeInfo rootInActiveWindow = getRootInActiveWindow();
        if (rootInActiveWindow == null || !rootInActiveWindow.performAction(4096)) {
            swipe(500.0f, 1400.0f, 500.0f, 400.0f);
        }
    }

    public void scrollUp() {
        AccessibilityNodeInfo rootInActiveWindow = getRootInActiveWindow();
        if (rootInActiveWindow == null || !rootInActiveWindow.performAction(8192)) {
            swipe(500.0f, 400.0f, 500.0f, 1400.0f);
        }
    }

    private void swipe(float f, float f2, float f3, float f4) {
        if (Build.VERSION.SDK_INT >= 24) {
            Path path = new Path();
            path.moveTo(f, f2);
            path.lineTo(f3, f4);
            GestureDescription.Builder builderM = FileUtil$$ExternalSyntheticApiModelOutline0.m();
            builderM.addStroke(FileUtil$$ExternalSyntheticApiModelOutline0.m(path, 0L, 300L));
            dispatchGesture(builderM.build(), null, null);
        }
    }
}
