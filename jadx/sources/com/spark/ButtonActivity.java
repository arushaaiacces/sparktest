package com.spark;

import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public class ButtonActivity extends BaseAssistantActivity {
    private LinearLayout bottomSheetCard;
    private View overlayContainer;

    static /* synthetic */ void lambda$setupPopupInteractions$1(View view) {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        enableShowWhenLocked();
        setContentView(R.layout.button);
        setupWindowAppearance();
        startAssistant();
        setupPopupInteractions();
        animateEntrance();
    }

    private void enableShowWhenLocked() {
        if (Build.VERSION.SDK_INT >= 27) {
            setShowWhenLocked(true);
            setTurnScreenOn(true);
        } else {
            getWindow().addFlags(6815744);
        }
    }

    @Override // com.spark.BaseAssistantActivity
    protected boolean initialWaitForWakeWord() {
        if (getIntent() == null || !getIntent().getBooleanExtra("from_wake", false)) {
            return super.initialWaitForWakeWord();
        }
        return false;
    }

    private void setupWindowAppearance() {
        Window window = getWindow();
        if (window != null) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.gravity = 81;
            window.setAttributes(attributes);
            window.addFlags(128);
            window.setStatusBarColor(0);
            window.setNavigationBarColor(Color.parseColor("#0E0E0E"));
        }
    }

    private void setupPopupInteractions() {
        this.overlayContainer = findViewById(R.id.overlayContainer);
        this.bottomSheetCard = (LinearLayout) findViewById(R.id.bottomSheetCard);
        View view = this.overlayContainer;
        if (view != null) {
            view.setOnClickListener(new View.OnClickListener() { // from class: com.spark.ButtonActivity$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.m۳۴۵lambda$setupPopupInteractions$0$comsparkButtonActivity(view2);
                }
            });
        }
        LinearLayout linearLayout = this.bottomSheetCard;
        if (linearLayout != null) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.spark.ButtonActivity$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ButtonActivity.lambda$setupPopupInteractions$1(view2);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$setupPopupInteractions$0$com-spark-ButtonActivity, reason: not valid java name */
    /* synthetic */ void m۳۴۵lambda$setupPopupInteractions$0$comsparkButtonActivity(View view) {
        dismissWithAnimation();
    }

    private void animateEntrance() {
        LinearLayout linearLayout = this.bottomSheetCard;
        if (linearLayout == null) {
            return;
        }
        linearLayout.post(new Runnable() { // from class: com.spark.ButtonActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m۳۴۴lambda$animateEntrance$2$comsparkButtonActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$animateEntrance$2$com-spark-ButtonActivity, reason: not valid java name */
    /* synthetic */ void m۳۴۴lambda$animateEntrance$2$comsparkButtonActivity() {
        this.bottomSheetCard.setTranslationY(this.bottomSheetCard.getHeight() > 0 ? this.bottomSheetCard.getHeight() : 600.0f);
        this.bottomSheetCard.animate().translationY(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator()).start();
    }

    private void dismissWithAnimation() {
        LinearLayout linearLayout = this.bottomSheetCard;
        if (linearLayout == null) {
            finish();
        } else {
            linearLayout.animate().translationY(this.bottomSheetCard.getHeight()).setDuration(220L).setInterpolator(new AccelerateInterpolator()).withEndAction(new Runnable() { // from class: com.spark.ButtonActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.finish();
                }
            }).start();
        }
    }

    @Override // com.spark.BaseAssistantActivity
    protected void startFlow() {
        startSelectedSttEngine();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        dismissWithAnimation();
    }
}
