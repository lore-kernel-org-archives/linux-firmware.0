Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDA3606A322
	for <linux-firmware@archiver.kernel.org>; Sat,  5 Dec 2026 07:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Giac8JNp
Received: by smtp.kernel.org (Postfix)
	id 276B81F00936; Sat,  5 Dec 2026 07:48:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796456937;
	b=0gLmSQ9VbzHObrXBgGeb5a+T+EUuCzfGyCw2L6GP295OlB0DwK1goXDN780/2Su/yo6L
	 3N7dVEm910TL0k8n5Xlejk5QdN27jlVHqjkLh8n9i/HJlf32Cjn9A7pjJ8diGaqfBvIZD
	 Ac78iBaq4NDgTHvLjeKmYMYNKV5nUk1xeMhwER0hw3gRwWiovo7kByxzf6qAuhnHaRqLe
	 u7vP6Qy7DDmJnR7hFRnvothsjqzqI6ke63R/UZ4rkfHks8xdSxGBhUyHrscBfQgIDjlfE
	 mE5Hib2IbfvqwnAy8YKF7vnCDXX5oCE65EtFUBsx3uov8ixZQQYC4tQWWbtq/x1zmzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796456937;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Cc:Message-ID:References:Subject:
	 MIME-Version:Content-Type:X-Mailer;
	bh=GVrj1BPzbU+aoKHHskPZzU/0oVUyPcfbmHzTLKoh2pM=;
	b=RdqIAElpxZ025N5LJTumR0F6zoKWqQUJoQkgXIa0aLozztMcMlHAj7D/LDUIA1yf2b7t
	 Gysjfr2rztWto5r0tSXdodxjqPuWzwoRxkrQH5da1Arx2t/tqKjJIIu+uVIef/FAFP0K4
	 Mq9GoDqoy+2MJ1sfzN40HnAF5WWxqbNPJYiX0OsXnlaYvY73LYHksWyYkkmltiVdCP5Ms
	 fA2mYWEGca/HyQpTsNE9tTnvkMRuHmP4DchH8vJrafm5BQqQ6f1+GXk5l1SQe8kv340w8
	 Ff06TeBhh1zfHc4Kwy+dx3moUM+WoALApIpHqTEk7QBsHMQUF9MqFwEr99X53Lr2oZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Giac8JNp;
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FD091F0092B
	for <linux-firmware@kernel.org>; Sat,  5 Dec 2026 07:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Giac8JNp
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 2FD091F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=yahoo.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796456934; bh=GVrj1BPzbU+aoKHHskPZzU/0oVUyPcfbmHzTLKoh2pM=; h=Date:From:To:Cc:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type; b=Giac8JNpbDr+UXKzC1eKGpnNH5DvQaYlRJevmC9YMPsGxXrlBNYZrjYgXVg5KYDKmZDPavsx5rzPhq2ZCAoko7uHvUViDys7Pf401XielWy6XlvtmrI6LX4rc/gZlzodo/RKGWTxoybWuzBSV077ILoz8cx0Zpq9quCrW7JbPwDXfsoCeKHnVOwo9P0rOPHbMnmLlbNX/FnQQnbx0tLMQUMNHWQGPkmAJqGZsckKm4W+py3wAMCY/sgd9vJ6Os33e9MvQHH0hZQ6kDQo/GFOPPaxyMIAsqWBkpqJLxfAmJEq5VXEatRir2E2Spe9br5wtbmrdHB+y88ukMSsaHLrwA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796456934; bh=wRjbKsvk6Ggk3mpQE4sk8/uDAzeBJEea8Hcarv/Bi9H=; h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=pDQAMZbOFuuBipytpU4W9xue/UPh3tO/ESBP6m8a5WclFxugGzItcRkGWo+P9sfNxTmXqOZ9ytJaCphMjYPPXWYwxU4rDFUaEqI43H4nk/ckkLufOk13mSMDuFIuBWdjYPWLxTZRaTSXYtpVN1UUgCCQOZDK7jrSJGirc53O9Ghj4Y1sDMB1LXuPOW2+YSuJkIf+X6v19S97nZ0EMPox0jwhdtFH3UNimNpvLPKOJlTcV+LPo4epH8CB4vTJHELvgjzcSS5MS70FgKdtwU+CWpn/iFIe/AqV0ECdAX2a51vjTeDHi6Qj5/dcYk1pZRJscsqLVj/2AaqQWDLuJyFVhA==
X-YMail-OSG: uun0HpAVM1l_jGGQu0HQi8BT_eeGLi42D.vk6YV8joHRYBQp6F3trvp.NnL8TEr
 PdfyPreypAE1ZDIz1fMJf0AqqC9aVxLuqqCmZI_x9GX_SJQPaBwpf_sml48JvNe9iwu4iLdqWZpb
 1wftTUTgnhUgtnfnATf72jp6w0ZkUbZZSIb4joSgS7akMDUTOnia1nZoGtE3JRLGd93s5ZQEGH9O
 5DLY0STga0fZHmBvvR1yECsQUZrkkYUghwq7mAfD8C4.FULKCwqTMqs60nSBbypFb.ubP1FFtjhA
 GlCk_cbSsdM2AjxZOshK993PnODGl43m_iDAbNk9LT0G9slVWy3kXKkV3n8YeJK51SvM0.FXSlQy
 SpbQA_AuDbNS1MOvhv5JugFQhAfOcs7RwVLbGsJMp_y9A4.3mx3xMq7vL6VRyET3kilaDADoMjJN
 zHveYJuNoaFs0RUCI_3lrSXPnAg5qZaeS7l6TBjxD3gNaDDq99MVLKQuXq5SUPENzVOPLGLdaPKB
 iJxdgpwSbNwrG6JcUbOa9UHWU3jU5VxnElAJpBbpkUM03jXlh.UCiTLADtZ8EpBJvxZHFlucfiOw
 iXoQCDImMqlIjWwL5Irjon5Irlxi8ZZzbwnjklKRlVfv3XoT0JqZZ31bRG.UDzIzi1rIbrXyV8iZ
 L1mswmTxwhQR9V9N76JOoFqrXwU0c1_8ledc1V.t8x68X7UuLsqia3CBs0hBDELHT7srzN3BgTRr
 wtyPjpON3jRziblA3m4n0nNzYshYoZu6mAVmndebPq_mIEMea_G6bkDeoojWo3GpUkFzee8Qw27y
 hiKxi_YXNYJQ1wDo_AjOtMww8RqNPwH1TtROc5RXY8a1d163g7.OdiugBbNbl0.T8vozZE1BRoN.
 IXoJbX..Vz37ju4NpqbcFymhLng3I4PeOMt3d7.hyNefS_ZOcPce7adY.iA9Dh8kqajuIhk9e7.x
 2MmdyFUU6kig4Q2.Lh7rCnf6_NxhUQM8NLVIpY443.w98KXbwyrt5E34KuC_l5R.LnRyMqRnkpzH
 DPsHG8Wc82nrk2ptgOEofTyN6LQxrxdgQE2_G1tz4GNw83HgmBC0eqarooCq3n2YsMdNtBV_l0sD
 Dw0T7RmFJtGvUxUXY2hYOeGjflo_OE.fTnbhwZyZmO4C1uxrG8TQyq3GsHnVJvZIVv1J8hRmVTjy
 Sl5G8vZNGtgpD_jXH89aP9Ge7c9ycM9zLASHZ7ya.PeHCJ4MaoRs35BJtzLRyMPSCqMetSdjnUAM
 CVwVJ6VUC4YMclSN4B8wS7zqjlsMJe0cjwHTbFtslCcFCAsXHfy70PmgwumBQjfKYnbz1x_2Utor
 q0RiO6H_iKjD_AztUuqKcdCGftSasvK.cYYWC_BHP_ofGEpvsyLLz3Jd2vi2ZRKJRrtyVX2CrdeD
 eBXQjnjAXaYdpYi5V5KnUAs37Hpp9U471tA8g_Fht7RqYHiPC6x7mMZf4lDympBxyczqIf0oPwG3
 Cg24ALUW9._hBjyL8NK5FN.LsFgXxnUhTz1DoBZ8OyParZ6Nhbh6i0P3yJzg0PbOP0fQUozoocoY
 CaZjJ8qVDcsM94WOwcvQ2lODCmPAWAIC2bEDgHbU6oAJpZ8VQgnc9HWHxNAeZSaWem45AbDkKV3C
 C0aGhOGA39wy1bg67gh9MewLCyfolDPe9ATd5mp70qhjEk6J8OsytpWoRRbdHLOZHHlPxv7VDyi0
 KWf8Hlr8wCLlEC1C5PLiAgYf9Eie9DyyfP0AWEgqAX5mey0bIMf3dT1C4dKsgN0_2fv3L1nOBXcp
 .ywqYnRJvvGfN18spow5hE2x0RdyRFFNyluxWvjfhQrAOCzMkIaMz9U7bJDT5LIpEb.O8lPB6v96
 DL7CqC_bADgwBIO7rTp4.ooyQT11rRAARvOIqRUjqjfgP0hQr4RuHaK3t3qAlCk6Izg8guA6GQC2
 vM3aFOZhifSJK0IBINXvVuokzqOo.mW0GZh5qDvoapYaIzBOdHM7e1dx3jQmCIl6avXYdHxNd4LJ
 5kcN4uwYETT.77bvtjg.ozQeKwR_ufq_EK7bCdAJmgY..1m_gKHzT1aDxVP9h
