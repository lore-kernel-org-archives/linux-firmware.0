Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3B3606A6A2
	for <linux-firmware@archiver.kernel.org>; Sat,  5 Dec 2026 08:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=sGQHLQks
Received: by smtp.kernel.org (Postfix)
	id C2B3D1F00A1C; Sat,  5 Dec 2026 08:21:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796458867;
	b=VxCmo/+vXIx8rFVJ3lNVk35vQu6R7VcpmTjZ/7deb6ev0bjCO1uQuzeR4Mu1YlpVmfKn
	 6ozoPImMn0lYeiDPdsmPI/JUsWjIRf06HJBUJfZSrhabD078GJt2vm3sejKIOMKdci4oh
	 xksmjKiKfgEEA34Kz+DoWuQlm9wSOexMBfjDzMFuPchtg083str7q4jzNnj+Y7jShyMrE
	 wYeO0mW74PnP8Lp4zmIp+4c9dHEccV0UH4sPHX6wSEu+kp3HiTE+I83HQF4zf6oMspKlz
	 y0kVTlxbkbJUYlkuFg6RrOYKfb7kjKuIJbpcj1KomRtGaNlTlEzEUsuzpYBCd/lyuQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796458867;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Cc:Message-ID:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ExHQDe7orY6ufhHR08TVIDCqHRWNq0kCKYkPS0dlZv4=;
	b=orpYFJc/Q4GiKUc56hZV1OtpYQz5nhEo52oYZViSJgqXzl1jDOhYa1Emg2wcJceS7IvO
	 Z28jBzH1Lr/MzFlZxZSS006bk/1GUWZ2KpUUrO+uVadIqGXmvCcQHqzzc5didGvdMJZHi
	 CIDXVHwdHOimhg9nU1N4t24GKAs/pR+2rFZDTg0cxBroY8ta4XFZPsoNF+894bLVpBGvU
	 LS2UibFU54Kviop6eT2lo05vCBjRLU0Od4PO0PaDg8wwQVSseL6kufZAHGchb+O1+HGmq
	 iE+/LUjTNDaDCRft82Kzwua0Y5aqGTtBVpy4Lon1ZrPmyg1tdTp9tGLziTD3ZoVixTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=sGQHLQks;
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFD361F00A1F
	for <linux-firmware@kernel.org>; Sat,  5 Dec 2026 08:21:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=sGQHLQks
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AFD361F00A1F
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=yahoo.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796458864; bh=ExHQDe7orY6ufhHR08TVIDCqHRWNq0kCKYkPS0dlZv4=; h=Date:From:To:Cc:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type; b=sGQHLQksNrDxX1tv9SjMOnOk6WMSleL2LXOECMOByIU4izpbfkzGOVne09ptINBgSZj6pW6IRscyWAGmrmUiCNqp5ixLFINctt71LXewwxwDqfTQJ9nsXyfZ136IFepgDT8K4RO6/9PS39GozpwHu170C+/o7A/4J61BABAv90E6LnTWw2e44yxorDDCHF5epS3jAcpggrHb81Ybqa1Fs50exsbxjJPnQGKIaS1ROP9eXUERD+PXZug0Doww4mvDM+qLcM6fxrWO9kR8LfybQ5i1zXp8oAXgn+2iVNetC5Q0LN4WTkXfzF1Q9vr/VyqxpSfXjwMLiMklXDlHFoh2kg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796458864; bh=N9K2FxOkO4aakWSjBWwc/Ux3KiiU6yIKR6Jb77YTeyA=; h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=RqYLqCr/QnBjy4mcru+VNCKfcLdGGMX/UfwkjR/Ykq7Nq3JGTzVc7Rkq/sW/Q0HQIVSwO3cITaQ+doGXsdgggJACSxS74/BmKAUI/F0KOsca5ih1J47s5qjXVsGzYy2aUq1cIXtihOATHSihfNC0jikcvA0JvXHqeopJvOW3ZVPDkOnBbaVB2uJoUFqqAb+6uQJc4TP7rIauSEElJbx6d676fzSqb7smO0i53/FKN0AST1mOCU+Hon+d8uOUc9fyxIiZzhip++FOYu5wgpE1ptK/UooPMfJ73QBMnup3cLzYJcap3bXt/HFJp8A7c4NucKtZAQuIdncZvWqy19AyyQ==
X-YMail-OSG: Bo025UAVM1khZKTy3u39IWB9HGNLigmE7jJbG86CFnSUXjd8KYt3Q1.XhTl1EtR
 N5mNDlPCa.Zs70r3JXVtYORTO8f40ZCgM34_PI2Zgh9nJConnid_2sEbwHCch_QEVomUx83Imo3J
 8ZD48YXmylj1MFcCDXIsolHH79LEAf9e2q7uouEbxRwtFISMYI.HLAzp3jV2hhRM6m9DuJ1kv8nS
 BTP4R5xlY0z1idx2iFueGisoRulm8uQtxXimiwQs.AqZieTfFb7S9CrdAE.hGtu_BXaK6tR5Q5f2
 uD.DECQ.ofEzPBZWwB3J3u6aGqBrjIQzPMUgBN7XXIBzHSZTD_6PV7nyGvmPoJWAYZhSFLEEEnRo
 ye9JcIpp9s9AMe1vPlzM.Tma3e5CdjzEIqtLza0zDEFrpMtmsZAC5ALqBXqRyZRv1MOpzVx_3Ww_
 Vv7hx9yywD8MOgbdLHmQgO3vpavQVMXKk_orUfI9pe5HlZ4g1.XCNqIUrjCpk9fjQOqCJC7RtfCB
 2531wGJgqu0v3FlY2srfw3QUUwNe78xPh9ckvZe0p4zgjVq2kLrOpA52j_wTOx5eomv8G.CB_gW2
 NJXnLZZfh0BR472LVKxBFVkql2iTwhS5UkqTHCcuxDbBZ9Afa_L5BBt5vXQUqhIcJAYHaruTwF0x
 .ILKxbGkmscS8D8vFSfG6SQjz1uJw7FLRwVXeSl8nDHGr0gBOdS0r9ESZ3h0tEyrk52Vsxz6h8Pr
 1FIJUdG74Pu71S5jjDXig7gTo3JiiGoMLPq3SaN9A030Qhlc1LVpMRl82iZGjiv17mFQZ2x.KgrV
 pTpp.sNlVkmoZxMvRYp2sqWGUOacuhQ8A3w4bhUwYa34BVIBYZVO9rJjdcqxfAIlkeh9Qhok090u
 EMh7J9QGlQaVteIW.bfFJoh.PETivMK_P7.3eteL_OJ_c8XVqMQAYlQBIz1k0rcLriN6.YIRiPH2
 PnYdbiwD1zsKMG11g2DufitDQckc4_3oYij68kzv_rZnEivZ49Qp2sH638Ajz1HDjcX8FwWVCXUe
 sbDrFFji09l.w5o5FL1msiuEfU5PoGS8P2LJrL2P08a31NqGRJTO8v7HsY2kJ9OTa0z_4iIn6j2V
 DUVYkajGCekywIl537QEHT4kV1PGdFjSFVu9I0JJV8UmWUE69vMzENb7qkYRu4Ek3zH._bm7Snpm
 t6iIRPKyaC12UsVqsMsMNhjc.2XGK.4Y2yvni20yvtp7tcUbM07NpL0p6ozTEBm_lb2mFxIDIWP_
 27RS1LAfbEEzguDMNG0diHWELUsHU3KxUziHmkak8vht7chwPRSHscK.gFmB1Ak4HkNITKK4WzYk
 2vDRGQg8oLFmk28MRUu_ps7EQGjuLaDFjhUgquPv4LZhCVgBdrpoSdKvOukMe02OXPH472u3v9I.
 KRvLhwwm4wFZB3HEQZ88uagHmyjo0GfO.bd9LkkA.lyU70jIBB12Ljwy20te_QNcuptEaM9ZPQnx
 eFOEVGv9rUj.HaqQyDyeIZjGqaWaK88T7OBrSB0sAf1hMBjaBXQuKx1sf.qXVfE8A_5iS3Z23pGs
 wmvHdUUvJQ73c00cIVH9qM3SqHRW13Bv2EM_EvhfGYlDr1pAZWcKCYcylwMGXVgdYGTA2zqwkehU
 HHtKd7TvOecaJFcOXHSkgb1o11um7.e5ELqNzTvjEg64MAItADoMRrJB6kSYMUQbZGZTVNcS3YAN
 VCO9Tj3SNUNc7WwY7VdDdoLW.mwaCQ7u9TqRe6o44CxYhFdjI0CHOK1fzjBMNSpnCgXLu2dIL3Mi
 QjURwfDpNKX1OHxtxL6kqZ6nozobOJcLlCyDihLuUByWWrVnVsDy2nBiXeZC_KXjqBLx3xW.wd3k
 D4llBjvJxzFcTVjC_sGlNgoKf8jbFQEXbwTapZd_2W9RWZ2DpC3tuF_CeqVx6mzkkls8xzjwnmnl
 Lw54HxFn.ijH1AecRWmLm1T56_du_wv1HZ8TH7Hd9JQ0rE_pIoiafY6t5cTc82szQTXQhFBCCuuR
 5jRlpdXTuJuYzkA_4aaURUDWtWusZ2tRfE8jsl5sMKXzqLWZ74gxkbUzX0KC17Hhl3gOSLKkD
