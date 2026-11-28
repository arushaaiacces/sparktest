package com.spark;

import android.os.Bundle;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes.dex */
public class HomeActivity extends BaseAssistantActivity {
    public static volatile boolean ALIVE = false;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        ALIVE = true;
        setContentView(R.layout.home);
        getWindow().addFlags(128);
        getWindow().setStatusBarColor(ViewCompat.MEASURED_STATE_MASK);
        getWindow().setNavigationBarColor(ViewCompat.MEASURED_STATE_MASK);
        startAssistant();
        checkNotificationAccessPermission();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        checkBackgroundExecutionSettings();
    }

    @Override // com.spark.BaseAssistantActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        ALIVE = false;
        super.onDestroy();
    }
}
