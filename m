Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0381606A337
	for <linux-firmware@archiver.kernel.org>; Sat, 19 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lI3vXiVv
Received: by smtp.kernel.org (Postfix)
	id CB0021F000D9; Sat, 19 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797691293;
	b=pAKELrFyKW86j6fcmem7fLi2lzgCm0sIozRAySLahuOObE+ZjSrVIHdr2FipQPaNWHBb
	 DZikSp7AJu8Hiv0F9J692gFXTBdGIwie3vfABWd2nHrA0K3HOnixRiMkbg9rnWmqhZC1+
	 iY4Jvwaj3Oc7QFyq2jz4j7d6LZVwlw9ol7BUrdVWlS3NkBTCLMabIH0iTgoSKBY8MOcus
	 ODb3P9PMkFa3sVMPUw8wlcZEISzPpBFYnW8ebaK4oJVnhIpEzonv8+C5cChXuUXtMuiuK
	 Zaf9TV42L4Gbudyw1XkPsdZYYk5VI9xeVUKpSTSqfAJIQSaH8RQM1bGDl9Z22b0y+ag==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ncjHGEGR0kFA3oujClG917AE9qriG8aTF4Um/NaL4SQ=;
	b=00/uPdPliXSN/eSooj95nv6xbU9iOmf3JEK+boLi0PQ9NrEwt+BSfF/oCDk5nDDxO+gL
	 UVQdr8UpueLXpV8H/Li/RUIpOxZRyHRZBwsdZfCX7xbltBKqouABo8UblSRNNSxQOk+X8
	 6KfF6F+JkeXe0Bm5QDqXoozGWn/xidrGmaCtBpuGRiauRXQIxm9MBLC47+/iPY8FcSTHZ
	 tZL/S9IqSoNAKTZIPA4vTBCcJ6kdwE23LQMUPP6CacKZf3+mzqJV/M03XMXvUqmrkWG/t
	 tYiWK1U2CgSZuJtcSy6nG9A93eQl0wLcikJvHeeFo8+YSXUaU9UyyBNo7RpzhzzC8GA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lI3vXiVv;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A2001F000DC
	for <linux-firmware@kernel.org>; Sat, 19 Dec 2026 14:41:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lI3vXiVv
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9A2001F000DC
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9528b562a48so19473385a.1
        for <linux-firmware@kernel.org>; Sat, 19 Dec 2026 06:41:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797691291; cv=none;
        d=google.com; s=arc-20260327;
        b=LVfEZs1lQZAbps0IArbdMvh4mdMhqgorE70vIp1iYzl4GTjdGuMfpptmt6x3Z1DJlk
         JC3+Oa/OxMMJ8HovUmBhOUejI8yyB91JTRV7h2uhEmDPWMbhvzd9XbqpNWGRuyL/RPSI
         FkF8AkPtW6iPxdgjWg/uH00wH2zYITyEEee93x4Nu1A/RuAHgYaimWt7FEaLbatM21JW
         Sgq468Wa+cQGDsCBEsZL5KKgw0mMrsMjGkfSzeA6G7AIyI5lslz1jeki7zOW8VZqP/6j
         RMQZhRtMKFd1vKMzWTgKYLOWwIn92Jyms7ZzBtAyQTaR15Fhuygj+Qm9WAkFslrG+dp5
         8uNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ncjHGEGR0kFA3oujClG917AE9qriG8aTF4Um/NaL4SQ=;
        fh=Ou59WSfvgX5mXmGJMdwKzZyinMk7ZjAblKrQxgkRNJA=;
        b=SS4NRB+JrEXB4hiMGGnbr8MyHZggPM3YvzXZ+n5UBSOmJ5fWbJR07Qjbuz2QsOkWWq
         TjScROhs3opj5nahd3oF80jNN/spusXywuFFZA8agy75cMGlyFgiQIyBuVj2fvEuG+U0
         s3DBv/i+rrYItWplqP66q2OoJBXYW3S967VIYaHRG4C+vefJKVDB3ZDIdkQaZ/lnbFXL
         kNFB3OTCHb70yuD150YzaON47f0aI3h53WLEdA8O1SCZ5CjHMY/bS2gX3rqpLBST8g2K
         5Ad5W6HVKVV3ZgV2pAIjmiF62gAnde2oLomXnpR0guJJPes5kQUw4fVuqM6ngyUDBtYZ
         SgvQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691291; x=1798296091; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncjHGEGR0kFA3oujClG917AE9qriG8aTF4Um/NaL4SQ=;
        b=lI3vXiVvBgwf35ErZ/o3TFMIeDSwG9XLgwqWPrJiReUXS3gO7AneoyEePR6mWrinEa
         tWw413rS5e0bA4Buo/C6zH3qq9mpVfcu7YT8E4LQOyRwZrbL8+czM9/7T0Uwvgr6+YrX
         go1aUdaeA4JzU6zTLyjYn7yFmjoRf7t5IzdbvIKmfWPumCA+jxJcAEpkb6GudkpjQVNi
         GkmRPfCrjAa7EFToEt39FqU2LdazCpLOMVdIc4QnHUQoZduT8rSY4Fi9/63iFcc4vDlG
         fzk/DhKLLic1QD3dPJ0XzSKQ5z7UOjHp/pcw5RdeDqoLR1KOtRgKkSX4cg2fmpEzJ/1T
         7NCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691291; x=1798296091;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ncjHGEGR0kFA3oujClG917AE9qriG8aTF4Um/NaL4SQ=;
        b=XVpbKybWVHG19w+qhYGJQ7v9GsBr+Er9yK/6b6kvhzCT9b3Rsjc+uinsFK8sUr9+JC
         PkBGqKzrznTDSuB1PVn07+a7zMhrLSkrvWqam9okSwoLy6yxZ5i/oWW0IQMVESv1Xt0t
         ekbdw+AMwVRr9ULTHKwQDcOt77lx3rbibrS+RJkOY5lyTXC+mKp6IFChGZpZwo+6WMcM
         pM3/bkvUphX/iFcnTN+8bS94wgVcx/884Dq0EyJ5cQ3ork3PZKjicFlPwgygNt18jZVN
         ViJ4svAN/rEcBiiV4Zsc4f4omSjPBXgZ64vF2ttnNK5K6tfTxbzs8ZapN6FtskaNquRW
         wDew==
