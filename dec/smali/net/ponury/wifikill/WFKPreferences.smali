.class public Lnet/ponury/wifikill/WFKPreferences;
.super Landroid/preference/PreferenceActivity;
.source "WFKPreferences.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "b"    # Landroid/os/Bundle;

    .prologue
    .line 15
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 16
    const v3, 0x7f030004

    invoke-virtual {p0, v3}, Lnet/ponury/wifikill/WFKPreferences;->addPreferencesFromResource(I)V

    .line 18
    const-string v3, "iptables_reject"

    invoke-virtual {p0, v3}, Lnet/ponury/wifikill/WFKPreferences;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Landroid/preference/ListPreference;

    .line 19
    .local v0, "list":Landroid/preference/ListPreference;
    const-string v3, "redirect_to"

    invoke-virtual {p0, v3}, Lnet/ponury/wifikill/WFKPreferences;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/EditTextPreference;

    .line 20
    .local v1, "rip":Landroid/preference/EditTextPreference;
    invoke-virtual {v0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    .line 22
    .local v2, "s":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 23
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/preference/EditTextPreference;->setEnabled(Z)V

    .line 27
    :goto_0
    new-instance v3, Lnet/ponury/wifikill/WFKPreferences$1;

    invoke-direct {v3, p0}, Lnet/ponury/wifikill/WFKPreferences$1;-><init>(Lnet/ponury/wifikill/WFKPreferences;)V

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 44
    return-void

    .line 25
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/preference/EditTextPreference;->setEnabled(Z)V

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 48
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    .line 49
    const-string v0, "Settings saved, please restart the app."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 50
    return-void
.end method
