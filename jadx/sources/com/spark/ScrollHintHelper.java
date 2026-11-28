package com.spark;

import android.content.Context;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes.dex */
public final class ScrollHintHelper {
    private ScrollHintHelper() {
    }

    public static void attach(final ScrollView scrollView) {
        if (scrollView == null) {
            return;
        }
        float f = scrollView.getResources().getDisplayMetrics().density;
        scrollView.setVerticalFadingEdgeEnabled(true);
        scrollView.setFadingEdgeLength(Math.round(60.0f * f));
        scrollView.setScrollbarFadingEnabled(true);
        ViewGroup viewGroup = (ViewGroup) scrollView.getParent();
        if (viewGroup instanceof FrameLayout) {
            Context context = scrollView.getContext();
            final TextView textViewChevron = chevron(context, "⌃", f);
            final TextView textViewChevron2 = chevron(context, "⌄", f);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 49);
            float f2 = f * 6.0f;
            layoutParams.topMargin = Math.round(f2);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 81);
            layoutParams2.bottomMargin = Math.round(f2);
            viewGroup.addView(textViewChevron, layoutParams);
            viewGroup.addView(textViewChevron2, layoutParams2);
            final Runnable runnable = new Runnable() { // from class: com.spark.ScrollHintHelper$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ScrollHintHelper.lambda$attach$0(scrollView, textViewChevron, textViewChevron2);
                }
            };
            scrollView.getViewTreeObserver().addOnScrollChangedListener(new ViewTreeObserver.OnScrollChangedListener() { // from class: com.spark.ScrollHintHelper$$ExternalSyntheticLambda1
                @Override // android.view.ViewTreeObserver.OnScrollChangedListener
                public final void onScrollChanged() {
                    runnable.run();
                }
            });
            scrollView.post(runnable);
        }
    }

    static /* synthetic */ void lambda$attach$0(ScrollView scrollView, TextView textView, TextView textView2) {
        boolean zCanScrollVertically = scrollView.canScrollVertically(1);
        textView.setVisibility(scrollView.canScrollVertically(-1) ? 0 : 8);
        textView2.setVisibility(zCanScrollVertically ? 0 : 8);
    }

    private static TextView chevron(Context context, String str, float f) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextColor(-855638017);
        textView.setTextSize(2, 20.0f);
        textView.setGravity(17);
        int iRound = Math.round(2.0f * f);
        int i = iRound * 6;
        textView.setPadding(i, iRound, i, iRound);
        textView.setShadowLayer(f * 6.0f, 0.0f, 0.0f, ViewCompat.MEASURED_STATE_MASK);
        textView.setVisibility(8);
        return textView;
    }
}