X-Forwarded-Encrypted: i=1; AL+hErHaTxpbSJBjBkNQjlLdAOmht90WfFlghww6m/A3kaVHKQiUkAcy8GYTj2/H30U5yd+tk87BFQyplDXlVX9hcA==@kernel.org
X-Gm-Message-State: AB4q+uGfJFQqNk60Aw9d3CaIHumWskdaHq43cr/4dW9I0J2AvAQQQMTR
	utKrzGEFD9aQHdxKPc2Jfu0bFE1VC90Xg+Ibxt3vvNMqX4Ot9UiIZcuWyv17GjtENkLeoesIXus
	tpntOeL+EYRTWccuf/h4w0qryTffNN+j0Sd/mwaTGbnqo
X-Gm-Gg: AZFdTZeddSQ/D0YJqBRApDKaQCQMRPyAATsPxjHCdkHo6/JHYiDxekolcCAUEbhoDeY
	35hKXTY0pwdKCCh9eKuvEV+0shjJvKk+Ug5dqHagvSOck4AyTRdemOhq3uy65lgIvqoV6EylUBk
	hiQwsBn/xjVjGeZB5ZWIob67VAO1atedhmo0u/k5AsNlci/A+kqmKQk6IMna6g8u43DZIGTKhIC
	otjj4pHHYE3Eshe3LwI5Youc4BmObohhIqYekiVmtqtw20apuJMy+yuWqYgeu+e7d+ul8RjPetv
	M5ljJyYFDfEKvB2NA1lBMNxgOTq8QvAhnepOHsb/cciLHbGEs6CGjl0MRxi0SbWZLhztXZ5EWiL
	TBnbeuMeeLbLd4V8osA123uj5Am0gc/vDMLW5/D3ddhn3ULQJb9zwjLaKqA==
X-Received: by 2002:a05:620a:28cd:b0:94b:fe90:8697 with SMTP id
 af79cd13be357-951def4ca3dmr307773285a.78.1797691291425; Sat, 19 Dec 2026
 06:41:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Tan Jeng How <jenghow.tan@gmail.com>
Date: Sat, 19 Dec 2026 23:41:20 +0900
X-Gm-Features: Aa3M54qIX5j3ZRoIYAogHiJ4D-oCx24oqEODC44_M99nd2lGjNOMbjuZSowGt-g
Message-ID: <CAM+dfp9Jj-HzYV6k1dEeAPOxhuGPjOHTpRC7mHhEn6yuRKx8wQ@mail.gmail.com>
Subject: 
To: linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="000000000000d75feb0662fd9e7c"
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d75feb0662fd9e7c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

--- Summary ---

On an HP EliteBook 645 14" G10 with a Realtek RTL8852CE (rtw89_8852ce),
connecting to a 5 GHz 80 MHz VHT WPA2 AP makes the firmware assert
repeatedly in the power-save (LPS) path. Every assert triggers an L2 SER
reset + ieee80211_restart_hw; the firmware asserts again immediately, so
the driver loops once per ~0.4-1 s and floods dmesg. Disabling Wi-Fi
power save completely stops the loop.

A second, more serious bug was hit while the SER loop was active:
disabling Wi-Fi via rfkill (GNOME quick-settings toggle) deadlocks the
kernel inside rtw89_core_free_sta_pending_forbid_ba() on NetworkManager's
task, causing RCU stalls on that CPU and hanging systemd/logind/udev
until a forced power-off is required.

