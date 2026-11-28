package com.spark;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.text.util.LocalePreferences;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes.dex */
public class GuideActivity extends AppCompatActivity {
    private TextView btnBack;
    private LinearLayout guideContentContainer;
    private LinearLayout guideRootLayout;
    private SharedPreferences sh;
    private TextView tvHeaderTitle;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.guide);
        this.sh = getSharedPreferences("sh", 0);
        initViews();
        buildMonochromeGuide();
        ScrollHintHelper.attach((ScrollView) findViewById(R.id.guideScroll));
    }

    private void initViews() {
        this.btnBack = (TextView) findViewById(R.id.btnBack);
        this.tvHeaderTitle = (TextView) findViewById(R.id.tvHeaderTitle);
        this.guideContentContainer = (LinearLayout) findViewById(R.id.guideContentContainer);
        this.guideRootLayout = (LinearLayout) findViewById(R.id.guideRootLayout);
        this.btnBack.setOnClickListener(new View.OnClickListener() { // from class: com.spark.GuideActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m۳۴۹lambda$initViews$0$comsparkGuideActivity(view);
            }
        });
        if (getWindow() != null) {
            getWindow().setStatusBarColor(ViewCompat.MEASURED_STATE_MASK);
            getWindow().setNavigationBarColor(ViewCompat.MEASURED_STATE_MASK);
        }
    }

    /* JADX INFO: renamed from: lambda$initViews$0$com-spark-GuideActivity, reason: not valid java name */
    /* synthetic */ void m۳۴۹lambda$initViews$0$comsparkGuideActivity(View view) {
        navigateBackToHome();
    }

    private void buildMonochromeGuide() {
        boolean zEquals = LocalePreferences.CalendarType.PERSIAN.equals(this.sh.getString("s_language", LocalePreferences.CalendarType.PERSIAN));
        if (zEquals) {
            this.guideRootLayout.setLayoutDirection(1);
            this.btnBack.setText("→");
            this.tvHeaderTitle.setText("راهنمای جامع اسپارک");
        } else {
            this.guideRootLayout.setLayoutDirection(0);
            this.btnBack.setText("←");
            this.tvHeaderTitle.setText("Spark Complete Guide");
        }
        this.guideContentContainer.removeAllViews();
        if (zEquals) {
            addHeaderTitle("آموزش صفر تا صد امکانات و قابلیت\u200cهای اسپارک");
            addDescription("اسپارک یک دستیار صوتی و عامل هوشمند خودکار است. شما می\u200cتوانید با صدای طبیعی با آن گفتگو کنید یا تمامی دستورات سیستمی، وب، ارتباطی و کنترل برنامه\u200cها را بدون لمس صفحه صادر نمایید.");
            addSectionTitle("قابلیت\u200cها و دستورات صوتی");
        } else {
            addHeaderTitle("Spark 0 to 100 Comprehensive Feature Guide");
            addDescription("Spark is an autonomous mobile voice assistant. Speak naturally to converse, execute device commands, search the web, or let Spark control apps hands-free.");
            addSectionTitle("All Features & Voice Command Guide");
        }
        if (zEquals) {
            addMonochromeCard("• عامل خودکار هوشمند (APP_TASK)", "اسپارک می\u200cتواند برنامه\u200cها (مانند تلگرام، واتساپ، اینستاگرام و...) را باز کرده، دکمه\u200cها را لمس کند، متن تایپ کند و پیام\u200cها یا وظایف را به صورت خودکار بدون دخالت دست انجام دهد.", "مثال: «برو توی تلگرام به علی پیام بده سلام» یا «اینستاگرام رو باز کن»", "نکته: نیاز به فعال بودن دسترسی Accessibility (دسترسی\u200cپذیری) در تنظیمات گوشی.");
            addMonochromeCard("• تماس تلفنی و مدیریت مکالمات (CALL)", "تماس با نام مخاطب یا شماره تلفن. همچنین هنگام زنگ خوردن گوشی، اسپارک نام تماس\u200cگیرنده را اعلام کرده و با فرمان صوتی شما تماس را وصل یا رد می\u200cکند.", "مثال: «به علی زنگ بزن» (و هنگام زنگ: «جواب بده» یا «رد کن»)", "نیاز به دسترسی مخاطبین و تماس\u200cها.");
            addMonochromeCard("• ارسال، خواندن و پاسخ به پیامک (SMS & READ_SMS)", "ارسال پیامک با متن دلخواه به مخاطب، خواندن آخرین پیامک ورودی، و امکان پاسخ صوتی بلافاصله بعد از شنیدن پیام.", "مثال: «به رضا پیام بده من رسیدم» یا «آخرین پیامک من رو بخون»", "اسپارک می\u200cپرسد: «می\u200cخوای براش جواب بفرستم؟» و با بله گفتن پیام شما ارسال می\u200cشود.");
            addMonochromeCard("• خواندن هوشمند اعلان\u200cها (READ_NOTIF)", "اسپارک به محض آمدن پیامی در تلگرام، واتساپ یا هر برنامه دیگر اعلام می\u200cکند که چه کسی پیام داده و در صورت تمایل متن کامل آن را برای شما می\u200cخواند.", "مثال: «اعلان\u200cهای جدید رو بخون» یا «پیام کی بود؟»", "نیاز به فعال بودن دسترسی خواندن اعلان\u200cها (Notification Access).");
            addMonochromeCard("• پخش آنلاین موسیقی و ساندکلاد (PLAY_MUSIC)", "جستجو و پخش آنلاین ترانه\u200cها مستقیماً از SoundCloud بدون نیاز به دانلود، همراه با پنل اختصاصی موزیک\u200cپلیر در پایین صفحه.", "مثال: «آهنگ شادمهر رو پخش کن» یا «یک موسیقی آرامش\u200cبخش بذار»", "کنترل با پنل پخش نیتیو درون برنامه.");
            addMonochromeCard("• اطلاعات آب\u200cوهوا، طلا، ارز و رمزارزها (RATES & WEATHER)", "دریافت وضعیت زنده آب و هوای تمامی شهرها، قیمت لحظه\u200cای دلار، یورو، طلا، سکه و ارزهای دیجیتال نظیر بیت\u200cکوین.", "مثال: «هوای تهران چطوره؟»، «قیمت دلار و سکه چنده؟» یا «بیت\u200cکوین چقدر شده؟»", "داده\u200cها به صورت زنده از سرورهای مالی و هواشناسی دریافت می\u200cشوند.");
            addMonochromeCard("• جستجوی وب و اطلاعات روز (SEARCH_WEB)", "پاسخ به سوالات علمی، اطلاعات عمومی، مقالات، دستور پخت، اخبار و جستجو در گوگل.", "مثال: «در مورد هوش مصنوعی سرچ کن» یا «آخرین اخبار ورزشی چیه؟»", "نتایج به زبان طبیعی توسط هوش مصنوعی خلاصه و خوانده می\u200cشوند.");
            addMonochromeCard("• کنترل بلندی صدا و نور نمایشگر (VOLUME & BRIGHTNESS)", "کم یا زیاد کردن صدای رسانه گوشی با درصد دلخواه یا میوت کردن کامل، به همراه تنظیم هوشمند روشنایی صفحه نمایش.", "مثال: «صدا رو بذار روی ۵۰ درصد»، «صدا رو کم کن» یا «نور صفحه رو زیاد کن»", "تنظیم مستقیم بدون نیاز به کلیدهای فیزیکی گوشی.");
            addMonochromeCard("• زنگ هشدار و تایمر معکوس صوتی (ALARM & TIMER)", "تنظیم آلارم ساعت برای زمان مشخص، و اجرای تایمر معکوس که پس از پایان، اسپارک صوتی اتمام تایمر را اعلام می\u200cکند.", "مثال: «ساعت ۷ صبح بیدارم کن» یا «تایمر ۵ دقیقه\u200cای بذار»", "آلارم مستقیماً در ساعت گوشی تنظیم می\u200cشود.");
            addMonochromeCard("• ثبت رویداد و یادآور در تقویم (EVENT)", "ثبت جلسات کاری، قرارها و یادآورها همراه با ساعت و تاریخ دقیق در تقویم رسمی دستگاه.", "مثال: «جلسه کاری برای فردا ساعت ۵ عصر ثبت کن»", "همگام\u200cسازی با تقویم رسمی گوشی.");
            addMonochromeCard("• وضعیت باتری و پایش شارژر (BATTERY)", "اعلام درصد دقیق باتری و وضعیت شارژ. همچنین با متصل یا قطع شدن شارژر، اسپارک وضعیت را صوتی اعلام می\u200cکند.", "مثال: «شارژ باتری چقدره؟» یا «وضعیت باتری چطوره؟»", "هوشمند و مستقل از برند گوشی.");
            addMonochromeCard("• ذخیره و مدیریت یادداشت\u200cهای صوتی (VOICE_NOTES)", "اسپارک یادداشت\u200cهای روزانه شما را ذخیره کرده و هر زمان بخواهید تمام آن\u200cها را به ترتیب برای شما می\u200cخواند.", "مثال: «یادداشت کن فردا مدارک رو ببرم» یا «یادداشت\u200cهای من رو بخون»", "یادداشت\u200cها در حافظه امن دستگاه ذخیره می\u200cشوند.");
            addMonochromeCard("• گزارش صبحگاهی روزانه (BRIEFING)", "دریافت یک جمع\u200cبندی کامل از روز شامل اعلام ساعت، وضعیت باتری و شارژ، تعداد یادداشت\u200cها و برنامه\u200cها.", "مثال: «صبح بخیر» یا «گزارش امروز رو بهم بده»", "بهترین فرمان برای شروع روز کاری.");
            addMonochromeCard("• کنترل چراغ\u200cقوه، وای\u200cفای و بلوتوث (FLASH, WIFI, BLUETOOTH)", "روشن یا خاموش کردن چراغ\u200cقوه، مدیریت وای\u200cفای و هدایت هوشمند به تنظیمات بلوتوث و شبکه.", "مثال: «چراغ\u200cقوه رو روشن کن»، «وای\u200cفای رو خاموش کن» یا «بلوتوث رو باز کن»", "سازگار با اندروید ۵ تا ۱۵.");
            addMonochromeCard("• اعلام ساعت و تاریخ دقیق (TIME & DATE)", "اعلام لحظه\u200cای ساعت به دقیقه، روز هفته و تاریخ شمسی یا میلادی.", "مثال: «ساعت چنده؟» یا «امروز چندمه؟»", "پاسخ سریع و دقیق.");
            addMonochromeCard("• گفتگوی زنده، پاسخ به سوالات و تحلیل (NORMAL)", "مکالمه انسانی، نوشتن متن، ترجمه، حل مسائل و هم\u200cصحبتی با صدای هوش مصنوعی.", "مثال: «یک متن تبریک تولد بگو» یا «چگونه برنامه\u200cنویسی یاد بگیرم؟»", "پشتیبانی کامل از زبان\u200cهای فارسی و انگلیسی.");
        } else {
            addMonochromeCard("• Autonomous Mobile Agent (APP_TASK)", "Spark can launch third-party apps (Telegram, WhatsApp, Instagram, etc.), tap buttons, type text, and complete tasks automatically.", "Example: “Go to Telegram and text Alex hello” or “Open Instagram”", "Note: Requires enabling Accessibility Service in system settings.");
            addMonochromeCard("• Voice Phone Calls & Call Handling (CALL)", "Call any contact or phone number hands-free. Announces incoming callers and allows voice answering or rejection.", "Example: “Call Mom” (On ringing: “Answer” or “Reject”)", "Requires phone and contacts permissions.");
            addMonochromeCard("• Send, Read & Reply to SMS (SMS & READ_SMS)", "Send text messages to contacts, listen to recent incoming SMS read aloud, and reply instantly via voice.", "Example: “Text John I will arrive soon” or “Read my last message”", "Spark prompts you if you wish to dictate a response.");
            addMonochromeCard("• Notification Reading (READ_NOTIF)", "Announces incoming notifications from any messaging app and offers to recite the message content.", "Example: “Read my notifications” or “Who sent a message?”", "Requires Notification Access permission.");
            addMonochromeCard("• Online Music Streaming via SoundCloud (PLAY_MUSIC)", "Search and play songs directly from SoundCloud without downloading, complete with a native player.", "Example: “Play ambient music” or “Play acoustic chill tracks”", "Controlled via the native bottom player.");
            addMonochromeCard("• Weather, Currencies & Crypto Rates (RATES & WEATHER)", "Fetch real-time weather forecasts, global currency exchange rates, gold prices, and live cryptocurrency quotes.", "Example: “What is the weather in New York?” or “What is the price of Bitcoin?”", "Data is fetched in real time.");
            addMonochromeCard("• Google Web Search & AI Q&A (SEARCH_WEB)", "Ask any factual question, science topic, recipes, coding problems, or general internet inquiries.", "Example: “Search about quantum computing” or “Latest tech news”", "Responses are synthesized naturally by AI.");
            addMonochromeCard("• Device Volume & Brightness Control (VOLUME & BRIGHTNESS)", "Adjust media volume to any percentage, mute audio, or increase/decrease display brightness hands-free.", "Example: “Set volume to 50%”, “Lower the volume”, or “Increase brightness”", "Direct hardware adjustment.");
            addMonochromeCard("• Alarms & Voice Timers (ALARM & TIMER)", "Set alarms for waking up and launch countdown timers that notify you verbally upon completion.", "Example: “Wake me up at 7 AM” or “Start a 5 minute timer”", "Alarms are set directly in the system clock.");
            addMonochromeCard("• Calendar Events & Scheduling (EVENT)", "Schedule meetings, events, and reminders directly into the native device calendar.", "Example: “Schedule a meeting for tomorrow at 5 PM”", "Synchronizes with your connected calendar.");
            addMonochromeCard("• Battery & Charger Monitoring (BATTERY)", "Get accurate battery percentage and charging state. Announces verbally when charger is connected or disconnected.", "Example: “What is my battery level?” or “Battery status”", "Works across all Android device manufacturers.");
            addMonochromeCard("• Voice Notes Management (VOICE_NOTES)", "Dictate personal thoughts and notes. Spark stores them locally and recites them sequentially whenever requested.", "Example: “Note that I need to pick up documents” or “Read my notes”", "Stored securely on local storage.");
            addMonochromeCard("• Daily Morning Briefing (BRIEFING)", "Receive a comprehensive summary of the day including time, battery health, saved notes, and greetings.", "Example: “Good morning” or “Give me today’s briefing”", "Ideal voice command to start your day.");
            addMonochromeCard("• Hardware Toggles: Flashlight, Wi-Fi & Bluetooth", "Turn on/off the flashlight, toggle Wi-Fi, or access Bluetooth settings directly.", "Example: “Turn on the flashlight”, “Turn off Wi-Fi”, or “Open Bluetooth”", "Compatible with Android 5 to 15.");
            addMonochromeCard("• Exact Date & Time Announcement (TIME & DATE)", "Provides the exact local time, day of the week, and calendar date.", "Example: “What time is it?” or “What is today’s date?”", "Fast, accurate voice answer.");
            addMonochromeCard("• Smart Conversation & Generative AI (NORMAL)", "Chat naturally, write emails, translate languages, solve problems, and communicate with AI speech synthesis.", "Example: “Write a thank you note” or “Tell me an interesting fact”", "Full support for English and Persian.");
        }
        View view = new View(this);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, 80));
        this.guideContentContainer.addView(view);
        Fonts.apply(this.guideContentContainer);
    }

    private void addHeaderTitle(String str) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(2, 17.0f);
        textView.setTypeface(null, 1);
        this.guideContentContainer.addView(textView);
    }

    private void addDescription(String str) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(-4342339);
        textView.setTextSize(2, 13.0f);
        textView.setLineSpacing(6.0f, 1.0f);
        textView.setPadding(0, 8, 0, 16);
        this.guideContentContainer.addView(textView);
    }

    private void addSectionTitle(String str) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(-2039584);
        textView.setTextSize(2, 15.0f);
        textView.setTypeface(null, 1);
        textView.setPadding(0, 8, 0, 14);
        this.guideContentContainer.addView(textView);
    }

    private void addMonochromeCard(String str, String str2, String str3, String str4) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, dp(14), 0, dp(14));
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(2, 13.0f);
        textView.setTypeface(null, 1);
        linearLayout.addView(textView);
        TextView textView2 = new TextView(this);
        textView2.setText(str2);
        textView2.setTextColor(-4342339);
        textView2.setTextSize(2, 12.0f);
        textView2.setLineSpacing(4.0f, 1.0f);
        textView2.setPadding(0, dp(6), 0, dp(8));
        linearLayout.addView(textView2);
        TextView textView3 = new TextView(this);
        textView3.setText(str3);
        textView3.setTextColor(-2039584);
        textView3.setTextSize(2, 11.0f);
        textView3.setPadding(0, 0, 0, 0);
        linearLayout.addView(textView3);
        if (str4 != null && !str4.isEmpty()) {
            TextView textView4 = new TextView(this);
            textView4.setText(str4);
            textView4.setTextColor(-9079435);
            textView4.setTextSize(2, 11.0f);
            textView4.setPadding(0, dp(6), 0, 0);
            linearLayout.addView(textView4);
        }
        this.guideContentContainer.addView(linearLayout);
        View view = new View(this);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, dp(1))));
        view.setBackgroundColor(-15066598);
        this.guideContentContainer.addView(view);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        navigateBackToHome();
    }

    private void navigateBackToHome() {
        startActivity(new Intent(this, (Class<?>) HomeActivity.class));
        finish();
    }

    private int dp(int i) {
        return Math.round(getResources().getDisplayMetrics().density * i);
    }
}
