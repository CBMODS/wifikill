.class Lnet/ponury/wifikill/WFKPreferences$1;
.super Ljava/lang/Object;
.source "WFKPreferences.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/ponury/wifikill/WFKPreferences;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/WFKPreferences;


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/WFKPreferences;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/WFKPreferences$1;->this$0:Lnet/ponury/wifikill/WFKPreferences;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 8
    .param p1, "arg0"    # Landroid/preference/Preference;
    .param p2, "arg1"    # Ljava/lang/Object;

    .prologue
    const/4 v7, 0x1

    .line 30
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 31
    .local v3, "val":Ljava/lang/String;
    iget-object v4, p0, Lnet/ponury/wifikill/WFKPreferences$1;->this$0:Lnet/ponury/wifikill/WFKPreferences;

    const-string v5, "redirect_to"

    invoke-virtual {v4, v5}, Lnet/ponury/wifikill/WFKPreferences;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v2

    check-cast v2, Landroid/preference/EditTextPreference;

    .line 32
    .local v2, "rip":Landroid/preference/EditTextPreference;
    iget-object v4, p0, Lnet/ponury/wifikill/WFKPreferences$1;->this$0:Lnet/ponury/wifikill/WFKPreferences;

    const-string v5, "iptables_reject"

    invoke-virtual {v4, v5}, Lnet/ponury/wifikill/WFKPreferences;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v1

    check-cast v1, Landroid/preference/ListPreference;

    .line 34
    .local v1, "list":Landroid/preference/ListPreference;
    invoke-virtual {v1, v3}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    .line 35
    .local v0, "idx":I
    const-string v4, "WiFiKill"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "iptables_reject set to: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    const/4 v4, 0x2

    if-ne v0, v4, :cond_0

    .line 37
    invoke-virtual {v2, v7}, Landroid/preference/EditTextPreference;->setEnabled(Z)V

    .line 41
    :goto_0
    return v7

    .line 39
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/preference/EditTextPreference;->setEnabled(Z)V

    goto :goto_0
.end method