--- Environment ---

  Hardware:   HP EliteBook 645 14 inch G10 Notebook PC (BIOS V77 01.14.00)
  Wi-Fi:      Realtek RTL8852CE 802.11ax, PCI 0000:02:00.0
  Driver:     rtw89_8852ce (in-tree)
  Firmware:   rtw89/rtw8852c_fw-2.bin
              Firmware version 0.27.138.1 (3e6fe838), cmd version 0
              linux-firmware 1:20261124-1
  Kernel:     7.3.9-1-cachyos (also reproduced on 7.3.8-1-cachyos;
              drivers/net/wireless/realtek/rtw89 sources are byte-identical
              between v7.3.8 and v7.3.9, and the revert did not change
              behaviour)
  AP:         5 GHz channel 44 (5220 MHz), 80 MHz, VHT, WPA2-PSK (CCMP),
              signal ~-49 dBm (SSID/BSSID redacted)
  System:     Arch-based (CachyOS), NetworkManager 1.58.1-3, wpa_supplicant

--- Symptom 1: firmware assertion loop in LPS path ---

After association succeeds (about 3 s later), the firmware asserts:

  rtw89_8852ce 0000:02:00.0: FW status =3D 0xcc001228
  rtw89_8852ce 0000:02:00.0: FW BADADDR =3D 0x0
  rtw89_8852ce 0000:02:00.0: FW EPC/RA =3D 0x20148bb2
  rtw89_8852ce 0000:02:00.0: FW MISC =3D 0x0
  rtw89_8852ce 0000:02:00.0: R_AX_HALT_C2H =3D 0x30000036
  rtw89_8852ce 0000:02:00.0: R_AX_HALT_C2H_CTRL =3D 0x0
  rtw89_8852ce 0000:02:00.0: R_AX_HALT_H2C =3D 0x0
  rtw89_8852ce 0000:02:00.0: R_AX_HALT_H2C_CTRL =3D 0x0
  rtw89_8852ce 0000:02:00.0: R_AX_SER_DBG_INFO =3D 0x0
  rtw89_8852ce 0000:02:00.0: [ERR]fw PC =3D 0x20150b6a   (repeated ~15x)
  rtw89_8852ce 0000:02:00.0: SER catches error: 0x4000
  rtw89_8852ce 0000:02:00.0: firmware failed to ack for leaving ps mode
  rtw89_8852ce 0000:02:00.0: SER catches error: 0x4000
  rtw89_8852ce 0000:02:00.0: c2h reg timeout
  rtw89_8852ce 0000:02:00.0: rtw89: failed to leave lps state
  ieee80211 phy0: Hardware restart was requested

The FW PC (0x20150b6a) and EPC/RA (0x20148bb2) are identical on every
iteration. The firmware backtrace dump also fails to parse:

  rtw89_8852ce 0000:02:00.0: FW backtrace invalid key: 0x637d08e8   (etc.)

Rate observed: 2,515 "SER catches error: 0x4000" and 1,233 "Hardware
restart was requested" in 23 minutes (one boot), ~65,000 rtw89 log
lines in another boot (~26 min). The journal rotates every 1-2 minutes
because of the log flood.

--- Source-level analysis of symptom 1 ---

- 0x4000 is MAC_AX_ERR_ASSERTION (mac.h). It comes from the halt_c2h
  interrupt: rtw89_mac_get_err_status() reads R_AX_HALT_C2H=3D0x30000036,
  decodes scenario WCPU_ASSERTION and returns MAC_AX_ERR_ASSERTION;
  the PCI IRQ thread then calls rtw89_ser_notify() (ser.c).
- The assert happens while the driver manages leisure power save (LPS):
  rtw89_recalc_lps() (ps.c) sets lps_enabled only when there is a single
  STA vif with vif->cfg.ps (mac80211 power save) set; then
  rtw89_track_ps_work/rtw89_track_work (every 2 s) call
  rtw89_enter_lps()/rtw89_leave_lps().
- Around the assert, the LPS-leave path fails:
  rtw89_mac_power_mode_change() (mac.c, 3 RPWM tries) logs "firmware
  failed to ack for leaving ps mode" and calls rtw89_ser_notify();
  rtw89_fw_receive_lps_h2c_check() / rtw89_fw_leave_lps_check() (ps.c)
  log "c2h reg timeout" (fw.c) and "failed to leave lps state", and at
  RTW89_PS_HANG_MAX_CNT (3) call rtw89_ser_notify(MAC_AX_ERR_ASSERTION).
- MAC_AX_ERR_ASSERTION takes the default branch in rtw89_ser_notify()
  (err >=3D MAC_AX_ERR_L2_ERR_AH_DMA && err <=3D MAC_AX_GET_ERR_MAX), givin=
g
  SER_EV_L2_RESET -> ser_l2_reset_st_hdl() -> rtw89_core_stop() +
  ieee80211_restart_hw() ("Hardware restart was requested"), after which
  mac80211 reconfigures and the firmware asserts again right away.

--- Workaround (verified) ---

