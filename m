Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7248C606A69B
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 05:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=huVCkHho
Received: by smtp.kernel.org (Postfix)
	id 6CB9F1F000DD; Mon, 28 Dec 2026 05:36:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798436201;
	b=eJ9Amt9YeK6SNJMpNOXE+mXRq/Pu8C3TQpFBV/zpRTPo04x8uHiXxqbOKGsHKpxvAY5e
	 dOLRtIVhGzrTwAz57VQF/LkK1PWpeVuJpHDSPbDS4Z/Kakiz9slTOnFf8T8eIOqXOCv8r
	 kF4t0her651LUjQ1Ja86kjx6HnifwfZghzVJpzRKsde9PvposL9n1YhCrw6Qnwnnvf2Qu
	 4S3EuUnjCLqd9xTEiE8t7wwiRnuUfzupMtUWdecCLvvUZ82nbiwjHrBAu8C+4hXf+gyJj
	 jsq1rOzuW9VDKN62uh9Nt5aLWsI7Z41eMyS+JcXRkKt6Sv6r6d7R8+LVZBvWlBVDX0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798436201;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I5d8Ys8DyOwyNas+FiXUdx2fLoGmPxBPFNW9etFiJDg=;
	b=qOF/MWrl9OtKonNQ+OFiSNmksLXWuqgj8BjNtp3skG/NCh1e1DB+D1BAcSidzO5yURkT
	 5LbHRldwMd+R6ZjXmMBtntDa2+/4Hk4qJatP1SOfWq8fGWDcJCYGKIH3daWV/hgfa93TZ
	 nviOQ/Go5ydVlK9Z5Xfl+T/EAJIzngKUNxC9+1XST/aQPhI4/85msjo7owDIIux9DiU6f
	 Q+caRVLWGTgyc+cUglW9fGxCUepNszxJIsXo2IP7TAEKeGAURIzKkxlBgWUi6PatDfPho
	 btT8SyKlvWXHRV7V2szv5D533N01Xr4yb42Bnv/1zEDMBNpFMPDIfgHsSlRE8FQZ+7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=huVCkHho;
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	arc=none smtp.remote-ip=91.218.175.224
Received: from out-224.mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FB351F008B4
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 05:36:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=huVCkHho
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4FB351F008B4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
X-Envelope-To: linux-firmware@kernel.org
DKIM-Signature: a=rsa-sha256; bh=eO2ayrq/AJx1WS+XbwCBxuF3tr+oyxmMRiAokrGNvfk=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798436192; v=1; x=1799040992;
 b=huVCkHhouXl4ny4XrlF5fu1jLP0gc9VKcld6FRJfaHPfRyKBT1/JxPz6DIEnQTH15MT7QUpP
 grR/KBsI00PZEnMBqTh963W1z1jAn8L9rqvinJKSuWx4l2pctK0U5wQHRXoq3webpaPFnFpKqF+
 TY/yGhqHQ1f8tuxGWgUBROJ5AQUkE/Gxsq9ZZzpuMZOl6Bl1GLzhhX4aEpjEEVPSHF9yblacvu+
 24tOLPsfyKexWa8EBjjCurHu2FRova5qKn4JcyhUxF5Wk2dfZPfhjM8Myf47Sqc6v9YvEjjnyp/
 rrUvuCgxed1ImOtO9Y9f1DvWPBpCg6QQXRnENWM4VZ50w==
X-Envelope-To: linux-firmware@kernel.org
Received: by smtp.migadu.com with ESMTPS id 0a8b2702b929260b;
	Mon, 28 Dec 2026 05:36:32 +0000
X-Mizu-Trace-ID: 0a8b2702b929260b
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Jared Cole <jaredcole@umass.edu>
Cc: jb.tsai@mediatek.com,
	Felix Fietkau <nbd@nbd.name>,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow downloads with linux-firmware 20261224
Date: Sun, 27 Dec 2026 22:36:25 -0700
Message-ID: <20261228053625.95448-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CALMx9ERmFu_PBpt3=NGc5nGK_DixYWZZN=cG3zV4ctfeAXYY5A@mail.gmail.com>
References: <CALMx9ERmFu_PBpt3=NGc5nGK_DixYWZZN=cG3zV4ctfeAXYY5A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is this a known issue with these builds? Would a comparison on a
> specific band or additional mt7925e logs help narrow it down?