X-Sonic-MF: <preso_man@yahoo.com>
X-Sonic-ID: 85644362-8064-4226-9b87-9251aa1240b0
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-106 with HTTP; Sat, 5 Dec 2026 07:48:54 +0000
Date: Sat, 5 Dec 2026 07:47:35 +0000 (UTC)
From: Presiyan Kostov <preso_man@yahoo.com>
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Cc: 
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, 
	"linux-firmware@kernel.org" <linux-firmware@kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Message-ID: <1235868807.45645.1796456855583@mail.yahoo.com>
References: <1235868807.45645.1796456855583.ref@mail.yahoo.com>
Subject: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB and
 cannot re-enumerate (-71) with BT fw 20260224111243
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_45644_530590692.1796456855583"
X-Mailer: WebService/1.1.27159 YMailCLDNovation
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_Part_45644_530590692.1796456855583
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

Downstream report: <Launchpad bug URL>

Thanks,
Presiyan Kostov


------=_Part_45644_530590692.1796456855583
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"ydp64cdbc8eyahoo-style-wrap" style=
=3D"font-family:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px=
;" dir=3D"ltr" data-setdir=3D"false"> <div>Hi,<br><br>Since the MT7921 Blue=
tooth firmware was updated to build<br>20260224111243 (mediatek/BT_RAM_CODE=
_MT7961_1_2_hdr.bin, shipped in<br>Ubuntu linux-firmware 20260319.git217ca6=
e4), the Bluetooth USB function<br>on my laptop regularly disconnects from =
the bus and never comes back.<br>hci0 disappears until the machine is reboo=
ted. Wi-Fi on the same chip<br>(mt7921e) keeps working.<br><br>With the pre=
vious firmware (build 20240219111427) on the same kernel,<br>the device occ=
asionally disconnected but always re-enumerated within<br>about a second.<b=
r><br>Hardware: ASUS TUF F15 FX506HC, MediaTek MT7921<br>  Bluetooth: USB 1=
3d3:3563 (btusb/btmtk), usb 3-14<br>  Wi-Fi:     PCIe 14c3:7961 (mt7921e)<b=
r>Kernel:    Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)<br>BlueZ:     =
5.85<br>Cmdline:   quiet splash pcie_aspm=3Doff rfkill.default_state=3D1<br=
>           asus_wmi.fnlock_default=3D0<br><br>Log of the most recent occur=
rence (A2DP headset streaming, no SCO<br>traffic, no earlier errors in this=
 boot):<br><br>  08:38:26.599 usb 3-14: USB disconnect, device number 5<br>=
  08:38:27.700 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?<=