Disabling Wi-Fi power save stops the loop immediately and completely:

  iw dev wlan0 set power_save off
  or persistently via NetworkManager (drop-in):
    /etc/NetworkManager/conf.d/20-wifi-powersave-off.conf
      [connection]
      wifi.powersave =3D 2
    and reconnect.

Last SER line was at the same second power save was disabled; the
counter stayed frozen, no further rtw89 errors occurred, Wi-Fi stayed
connected and passing traffic, and the setting persisted across reboot
via the NetworkManager drop-in. With power save on, the loop resumes
within ~3 s of association.

--- Symptom 2: hard lockup in rtw89_core_free_sta_pending_forbid_ba ---

While the SER loop above was running, toggling Wi-Fi off in the GNOME
quick-settings menu caused NetworkManager (PID 723) to write to
/dev/rfkill. The kernel then spun forever on CPU 8 inside
rtw89_core_free_sta_pending_forbid_ba():

  rcu: INFO: rcu_preempt self-detected stall on CPU
  rcu: 8-....: ... (t=3D60000 jiffies ...)
  CPU: 8 UID: 0 PID: 723 Comm: NetworkManager Not tainted ... PREEMPT(full)
  RIP: 0010:rtw89_core_free_sta_pending_forbid_ba+0x86/0x90 [rtw89_core]
  Call Trace:
   rtw89_ops_sta_state+0x386/0x570 [rtw89_core]
   drv_sta_state+0xb6/0x600 [mac80211]
   _sta_info_move_state+0x431/0x540 [mac80211]
   __sta_info_destroy_part2+0xa7/0x160 [mac80211]
   __sta_info_flush+0x105/0x360 [mac80211]
   ieee80211_set_disassoc+0x2e0/0x9f0 [mac80211]
   ieee80211_mgd_deauth+0x419/0x5e0 [mac80211]
   cfg80211_mlme_deauth+0xfc/0x1c0 [cfg80211]
   cfg80211_mlme_down+0x61/0x90 [cfg80211]
   cfg80211_disconnect+0x18d/0x210 [cfg80211]
   cfg80211_leave+0xc0/0xe0 [cfg80211]
   cfg80211_netdev_notifier_call+0x91/0x5d0 [cfg80211]
   __dev_close_many+0xc5/0x290
   netif_close_many+0x39/0x1f0
   netif_close+0x60/0xc0
   dev_close+0x51/0xa0
   cfg80211_shutdown_all_interfaces+0x56/0x100 [cfg80211]
   cfg80211_rfkill_set_block+0x25/0x40 [cfg80211]
   rfkill_set_block+0x98/0x140 [rfkill]
   rfkill_fop_write+0x197/0x1f0 [rfkill]
   __x64_sys_write+0x38f/0x470

An expedited RCU stall was reported 90 s later with the same RIP
(+0x6d/0x90). Because the loop runs under spin_lock_bh(&rtwdev->ba_lock)
with preemption disabled, the CPU never reaches a quiescent state.
Consequences:

  INFO: task systemd:1 blocked for more than 122 seconds.
  INFO: task systemd:1 is blocked on a mutex likely owned by task
(udev-worker):23384.
  INFO: task khugepaged:103 blocked for more than 122 seconds.
  INFO: task systemd:2324 blocked for more than 122 seconds.
  INFO: task kworker/0:1:14118 blocked on a mutex likely owned by task
NetworkManager:723.
  ... (kworker/0:0, kworker/u48:5, kworker/u48:1, kworker/u48:11 likewise)
  INFO: task (udev-worker):23384 blocked for more than 122 seconds.
    (udev-worker in cgroup_procs_write -> percpu_down_write ->
rcu_sync_enter
     -> synchronize_rcu_normal -> wait_for_completion)
  systemd-logind: Failed to get load state of poweroff.target: Connection
timed out
  gnome-session-service: Failed to call CanPowerOff. Something is very
wrong with logind!
  gnome-shell: Failed to switch VT: Timeout was reached

The machine was completely unresponsive; only forced power-off recovered it=
.

--- Source-level analysis of symptom 2 ---

rtw89_core_free_sta_pending_forbid_ba() (core.c) walks
rtwdev->forbid_ba_list with list_for_each_entry_safe() under
spin_lock_bh(&rtwdev->ba_lock). The same list node rtwtxq->list is reused
for both rtwdev->ba_list and rtwdev->forbid_ba_list:

  - rtw89_core_txq_check_agg(): list_add_tail(&rtwtxq->list,
&rtwdev->ba_list)
  - rtw89_core_stop_tx_ba_session(): test_and_set_bit(RTW89_TXQ_F_FORBID_BA=
)
    then list_add_tail(&rtwtxq->list, &rtwdev->forbid_ba_list) --
    no check that the txq is not already on ba_list.
  - _rtw89_core_set_tid_config(): clears RTW89_TXQ_F_FORBID_BA without
    list_del(), and on disable does list_del_init() + set_bit() without
    adding to any list.
  - rtw89_forbid_ba_work() / rtw89_core_free_sta_pending_forbid_ba()
    list_del_init() entries from forbid_ba_list.