Hi Jared,

Yes, the slow downloads are a known problem with that firmware, and
rolling back was the right call. My MT7925 does it on your kernel too,
and its pings hang for up to a second. This is on 5 GHz:

20260813 firmware:  854 Mbit/s,  0 of 400 pings over 50ms
20261126 firmware:  736 Mbit/s, 23 of 400 pings over 50ms
20261126 + patch:   862 Mbit/s,  0 of 400 pings over 50ms

The new firmware changed how it does block ack and the driver hasn't
caught up. I sent a patch for that tonight [1].

Mine never got as slow as your 2 Mbps though. The only failed
connections I've seen here were on 6 GHz, with and without the patch,
so I can't promise it fixes that part for you. Does your gateway have
6 GHz turned on?

If you feel like trying it, there's a version for your kernel at the
bottom of this mail. Go back to linux-firmware-mediatek 20261224-1,
install base-devel, git and linux-headers, save this mail as fix.eml
and run:

  git clone --depth 1 -b v7.3.11 https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
  cd linux
  patch -p1 < ../fix.eml
  K=/usr/lib/modules/7.3.11-arch1-2
  M=$PWD/drivers/net/wireless/mediatek/mt76
  make -C $K/build M=$M modules
  sudo make -C $K/build M=$M INSTALL_MOD_DIR=updates/mt76 modules_install

Then reboot. If you want it gone again:

  sudo rm -r /usr/lib/modules/7.3.11-arch1-2/updates/mt76
  sudo depmod 7.3.11-arch1-2

If it still won't connect with the patch in, the output of
"journalctl -k -b" and "journalctl -b -u wpa_supplicant" from that boot
would help a lot. They'll have your network name and MAC addresses in
them, so blank those out first if you'd rather not share them.

Devin

[1] https://lore.kernel.org/linux-wireless/20261228023923.88006-1-lucid_duck@justthetip.ca/

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 0ededa569e9a..c392196c16be 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1099,6 +1099,7 @@ enum {
 	MCU_UNI_EVENT_RDD_REPORT = 0x11,
 	MCU_UNI_EVENT_ROC = 0x27,
 	MCU_UNI_EVENT_MBMC = 0x28,
+	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
 	MCU_UNI_EVENT_TX_DONE = 0x2d,
 	MCU_UNI_EVENT_THERMAL = 0x35,
 	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
@@ -1481,6 +1482,7 @@ enum {
 	MT_NIC_CAP_6G,
 	MT_NIC_CAP_CHIP_CAP = 0x20,
 	MT_NIC_CAP_EML_CAP = 0x22,
+	MT_NIC_CAP_BA_OFFLOAD = 0x48,
 };
 
 #define UNI_WOW_DETECT_TYPE_MAGIC		BIT(0)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index 8c3049b66a85..1c6a06d9638e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -267,6 +267,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 #endif
 	skb_queue_head_init(&dev->phy.scan_event_list);
 	skb_queue_head_init(&dev->coredump.msg_list);
+	INIT_WORK(&dev->ba_offload_work, mt7925_ba_offload_work);
+	skb_queue_head_init(&dev->ba_offload_events);
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	INIT_WORK(&dev->init_work, mt7925_init_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 7af996abe294..fab2de4ff9d5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -867,7 +867,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
 
-static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
+static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
+				 struct ieee80211_sta *sta, struct sk_buff *skb,
 				 struct mt76_wcid *wcid)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
@@ -876,7 +877,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
 	bool is_8023;
 	u16 fc, tid;
 
-	if (!sta)
+	if (!sta || dev->fw_ba_offload)
 		return;
 
 	link_sta = rcu_dereference(sta->link[wcid->link_id]);
@@ -1286,7 +1287,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
 	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
 	if (sta) {
 		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-			mt7925_tx_check_aggr(sta, t->skb, wcid);
+			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
 
 		wcid_idx = wcid->idx;
 	} else {
@@ -1694,7 +1695,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
 	sta = wcid_to_sta(wcid);
 
 	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-		mt7925_tx_check_aggr(sta, e->skb, wcid);
+		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
+				     sta, e->skb, wcid);
 	rcu_read_unlock();
 
 	skb_pull(e->skb, headroom);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index ebf454bf1eda..ebe5d2859a3d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -694,6 +694,18 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	case MCU_UNI_EVENT_TX_DONE:
 		mt7925_mcu_tx_done_event(dev, skb);
 		break;
+	case MCU_UNI_EVENT_BA_OFFLOAD:
+		/* The firmware negotiates block ack itself and keeps the
+		 * peer's block ack frames, so a TX session started by mac80211
+		 * would replace the firmware's at the peer and then time out.
+		 */
+		dev->fw_ba_offload = true;
+		if (test_bit(MT76_STATE_RUNNING, &dev->mphy.state)) {
+			skb_queue_tail(&dev->ba_offload_events, skb);
+			ieee80211_queue_work(mt76_hw(dev), &dev->ba_offload_work);
+			return;
+		}
+		break;
 	case MCU_UNI_EVENT_BSS_BEACON_LOSS:
 		mt7925_mcu_connection_loss_event(dev, skb);
 		break;
@@ -713,6 +725,88 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	dev_kfree_skb(skb);
 }
 