X-Sonic-MF: <preso_man@yahoo.com>
X-Sonic-ID: d29ff99b-6c85-4bf8-a871-bcda32800c22
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-102 with HTTP; Sat, 5 Dec 2026 08:21:04 +0000
Date: Sat, 5 Dec 2026 08:20:56 +0000 (UTC)
From: Presiyan Kostov <preso_man@yahoo.com>
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Cc: 
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, 
	"linux-firmware@kernel.org" <linux-firmware@kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Message-ID: <1667259847.243881.1796458856195@mail.yahoo.com>
References: <1667259847.243881.1796458856195.ref@mail.yahoo.com>
Subject: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB and
 cannot re-enumerate (-71) with BT fw 20260224111243
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 YMailCLDNovation
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


Since the MT7921 Bluetooth firmware was updated to build
20260224111243 (mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin, shipped in
Ubuntu linux-firmware 20260319.git217ca6e4), the Bluetooth USB function
on my laptop regularly disconnects from the bus and never comes back.
hci0 disappears until the machine is rebooted. Wi-Fi on the same chip
(mt7921e) keeps working.


With the previous firmware (build 20240219111427) on the same kernel,
the device occasionally disconnected but always re-enumerated within
about a second.


Hardware: ASUS TUF F15 FX506HC, MediaTek MT7921
Bluetooth: USB 13d3:3563 (btusb/btmtk), usb 3-14
Wi-Fi: PCIe 14c3:7961 (mt7921e)
Kernel: Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)
BlueZ: 5.85
Cmdline: quiet splash pcie_aspm=off rfkill.default_state=1
asus_wmi.fnlock_default=0