A txq being on (or re-added to) the wrong list corrupts the list
pointers, making the list_for_each_entry_safe() traversal loop forever
(or dereference a bogus entry). This code is unchanged in current
mainline (7.4-rc8).

--- Upstream status / version notes ---

- v7.3.8 and v7.3.9 rtw89 source is identical; reverting the kernel does
  not help.
- Current mainline (7.4-rc8 as of 2026-12-17) has no fix for the RTL8852CE
  LPS firmware assertion and still has the ba_list/forbid_ba_list shared
  list_head pattern.
- Two rtw89 SER fixes landed after v7.3.9 and are not in 7.3.y (nor
  marked Cc: stable):
    533c404af22c  wifi: rtw89: ser: reset map of associated links when L2
SER
    3b68565ba767  wifi: rtw89: use one single BA CAM entry per MLD instead
of per link
  These matter when L2 SER repeats at this rate (stale
  assoc_link_on_macid[] entries across ieee80211_restart_hw).

--- Request ---

1. Please investigate the RTL8852CE firmware assertion on LPS leave with
   rtw8852c_fw-2.bin 0.27.138.1 (firmware fix or driver-side workaround),
   and consider whether disabling LPS / a quirk for this combination is
   appropriate.
2. Please review the forbid_ba_list/ba_list list corruption in
   rtw89_core_free_sta_pending_forbid_ba() / rtw89_core_stop_tx_ba_session(=
)
   (potentially using separate list_head fields or fixing the add/del
   invariants).
3. Consider queueing the two post-7.3.9 SER fixes for stable 7.3.y.

Happy to provide full dmesg, journal excerpts, or test patches.

--=20
Best Regards,
Tan Jeng How
=E9=99=88=E6=94=BF=E8=B1=AA

--000000000000d75feb0662fd9e7c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>--- Summary ---<br><br>On an HP EliteBook 645 14&quot=
; G10 with a Realtek RTL8852CE (rtw89_8852ce),<br>connecting to a 5 GHz 80 =
MHz VHT WPA2 AP makes the firmware assert<br>repeatedly in the power-save (=
LPS) path. Every assert triggers an L2 SER<br>reset + ieee80211_restart_hw;=
 the firmware asserts again immediately, so<br>the driver loops once per ~0=
.4-1 s and floods dmesg. Disabling Wi-Fi<br>power save completely stops the=
 loop.<br><br>A second, more serious bug was hit while the SER loop was act=
ive:<br>disabling Wi-Fi via rfkill (GNOME quick-settings toggle) deadlocks =
the<br>kernel inside rtw89_core_free_sta_pending_forbid_ba() on NetworkMana=
ger&#39;s<br>task, causing RCU stalls on that CPU and hanging systemd/login=
d/udev<br>until a forced power-off is required.</div><div><br></div><div>--=
- Environment ---<br><br>=C2=A0 Hardware: =C2=A0 HP EliteBook 645 14 inch G=
10 Notebook PC (BIOS V77 01.14.00)<br>=C2=A0 Wi-Fi: =C2=A0 =C2=A0 =C2=A0Rea=
ltek RTL8852CE 802.11ax, PCI 0000:02:00.0<br>=C2=A0 Driver: =C2=A0 =C2=A0 r=
tw89_8852ce (in-tree)<br>=C2=A0 Firmware: =C2=A0 rtw89/rtw8852c_fw-2.bin<br=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Firmware version 0.27.138=
.1 (3e6fe838), cmd version 0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 linux-firmware 1:20261124-1<br>=C2=A0 Kernel: =C2=A0 =C2=A0 7.3.9-1-=
cachyos (also reproduced on 7.3.8-1-cachyos;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 drivers/net/wireless/realtek/rtw89 sources are byte-i=
dentical<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 between v7.3.8=
 and v7.3.9, and the revert did not change<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 behaviour)<br>=C2=A0 AP: =C2=A0 =C2=A0 =C2=A0 =C2=A0 5=
 GHz channel 44 (5220 MHz), 80 MHz, VHT, WPA2-PSK (CCMP),<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 signal ~-49 dBm (SSID/BSSID redacted)<br=
>=C2=A0 System: =C2=A0 =C2=A0 Arch-based (CachyOS), NetworkManager 1.58.1-3=
, wpa_supplicant<br><br>--- Symptom 1: firmware assertion loop in LPS path =
---<br><br>After association succeeds (about 3 s later), the firmware asser=
ts:<br><br>=C2=A0 rtw89_8852ce 0000:02:00.0: FW status =3D 0xcc001228<br>=
=C2=A0 rtw89_8852ce 0000:02:00.0: FW BADADDR =3D 0x0<br>=C2=A0 rtw89_8852ce=
 0000:02:00.0: FW EPC/RA =3D 0x20148bb2<br>=C2=A0 rtw89_8852ce 0000:02:00.0=