+static void
+mt7925_mcu_ba_offload_rx(struct mt792x_dev *dev, struct tlv *tlv)
+{
+	struct mt7925_mcu_rx_addba_tlv *addba = (void *)tlv;
+	struct mt7925_mcu_rx_delba_tlv *delba = (void *)tlv;
+	u16 tag = le16_to_cpu(tlv->tag), len = le16_to_cpu(tlv->len);
+	struct mt76_wcid *wcid;
+	u16 idx;
+	u8 tid;
+
+	if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA && len >= sizeof(*addba)) {
+		idx = le16_to_cpu(addba->wlan_idx);
+		tid = addba->tid;
+	} else if (tag == UNI_EVENT_BA_OFFLOAD_RX_DELBA &&
+		   len >= sizeof(*delba)) {
+		idx = le16_to_cpu(delba->wlan_idx);
+		tid = delba->tid;
+	} else {
+		return;
+	}
+
+	if (idx >= MT76_N_WCIDS || tid >= IEEE80211_NUM_TIDS)
+		return;
+
+	mt792x_mutex_acquire(dev);
+	wcid = rcu_dereference_protected(dev->mt76.wcid[idx],
+					 lockdep_is_held(&dev->mt76.mutex));
+	if (wcid && wcid->sta) {
+		struct mt792x_link_sta *mlink;
+
+		/* Reorder on the station's default link, as ampdu_action does */
+		mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+		wcid = &mlink->sta->deflink.wcid;
+
+		if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA)
+			mt76_rx_aggr_start(&dev->mt76, wcid, tid,
+					   le16_to_cpu(addba->ssn) >> 4,
+					   le16_to_cpu(addba->win_size));
+		else
+			mt76_rx_aggr_stop(&dev->mt76, wcid, tid);
+	}
+	mt792x_mutex_release(dev);
+}
+
+static void
+mt7925_mcu_ba_offload_event(struct mt792x_dev *dev, struct sk_buff *skb)
+{
+	struct tlv *tlv;
+	u32 tlv_len;
+
+	if (!skb_pull(skb, sizeof(struct mt7925_mcu_rxd) + 4))
+		return;
+
+	tlv_len = skb->len;
+	tlv = (struct tlv *)skb->data;
+
+	while (tlv_len >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) <= tlv_len) {
+		mt7925_mcu_ba_offload_rx(dev, tlv);
+
+		tlv_len -= le16_to_cpu(tlv->len);
+		tlv = (struct tlv *)((u8 *)tlv + le16_to_cpu(tlv->len));
+	}
+}
+
+/* The firmware reports the receive block ack sessions it agreed to and
+ * tore down. mac80211 never saw those ADDBA requests, so start and stop
+ * the reordering here instead.
+ */
+void mt7925_ba_offload_work(struct work_struct *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      ba_offload_work);
+	struct sk_buff *skb;
+
+	while ((skb = skb_dequeue(&dev->ba_offload_events))) {
+		mt7925_mcu_ba_offload_event(dev, skb);
+		dev_kfree_skb(skb);
+	}
+}
+
 void mt7925_mcu_rx_event(struct mt792x_dev *dev, struct sk_buff *skb)
 {
 	struct mt7925_mcu_rxd *rxd = (struct mt7925_mcu_rxd *)skb->data;
@@ -1126,6 +1220,10 @@ mt7925_mcu_get_nic_capability(struct mt792x_dev *dev)
 		case MT_NIC_CAP_EML_CAP:
 			mt7925_mcu_parse_eml_cap(dev, tlv->data);
 			break;
+		case MT_NIC_CAP_BA_OFFLOAD:
+			if (is_mt7925(&dev->mt76) && len > sizeof(*tlv) && tlv->data[0])
+				dev->fw_ba_offload = true;
+			break;
 		default:
 			break;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index 11f9eac13ffc..b71956507ceb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -41,6 +41,32 @@ struct mt7925_mcu_rxd {
 	u8 tlv[];
 };
 
+enum {
+	UNI_EVENT_BA_OFFLOAD_RX_ADDBA = 0,
+	UNI_EVENT_BA_OFFLOAD_RX_DELBA = 1,
+	UNI_EVENT_BA_OFFLOAD_TX_ADDBA = 2,
+};
+
+struct mt7925_mcu_rx_addba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	__le16 win_size;
+	__le16 timeout;
+	__le16 ssn;	/* sequence control, the SSN in bits 4-15 */
+	u8 token;
+	u8 tid;
+	u8 rsv[2];
+} __packed;
+
+struct mt7925_mcu_rx_delba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	u8 tid;
+	u8 rsv;
+} __packed;
+
 struct mt7925_mcu_uni_event {
 	u8 cid;
 	u8 pad[3];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index ef72b50e1a7c..5c349724922f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -367,6 +367,7 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 void mt7925_connac_mcu_set_suspend_iter(void *priv, u8 *mac,
 					struct ieee80211_vif *vif);
 void mt7925_set_ipv6_ns_work(struct work_struct *work);
+void mt7925_ba_offload_work(struct work_struct *work);
 void mt7925_nan_deferred_work(struct work_struct *work);
 
 int mt7925_mcu_set_sniffer(struct mt792x_dev *dev, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index 12c1f7868d91..6687c70e1bad 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -51,6 +51,8 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	mt76_unregister_device(&dev->mt76);
 	set_bit(MT76_REMOVED, &dev->mphy.state);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->ba_offload_work);
+	skb_queue_purge(&dev->ba_offload_events);
 	mt76_for_each_q_rx(&dev->mt76, i)
 		napi_disable(&dev->mt76.napi[i]);
 	cancel_delayed_work_sync(&pm->ps_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index f97f787b2198..be59c303739e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -364,8 +364,11 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 	/* mt792xu_disconnect() ends in mt76_free_device(), so the work has to
 	 * go before it rather than after mt76_unregister_device() as on PCI.
 	 */
-	if (dev)
+	if (dev) {
 		cancel_work_sync(&dev->nan_deferred_work);
+		cancel_work_sync(&dev->ba_offload_work);
+		skb_queue_purge(&dev->ba_offload_events);
+	}
 
 	mt792xu_disconnect(usb_intf);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 7b838a8655be..802768b98f91 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -315,6 +315,7 @@ struct mt792x_dev {
 	bool hif_resumed:1;
 	bool regd_change:1;
 	bool skip_wpdma_reinit:1;
+	bool fw_ba_offload;
 	wait_queue_head_t wait;
 
 	struct work_struct init_work;
@@ -335,6 +336,9 @@ struct mt792x_dev {
 	/* IPv6 addresses for WoWLAN */
 	struct sk_buff_head ipv6_ns_list;
 
+	struct work_struct ba_offload_work;
+	struct sk_buff_head ba_offload_events;
+
 	enum environment_cap country_ie_env;
 	u32 backup_l1;
 	u32 backup_l2;