Log of the most recent occurrence (A2DP headset streaming, no SCO
traffic, no earlier errors in this boot):


08:38:26.599 usb 3-14: USB disconnect, device number 5
08:38:27.700 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
08:38:28.652 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
08:38:28.652 usb usb3-port14: attempt power cycle
08:38:29.604 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
08:38:30.399 usb 3-14: new full-speed USB device number 11 using xhci_hcd
08:38:30.399 usb 3-14: Device not responding to setup address.
08:38:30.604 usb 3-14: Device not responding to setup address.
08:38:30.812 usb 3-14: device not accepting address 11, error -71
08:38:30.812 usb 3-14: WARN: invalid context state for evaluate context command.
08:38:30.812 usb usb3-port14: unable to enumerate USB device


The device normally enumerates as high-speed; after the drop it comes
back as full-speed and fails addressing.


Per-boot history from the journal (same machine):


Period Kernel BT fw build Boots Disconnects Unrecoverable
23 Sep - 1 Oct 7.0.0-34 20240219111427 14 1 0
1 Oct - 4 Oct 7.0.0-38 20240219111427 6 5 0
4 Oct - 11 Oct 7.0.0-38 20260224111243 11 29 5


Further unrecoverable losses on 3 Dec and 5 Dec with 7.0.0-44. The
kernel was unchanged across the firmware switch on 4 Oct, so I suspect
the firmware, possibly combined with how btmtk/xhci handle the reset.


I can test patches, an older/newer firmware blob or a mainline kernel.
Full logs are available on request.


Downstream report: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2170483 


Thanks,
Presiyan Kostov