: FW MISC =3D 0x0<br>=C2=A0 rtw89_8852ce 0000:02:00.0: R_AX_HALT_C2H =3D 0x=
30000036<br>=C2=A0 rtw89_8852ce 0000:02:00.0: R_AX_HALT_C2H_CTRL =3D 0x0<br=
>=C2=A0 rtw89_8852ce 0000:02:00.0: R_AX_HALT_H2C =3D 0x0<br>=C2=A0 rtw89_88=
52ce 0000:02:00.0: R_AX_HALT_H2C_CTRL =3D 0x0<br>=C2=A0 rtw89_8852ce 0000:0=
2:00.0: R_AX_SER_DBG_INFO =3D 0x0<br>=C2=A0 rtw89_8852ce 0000:02:00.0: [ERR=
]fw PC =3D 0x20150b6a =C2=A0 (repeated ~15x)<br>=C2=A0 rtw89_8852ce 0000:02=
:00.0: SER catches error: 0x4000<br>=C2=A0 rtw89_8852ce 0000:02:00.0: firmw=
are failed to ack for leaving ps mode<br>=C2=A0 rtw89_8852ce 0000:02:00.0: =
SER catches error: 0x4000<br>=C2=A0 rtw89_8852ce 0000:02:00.0: c2h reg time=
out<br>=C2=A0 rtw89_8852ce 0000:02:00.0: rtw89: failed to leave lps state<b=
r>=C2=A0 ieee80211 phy0: Hardware restart was requested<br><br>The FW PC (0=
x20150b6a) and EPC/RA (0x20148bb2) are identical on every<br>iteration. The=
 firmware backtrace dump also fails to parse:<br><br>=C2=A0 rtw89_8852ce 00=
00:02:00.0: FW backtrace invalid key: 0x637d08e8 =C2=A0 (etc.)<br><br>Rate =
observed: 2,515 &quot;SER catches error: 0x4000&quot; and 1,233 &quot;Hardw=
are<br>restart was requested&quot; in 23 minutes (one boot), ~65,000 rtw89 =
log<br>lines in another boot (~26 min). The journal rotates every 1-2 minut=
es<br>because of the log flood.<br><br>--- Source-level analysis of symptom=
 1 ---<br><br>- 0x4000 is MAC_AX_ERR_ASSERTION (mac.h). It comes from the h=
alt_c2h<br>=C2=A0 interrupt: rtw89_mac_get_err_status() reads R_AX_HALT_C2H=
=3D0x30000036,<br>=C2=A0 decodes scenario WCPU_ASSERTION and returns MAC_AX=
_ERR_ASSERTION;<br>=C2=A0 the PCI IRQ thread then calls rtw89_ser_notify() =
(ser.c).<br>- The assert happens while the driver manages leisure power sav=
e (LPS):<br>=C2=A0 rtw89_recalc_lps() (ps.c) sets lps_enabled only when the=
re is a single<br>=C2=A0 STA vif with vif-&gt;<a href=3D"http://cfg.ps">cfg=
.ps</a> (mac80211 power save) set; then<br>=C2=A0 rtw89_track_ps_work/rtw89=
_track_work (every 2 s) call<br>=C2=A0 rtw89_enter_lps()/rtw89_leave_lps().=
<br>- Around the assert, the LPS-leave path fails:<br>=C2=A0 rtw89_mac_powe=
r_mode_change() (mac.c, 3 RPWM tries) logs &quot;firmware<br>=C2=A0 failed =
to ack for leaving ps mode&quot; and calls rtw89_ser_notify();<br>=C2=A0 rt=
w89_fw_receive_lps_h2c_check() / rtw89_fw_leave_lps_check() (ps.c)<br>=C2=
=A0 log &quot;c2h reg timeout&quot; (fw.c) and &quot;failed to leave lps st=
ate&quot;, and at<br>=C2=A0 RTW89_PS_HANG_MAX_CNT (3) call rtw89_ser_notify=
(MAC_AX_ERR_ASSERTION).<br>- MAC_AX_ERR_ASSERTION takes the default branch =
in rtw89_ser_notify()<br>=C2=A0 (err &gt;=3D MAC_AX_ERR_L2_ERR_AH_DMA &amp;=
&amp; err &lt;=3D MAC_AX_GET_ERR_MAX), giving<br>=C2=A0 SER_EV_L2_RESET -&g=
t; ser_l2_reset_st_hdl() -&gt; rtw89_core_stop() +<br>=C2=A0 ieee80211_rest=
art_hw() (&quot;Hardware restart was requested&quot;), after which<br>=C2=
=A0 mac80211 reconfigures and the firmware asserts again right away.<br><br=
>--- Workaround (verified) ---<br><br>Disabling Wi-Fi power save stops the =
loop immediately and completely:<br><br>=C2=A0 iw dev wlan0 set power_save =
off<br>=C2=A0 or persistently via NetworkManager (drop-in):<br>=C2=A0 =C2=
=A0 /etc/NetworkManager/conf.d/20-wifi-powersave-off.conf<br>=C2=A0 =C2=A0 =
=C2=A0 [connection]<br>=C2=A0 =C2=A0 =C2=A0 wifi.powersave =3D 2<br>=C2=A0 =
=C2=A0 and reconnect.<br><br>Last SER line was at the same second power sav=
e was disabled; the<br>counter stayed frozen, no further rtw89 errors occur=
red, Wi-Fi stayed<br>connected and passing traffic, and the setting persist=
ed across reboot<br>via the NetworkManager drop-in. With power save on, the=
 loop resumes<br>within ~3 s of association.<br><br>--- Symptom 2: hard loc=