br>  08:38:28.652 usb usb3-port14: Cannot enable. Maybe the USB cable is ba=
d?<br>  08:38:28.652 usb usb3-port14: attempt power cycle<br>  08:38:29.604=
 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?<br>  08:38:30.=
399 usb 3-14: new full-speed USB device number 11 using xhci_hcd<br>  08:38=
:30.399 usb 3-14: Device not responding to setup address.<br>  08:38:30.604=
 usb 3-14: Device not responding to setup address.<br>  08:38:30.812 usb 3-=
14: device not accepting address 11, error -71<br>  08:38:30.812 usb 3-14: =
WARN: invalid context state for evaluate context command.<br>  08:38:30.812=
 usb usb3-port14: unable to enumerate USB device<br><br>The device normally=
 enumerates as high-speed; after the drop it comes<br>back as full-speed an=
d fails addressing.<br><br>Per-boot history from the journal (same machine)=
:<br><br>  Period          Kernel     BT fw build     Boots  Disconnects  U=
nrecoverable<br>  23 Sep - 1 Oct  7.0.0-34   20240219111427  14     1      =
      0<br>  1 Oct - 4 Oct   7.0.0-38   20240219111427  6      5           =
 0<br>  4 Oct - 11 Oct  7.0.0-38   20260224111243  11     29           5<br=
><br>Further unrecoverable losses on 3 Dec and 5 Dec with 7.0.0-44. The<br>=
kernel was unchanged across the firmware switch on 4 Oct, so I suspect<br>t=
he firmware, possibly combined with how btmtk/xhci handle the reset.<br><br=
>I can test patches, an older/newer firmware blob or a mainline kernel.<br>=
Full logs are available on request.<br><br>Downstream report: &lt;Launchpad=
 bug URL&gt;<br><br>Thanks,<br>Presiyan Kostov<br></div><br></div></body></=
html>
------=_Part_45644_530590692.1796456855583--
