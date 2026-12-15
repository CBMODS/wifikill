.class public Lnet/ponury/wifikill/WFKAdapter;
.super Landroid/widget/BaseAdapter;
.source "WFKAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/WFKAdapter$item;
    }
.end annotation


# instance fields
.field private items:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lnet/ponury/wifikill/WFKAdapter$item;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private sort:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "sort"    # I

    .prologue
    .line 25
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 22
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    .line 23
    const/4 v0, 0x0

    iput v0, p0, Lnet/ponury/wifikill/WFKAdapter;->sort:I

    .line 26
    iput-object p1, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    .line 27
    iput p2, p0, Lnet/ponury/wifikill/WFKAdapter;->sort:I

    .line 28
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sort = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    return-void
.end method

.method private compare_hw(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1
    .param p1, "a"    # Ljava/lang/String;
    .param p2, "b"    # Ljava/lang/String;

    .prologue
    .line 199
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private compare_ip(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5
    .param p1, "a"    # Ljava/lang/String;
    .param p2, "b"    # Ljava/lang/String;

    .prologue
    .line 188
    invoke-direct {p0, p1}, Lnet/ponury/wifikill/WFKAdapter;->ip_to_int(Ljava/lang/String;)J

    move-result-wide v0

    .line 189
    .local v0, "ai":J
    invoke-direct {p0, p2}, Lnet/ponury/wifikill/WFKAdapter;->ip_to_int(Ljava/lang/String;)J

    move-result-wide v2

    .line 191
    .local v2, "bi":J
    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 192
    const/4 v4, 0x1

    .line 195
    :goto_0
    return v4

    .line 193
    :cond_0
    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    .line 194
    const/4 v4, -0x1

    goto :goto_0

    .line 195
    :cond_1
    const/4 v4, 0x0

    goto :goto_0
.end method

.method private find_position(Lnet/ponury/wifikill/WFKAdapter$item;)I
    .locals 8
    .param p1, "it"    # Lnet/ponury/wifikill/WFKAdapter$item;

    .prologue
    const/4 v7, 0x1

    .line 203
    const/4 v1, 0x0

    .line 204
    .local v1, "l":I
    iget-object v5, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    sub-int v4, v5, v7

    .line 207
    .local v4, "r":I
    :goto_0
    if-le v1, v4, :cond_0

    move v5, v1

    .line 220
    :goto_1
    return v5

    .line 208
    :cond_0
    add-int v5, v1, v4

    div-int/lit8 v2, v5, 0x2

    .line 209
    .local v2, "m":I
    iget-object v5, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/ponury/wifikill/WFKAdapter$item;

    .line 211
    .local v3, "mi":Lnet/ponury/wifikill/WFKAdapter$item;
    iget v5, p0, Lnet/ponury/wifikill/WFKAdapter;->sort:I

    if-ne v5, v7, :cond_1

    iget-object v5, v3, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    iget-object v6, p1, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    invoke-direct {p0, v5, v6}, Lnet/ponury/wifikill/WFKAdapter;->compare_ip(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    move v0, v5

    .line 213
    .local v0, "cmp":I
    :goto_2
    if-gez v0, :cond_2

    .line 214
    add-int/lit8 v1, v2, 0x1

    goto :goto_0

    .line 211
    .end local v0    # "cmp":I
    :cond_1
    iget-object v5, v3, Lnet/ponury/wifikill/WFKAdapter$item;->hw:Ljava/lang/String;

    iget-object v6, p1, Lnet/ponury/wifikill/WFKAdapter$item;->hw:Ljava/lang/String;

    invoke-direct {p0, v5, v6}, Lnet/ponury/wifikill/WFKAdapter;->compare_hw(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    move v0, v5

    goto :goto_2

    .line 215
    .restart local v0    # "cmp":I
    :cond_2
    if-lez v0, :cond_3

    .line 216
    sub-int v4, v2, v7

    goto :goto_0

    :cond_3
    move v5, v2

    .line 218
    goto :goto_1
.end method

.method private ip_to_int(Ljava/lang/String;)J
    .locals 5
    .param p1, "ip"    # Ljava/lang/String;

    .prologue
    .line 178
    const-string v3, "\\."

    const/4 v4, 0x4

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 179
    .local v1, "p":[Ljava/lang/String;
    const/4 v2, 0x0

    .line 181
    .local v2, "result":I
    array-length v3, v1

    const/4 v4, 0x1

    sub-int v0, v3, v4

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_0

    .line 184
    int-to-long v3, v2

    return-wide v3

    .line 182
    :cond_0
    aget-object v3, v1, v0

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    sub-int/2addr v4, v0

    mul-int/lit8 v4, v4, 0x8

    shl-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 181
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method


# virtual methods
.method public updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "ip"    # Ljava/lang/String;
    .param p2, "friendly"    # Ljava/lang/String;
    .param p3, "manufacturer"    # Ljava/lang/String;
    .param p4, "model"    # Ljava/lang/String;

    iget-object v1, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;
    invoke-virtual {v1}, Ljava/util/Vector;->size()I
    move-result v4
    const/4 v0, 0x0
    :info_loop
    if-ge v0, v4, :info_return
    iget-object v1, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;
    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lnet/ponury/wifikill/WFKAdapter$item;
    iget-object v2, v1, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :info_next
    goto :info_found
    :info_next
    add-int/lit8 v0, v0, 0x1
    goto :info_loop
    :info_return
    return-void

    :info_found
    iput-object p2, v1, Lnet/ponury/wifikill/WFKAdapter$item;->friendly:Ljava/lang/String;
    iput-object p3, v1, Lnet/ponury/wifikill/WFKAdapter$item;->manufacturer:Ljava/lang/String;
    iput-object p4, v1, Lnet/ponury/wifikill/WFKAdapter$item;->model:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    iget-object v3, v1, Lnet/ponury/wifikill/WFKAdapter$item;->vendor:Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v3, " · "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, " · "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, " · "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    iput-object v2, v1, Lnet/ponury/wifikill/WFKAdapter$item;->vendor:Ljava/lang/String;
    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "ip"    # Ljava/lang/String;
    .param p3, "hw"    # Ljava/lang/String;
    .param p4, "vendor"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 158
    const/4 v1, 0x0

    .line 160
    .local v1, "ret":I
    new-instance v0, Lnet/ponury/wifikill/WFKAdapter$item;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lnet/ponury/wifikill/WFKAdapter$item;-><init>(Lnet/ponury/wifikill/WFKAdapter;Lnet/ponury/wifikill/WFKAdapter$item;)V

    .line 161
    .local v0, "it":Lnet/ponury/wifikill/WFKAdapter$item;
    iput-object p1, v0, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    .line 162
    iput-object p2, v0, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    .line 163
    iput-object p3, v0, Lnet/ponury/wifikill/WFKAdapter$item;->hw:Ljava/lang/String;

    .line 164
    iput-object p4, v0, Lnet/ponury/wifikill/WFKAdapter$item;->vendor:Ljava/lang/String;
    const/4 v2, 0x0
    iput-object v2, v0, Lnet/ponury/wifikill/WFKAdapter$item;->friendly:Ljava/lang/String;
    iput-object v2, v0, Lnet/ponury/wifikill/WFKAdapter$item;->manufacturer:Ljava/lang/String;
    iput-object v2, v0, Lnet/ponury/wifikill/WFKAdapter$item;->model:Ljava/lang/String;

    .line 165
    iput-boolean v3, v0, Lnet/ponury/wifikill/WFKAdapter$item;->killed:Z

    .line 166
    iput-boolean v3, v0, Lnet/ponury/wifikill/WFKAdapter$item;->state:Z

    .line 168
    iget v2, p0, Lnet/ponury/wifikill/WFKAdapter;->sort:I

    if-lez v2, :cond_0

    .line 169
    invoke-direct {p0, v0}, Lnet/ponury/wifikill/WFKAdapter;->find_position(Lnet/ponury/wifikill/WFKAdapter$item;)I

    move-result v1

    .line 170
    iget-object v2, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v2, v0, v1}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    move v2, v1

    .line 174
    :goto_0
    return v2

    .line 173
    :cond_0
    iget-object v2, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v2, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    goto :goto_0
.end method

.method public clear()V
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 249
    return-void
.end method

.method public delete(I)V
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 244
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    .line 245
    return-void
.end method

.method public find(Ljava/lang/String;)I
    .locals 4
    .param p1, "query"    # Ljava/lang/String;

    .prologue
    .line 252
    const/4 v1, 0x0

    .line 253
    .local v1, "i":I
    iget-object v2, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 258
    const/4 v2, -0x1

    :goto_1
    return v2

    .line 253
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/ponury/wifikill/WFKAdapter$item;

    .line 254
    .local v0, "I":Lnet/ponury/wifikill/WFKAdapter$item;
    iget-object v3, v0, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v0, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    move v2, v1

    .line 255
    goto :goto_1

    .line 256
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public find_pos(Ljava/lang/String;)I
    .locals 7
    .param p1, "ip"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    .line 224
    const/4 v1, 0x0

    .line 225
    .local v1, "l":I
    iget-object v5, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    sub-int v4, v5, v6

    .line 228
    .local v4, "r":I
    :goto_0
    if-le v1, v4, :cond_0

    .line 240
    const/4 v5, -0x1

    :goto_1
    return v5

    .line 229
    :cond_0
    add-int v5, v1, v4

    div-int/lit8 v2, v5, 0x2

    .line 230
    .local v2, "m":I
    iget-object v5, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/ponury/wifikill/WFKAdapter$item;

    .line 232
    .local v3, "mi":Lnet/ponury/wifikill/WFKAdapter$item;
    iget-object v5, v3, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    invoke-direct {p0, p1, v5}, Lnet/ponury/wifikill/WFKAdapter;->compare_ip(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 233
    .local v0, "cmp":I
    if-gez v0, :cond_1

    .line 234
    add-int/lit8 v1, v2, 0x1

    goto :goto_0

    .line 235
    :cond_1
    if-lez v0, :cond_2

    .line 236
    sub-int v4, v2, v6

    goto :goto_0

    :cond_2
    move v5, v2

    .line 238
    goto :goto_1
.end method

.method public getCount()I
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getHW(I)Ljava/lang/String;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 48
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->hw:Ljava/lang/String;

    return-object v0
.end method

.method public getIP(I)Ljava/lang/String;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 40
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/WFKAdapter;->getItem(I)Lnet/ponury/wifikill/WFKAdapter$item;

    move-result-object v0

    return-object v0
.end method

.method public getItem(I)Lnet/ponury/wifikill/WFKAdapter$item;
    .locals 1
    .param p1, "arg0"    # I

    .prologue
    .line 36
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    return-object p0
.end method

.method public getItemId(I)J
    .locals 3
    .param p1, "arg0"    # I

    .prologue
    .line 74
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    monitor-enter v0

    .line 75
    int-to-long v1, p1

    :try_start_0
    monitor-exit v0

    return-wide v1

    .line 74
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getName(I)Ljava/lang/String;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 52
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getState(I)Z
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 44
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iget-boolean v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->state:Z

    return v0
.end method

.method public getVendor(I)Ljava/lang/String;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 56
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->vendor:Ljava/lang/String;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 80
    const/4 v6, 0x0

    .line 81
    .local v6, "ll":Landroid/widget/LinearLayout;
    const/4 v5, 0x0

    .line 82
    .local v5, "lil":Landroid/widget/LinearLayout;
    const/4 v7, 0x0

    .line 83
    .local v7, "tv":Landroid/widget/TextView;
    const/4 v2, 0x0

    .line 84
    .local v2, "desc":Landroid/widget/TextView;
    const/4 v4, 0x0

    .line 85
    .local v4, "kill":Landroid/widget/ImageView;
    const/4 v1, 0x0

    .line 86
    .local v1, "cb":Landroid/widget/CheckBox;
    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/WFKAdapter;->getItem(I)Lnet/ponury/wifikill/WFKAdapter$item;

    move-result-object v3

    .line 88
    .local v3, "it":Lnet/ponury/wifikill/WFKAdapter$item;
    if-nez p2, :cond_1

    .line 89
    const-string v8, "WiFiKill"

    const-string v9, "allocating new view"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v6, Landroid/widget/LinearLayout;

    .end local v6    # "ll":Landroid/widget/LinearLayout;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    .restart local v6    # "ll":Landroid/widget/LinearLayout;
    new-instance v5, Landroid/widget/LinearLayout;

    .end local v5    # "lil":Landroid/widget/LinearLayout;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    .restart local v5    # "lil":Landroid/widget/LinearLayout;
    new-instance v4, Landroid/widget/ImageView;

    .end local v4    # "kill":Landroid/widget/ImageView;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v4, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 94
    .restart local v4    # "kill":Landroid/widget/ImageView;
    # The old success.png checkmark has been removed. Keep this view hidden
    # so the row layout and existing kill-state code remain compatible.
    const/16 v8, 0x8
    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 95
    const/16 v8, 0x8

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 96
    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v4, v8, v9, v10, v11}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 97
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 98
    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 99
    const/16 v8, 0x60

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 100
    const/16 v8, 0x60

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 102
    new-instance v7, Landroid/widget/TextView;

    .end local v7    # "tv":Landroid/widget/TextView;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    .restart local v7    # "tv":Landroid/widget/TextView;
    const/16 v8, 0xc

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    const/high16 v8, 0x40800000    # 4.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, -0x1000000

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 107
    new-instance v2, Landroid/widget/TextView;

    .end local v2    # "desc":Landroid/widget/TextView;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 108
    .restart local v2    # "desc":Landroid/widget/TextView;
    const/16 v8, 0xc

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/16 v11, 0x8

    invoke-virtual {v2, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 109
    const/16 v8, 0x50

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 110
    const/high16 v8, 0x40800000    # 4.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v11, -0x1000000

    invoke-virtual {v2, v8, v9, v10, v11}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 112
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x2

    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v8, v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    new-instance v1, Landroid/widget/ImageView;

    .end local v1    # "cb":Landroid/widget/CheckBox;
    iget-object v8, p0, Lnet/ponury/wifikill/WFKAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v1, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 118
    .restart local v1    # "cb":Landroid/widget/CheckBox;
    const/16 v8, 0x18

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    invoke-virtual {v1, v8, v9, v10, v11}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 121
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 126
    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 127
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 128
    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 129
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 130
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 131
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 144
    :goto_0
    iget-object v8, v3, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    if-eqz v8, :cond_2

    .line 145
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "<b><font color=\'#FFFFFF\'>"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v3, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "</font></b>   <font color='#8A8A93'>("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v3, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")</font>"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :goto_1
    iget-boolean v8, v3, Lnet/ponury/wifikill/WFKAdapter$item;->killed:Z

    if-eqz v8, :cond_0

    .line 150
    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 152
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "<font color='#8A8A93'><u>"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v3, Lnet/ponury/wifikill/WFKAdapter$item;->vendor:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "</u> <small>("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v3, Lnet/ponury/wifikill/WFKAdapter$item;->hw:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")</small></font>"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    iget-boolean v8, v3, Lnet/ponury/wifikill/WFKAdapter$item;->state:Z

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz v8, :dot_off

    const v10, 0xFF3DDC84

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :dot_size

    :dot_off
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v10, 0x4

    const v11, 0xFF4A4A52

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :dot_size
    const/16 v10, 0x28

    invoke-virtual {v9, v10, v10}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 154
    return-object v6

    .line 134
    :cond_1
    move-object v0, p2

    check-cast v0, Landroid/widget/LinearLayout;

    move-object v6, v0

    .line 135
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .end local v4    # "kill":Landroid/widget/ImageView;
    check-cast v4, Landroid/widget/ImageView;

    .line 136
    .restart local v4    # "kill":Landroid/widget/ImageView;
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .end local v5    # "lil":Landroid/widget/LinearLayout;
    check-cast v5, Landroid/widget/LinearLayout;

    .line 137
    .restart local v5    # "lil":Landroid/widget/LinearLayout;
    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .end local v7    # "tv":Landroid/widget/TextView;
    check-cast v7, Landroid/widget/TextView;

    .line 138
    .restart local v7    # "tv":Landroid/widget/TextView;
    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .end local v2    # "desc":Landroid/widget/TextView;
    check-cast v2, Landroid/widget/TextView;

    .line 139
    .restart local v2    # "desc":Landroid/widget/TextView;
    const/4 v8, 0x2

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .end local v1    # "cb":Landroid/widget/CheckBox;
    check-cast v1, Landroid/widget/ImageView;

    .line 141
    .restart local v1    # "cb":Landroid/widget/CheckBox;
    const/16 v8, 0x8

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_0

    .line 147
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "<b>"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v3, Lnet/ponury/wifikill/WFKAdapter$item;->ip:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "</b>"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1
.end method

.method public setKilled(IZ)V
    .locals 3
    .param p1, "position"    # I
    .param p2, "killed"    # Z

    .prologue
    .line 65
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set killed for : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iput-boolean p2, p0, Lnet/ponury/wifikill/WFKAdapter$item;->killed:Z

    .line 67
    return-void
.end method

.method public setName(ILjava/lang/String;)V
    .locals 1
    .param p1, "position"    # I
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 70
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    iput-object p2, p0, Lnet/ponury/wifikill/WFKAdapter$item;->name:Ljava/lang/String;

    .line 71
    return-void
.end method

.method public setState(IZ)V
    .locals 1
    .param p1, "position"    # I
    .param p2, "state"    # Z

    .prologue
    .line 60
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/ponury/wifikill/WFKAdapter$item;

    iput-boolean p2, v0, Lnet/ponury/wifikill/WFKAdapter$item;->state:Z

    .line 61
    iget-object v0, p0, Lnet/ponury/wifikill/WFKAdapter;->items:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p0

    .end local p0    # "this":Lnet/ponury/wifikill/WFKAdapter;
    check-cast p0, Lnet/ponury/wifikill/WFKAdapter$item;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKAdapter$item;->killed:Z

    .line 62
    return-void
.end method