kup in rtw89_core_free_sta_pending_forbid_ba ---<br><br>While the SER loop =
above was running, toggling Wi-Fi off in the GNOME<br>quick-settings menu c=
aused NetworkManager (PID 723) to write to<br>/dev/rfkill. The kernel then =
spun forever on CPU 8 inside<br>rtw89_core_free_sta_pending_forbid_ba():<br=
><br>=C2=A0 rcu: INFO: rcu_preempt self-detected stall on CPU<br>=C2=A0 rcu=
: 8-....: ... (t=3D60000 jiffies ...)<br>=C2=A0 CPU: 8 UID: 0 PID: 723 Comm=
: NetworkManager Not tainted ... PREEMPT(full)<br>=C2=A0 RIP: 0010:rtw89_co=
re_free_sta_pending_forbid_ba+0x86/0x90 [rtw89_core]<br>=C2=A0 Call Trace:<=
br>=C2=A0 =C2=A0rtw89_ops_sta_state+0x386/0x570 [rtw89_core]<br>=C2=A0 =C2=
=A0drv_sta_state+0xb6/0x600 [mac80211]<br>=C2=A0 =C2=A0_sta_info_move_state=
+0x431/0x540 [mac80211]<br>=C2=A0 =C2=A0__sta_info_destroy_part2+0xa7/0x160=
 [mac80211]<br>=C2=A0 =C2=A0__sta_info_flush+0x105/0x360 [mac80211]<br>=C2=
=A0 =C2=A0ieee80211_set_disassoc+0x2e0/0x9f0 [mac80211]<br>=C2=A0 =C2=A0iee=
e80211_mgd_deauth+0x419/0x5e0 [mac80211]<br>=C2=A0 =C2=A0cfg80211_mlme_deau=
th+0xfc/0x1c0 [cfg80211]<br>=C2=A0 =C2=A0cfg80211_mlme_down+0x61/0x90 [cfg8=
0211]<br>=C2=A0 =C2=A0cfg80211_disconnect+0x18d/0x210 [cfg80211]<br>=C2=A0 =
=C2=A0cfg80211_leave+0xc0/0xe0 [cfg80211]<br>=C2=A0 =C2=A0cfg80211_netdev_n=
otifier_call+0x91/0x5d0 [cfg80211]<br>=C2=A0 =C2=A0__dev_close_many+0xc5/0x=
290<br>=C2=A0 =C2=A0netif_close_many+0x39/0x1f0<br>=C2=A0 =C2=A0netif_close=
+0x60/0xc0<br>=C2=A0 =C2=A0dev_close+0x51/0xa0<br>=C2=A0 =C2=A0cfg80211_shu=
tdown_all_interfaces+0x56/0x100 [cfg80211]<br>=C2=A0 =C2=A0cfg80211_rfkill_=
set_block+0x25/0x40 [cfg80211]<br>=C2=A0 =C2=A0rfkill_set_block+0x98/0x140 =
[rfkill]<br>=C2=A0 =C2=A0rfkill_fop_write+0x197/0x1f0 [rfkill]<br>=C2=A0 =
=C2=A0__x64_sys_write+0x38f/0x470<br><br>An expedited RCU stall was reporte=
d 90 s later with the same RIP<br>(+0x6d/0x90). Because the loop runs under=
 spin_lock_bh(&amp;rtwdev-&gt;ba_lock)<br>with preemption disabled, the CPU=
 never reaches a quiescent state.<br>Consequences:<br><br>=C2=A0 INFO: task=
 systemd:1 blocked for more than 122 seconds.<br>=C2=A0 INFO: task systemd:=
1 is blocked on a mutex likely owned by task (udev-worker):23384.<br>=C2=A0=
 INFO: task khugepaged:103 blocked for more than 122 seconds.<br>=C2=A0 INF=
O: task systemd:2324 blocked for more than 122 seconds.<br>=C2=A0 INFO: tas=
k kworker/0:1:14118 blocked on a mutex likely owned by task NetworkManager:=
723.<br>=C2=A0 ... (kworker/0:0, kworker/u48:5, kworker/u48:1, kworker/u48:=
11 likewise)<br>=C2=A0 INFO: task (udev-worker):23384 blocked for more than=
 122 seconds.<br>=C2=A0 =C2=A0 (udev-worker in cgroup_procs_write -&gt; per=
cpu_down_write -&gt; rcu_sync_enter<br>=C2=A0 =C2=A0 =C2=A0-&gt; synchroniz=
e_rcu_normal -&gt; wait_for_completion)<br>=C2=A0 systemd-logind: Failed to=
 get load state of poweroff.target: Connection timed out<br>=C2=A0 gnome-se=
ssion-service: Failed to call CanPowerOff. Something is very wrong with log=
ind!<br>=C2=A0 gnome-shell: Failed to switch VT: Timeout was reached<br><br=
>The machine was completely unresponsive; only forced power-off recovered i=
t.<br><br>--- Source-level analysis of symptom 2 ---<br><br>rtw89_core_free=
_sta_pending_forbid_ba() (core.c) walks<br>rtwdev-&gt;forbid_ba_list with l=
ist_for_each_entry_safe() under<br>spin_lock_bh(&amp;rtwdev-&gt;ba_lock). T=
he same list node rtwtxq-&gt;list is reused<br>for both rtwdev-&gt;ba_list =
and rtwdev-&gt;forbid_ba_list:<br><br>=C2=A0 - rtw89_core_txq_check_agg(): =
list_add_tail(&amp;rtwtxq-&gt;list, &amp;rtwdev-&gt;ba_list)<br>=C2=A0 - rt=
w89_core_stop_tx_ba_session(): test_and_set_bit(RTW89_TXQ_F_FORBID_BA)<br>=
=C2=A0 =C2=A0 then list_add_tail(&amp;rtwtxq-&gt;list, &amp;rtwdev-&gt;forb=
id_ba_list) --<br>=C2=A0 =C2=A0 no check that the txq is not already on ba_=
list.<br>=C2=A0 - _rtw89_core_set_tid_config(): clears RTW89_TXQ_F_FORBID_B=
A without<br>=C2=A0 =C2=A0 list_del(), and on disable does list_del_init() =
+ set_bit() without<br>=C2=A0 =C2=A0 adding to any list.<br>=C2=A0 - rtw89_=
forbid_ba_work() / rtw89_core_free_sta_pending_forbid_ba()<br>=C2=A0 =C2=A0=
 list_del_init() entries from forbid_ba_list.<br><br>A txq being on (or re-=
added to) the wrong list corrupts the list<br>pointers, making the list_for=
_each_entry_safe() traversal loop forever<br>(or dereference a bogus entry)=
. This code is unchanged in current<br>mainline (7.4-rc8).<br><br>--- Upstr=
eam status / version notes ---<br><br>- v7.3.8 and v7.3.9 rtw89 source is i=
dentical; reverting the kernel does<br>=C2=A0 not help.<br>- Current mainli=
ne (7.4-rc8 as of 2026-12-17) has no fix for the RTL8852CE<br>=C2=A0 LPS fi=
rmware assertion and still has the ba_list/forbid_ba_list shared<br>=C2=A0 =
list_head pattern.<br>- Two rtw89 SER fixes landed after v7.3.9 and are not=
 in 7.3.y (nor<br>=C2=A0 marked Cc: stable):<br>=C2=A0 =C2=A0 533c404af22c =
=C2=A0wifi: rtw89: ser: reset map of associated links when L2 SER<br>=C2=A0=
 =C2=A0 3b68565ba767 =C2=A0wifi: rtw89: use one single BA CAM entry per MLD=
 instead of per link<br>=C2=A0 These matter when L2 SER repeats at this rat=
e (stale<br>=C2=A0 assoc_link_on_macid[] entries across ieee80211_restart_h=
w).<br><br>--- Request ---<br><br>1. Please investigate the RTL8852CE firmw=
are assertion on LPS leave with<br>=C2=A0 =C2=A0rtw8852c_fw-2.bin 0.27.138.=
1 (firmware fix or driver-side workaround),<br>=C2=A0 =C2=A0and consider wh=
ether disabling LPS / a quirk for this combination is<br>=C2=A0 =C2=A0appro=
priate.<br>2. Please review the forbid_ba_list/ba_list list corruption in<b=
r>=C2=A0 =C2=A0rtw89_core_free_sta_pending_forbid_ba() / rtw89_core_stop_tx=
_ba_session()<br>=C2=A0 =C2=A0(potentially using separate list_head fields =
or fixing the add/del<br>=C2=A0 =C2=A0invariants).<br>3. Consider queueing =
the two post-7.3.9 SER fixes for stable 7.3.y.<br><br>Happy to provide full=
 dmesg, journal excerpts, or test patches.</div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div>Best Reg=
ards,<br>Tan Jeng How <br>=E9=99=88=E6=94=BF=E8=B1=AA<br><br></div></div></=
div></div>

--000000000000d75feb0662fd9e7c--
