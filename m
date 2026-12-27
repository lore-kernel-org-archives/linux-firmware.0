Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D6E606A31A
	for <linux-firmware@archiver.kernel.org>; Sun, 27 Dec 2026 09:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QI5whCHj
Received: by smtp.kernel.org (Postfix)
	id 0D3231F000DB; Sun, 27 Dec 2026 09:52:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798365153;
	b=h7x+BIbybizSLOU7ZbngbK1gKAiV6HIYJZmcdt+DzJEho+fv7zMv9GRWi5zUBYyx2sVA
	 UyPhgj5y/Yl072dDBQjo9Vqbj17l7+P++yZpQCoQRgB4P+hdB6HSwhbAjNUc1YM1FujIi
	 izvupldO8ec56gIdYsiW9c3d+e27MaXmhHdd1ytLg8wZ9T/41VykFgXwr5SSJt5vRZf7w
	 lOUkBwpcODpTdg/VXC0/k7VPC525uXoVhelio+dlBYEj04v6qktZMMMjM7maMGFzCe/0b
	 1q701sx6LkcN0JVb1FsIM8hBx+OnGV1VjrcAEo+2sN1CNAaZfEOYvOC/7Vvwjw+D3hw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798365153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=/IFmYqIuwjDlO0Yb8khVv5ydNzbWuBlTz/s5SX0Aurc=;
	b=THdRfIj+tnlxeLdWAYHiA1hjNnRJjhKQttGsgZXQxrkN/EPIjXV9tMgpFUffLB9L/MnL
	 svCRyFHRRtLMgyIlydyo8SqeUe9dUz0eMg/4zu2D2uAuOwxF9swjeTDQQ4Zq9bJd4UWlX
	 IErib15/Y/J9+VCTfjm4vGwAkutkqnVXaiH9mpJkSPS/2gcNXtTFkuaet+HY98KA1PLlB
	 MN1omjCMJ1n5o4LyRbLiG5rjetxVkE4JklrbCoinB1LmGkOkfKXovW/HBMwecpldzO3lk
	 hMvtuiG/TWVe8C4ny4SJZuSqUPtudJl+ZNJbypX5ibx6A/ruZWCcrThbm+RA0v71Ynw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QI5whCHj;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F0031F000D9
	for <linux-firmware@kernel.org>; Sun, 27 Dec 2026 09:52:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QI5whCHj
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6F0031F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b90d6e5074so39604547b3.3
        for <linux-firmware@kernel.org>; Sun, 27 Dec 2026 01:52:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798365152; cv=none;
        d=google.com; s=arc-20260327;
        b=ojQlfs0wj3BAnQSP7at7kX6byvOIopAal4J0X9ciVpUkh0Wzlf4jhfjRNHMFphC709
         nY1ibl+xKqqYYPNhJ1JUYJN1Wf3YA9pXPbOADmk1BMZ2AU+XEHUUvrVENkFkJ4P0E8Rs
         6ntC/kYlbAPN/XG6pDztItpXg8eFulXZCltbafKGKLVHW9g42kPE/UTmi/D0XSE4UTQa
         90fkMcgiNooQ2/ZxzI2RVnBwW8WmAqJEVvBm+Ejlty2+/w6E0N0HsOqu/VjXlwtimQOP
         ICabj2jENgZ0gcBqIIBvfi0Pud0HZqN/qpEM0gSjjogCnKHZYtQFWHwOpEwD8sNXFAZD
         a81g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/IFmYqIuwjDlO0Yb8khVv5ydNzbWuBlTz/s5SX0Aurc=;
        fh=Fz+aoGhzZmtt13ekejLdxycelwpNNjaG34KRO/2xY9U=;
        b=SsRynjCwP6nLjq1xnl+k2E2QeGW3IMHm9AGJzB8luM3Tv2NDIREB1H+iRX0lGsMVSK
         10xb9zEHAInZfHxPM0STXe4Mdywng2MFyyZW6J9Dy0vkBSmR70apbdP1utFwJF6Ck5ck
         mwRjjEmC64l9p3PgFK0Wm19k5/jnSHqKPkZ3V6Nm97nPFVu2zna1gMmq34lpqfKSXdqY
         vQJkGF7BRL2Zb3Q+Mx4LoQR2YRDm0PsOCW3Dv5Nqm0PYgBZw+UNawHYzNyB2xE+I4Wzf
         /qR2ntQ4Ev/EIoMmiz1Ac40T/3U10qUMmO8BU/Tjr7J7oYpzNJlhjnhfEB3qnYbLDwj1
         apNQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798365152; x=1798969952; darn=kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/IFmYqIuwjDlO0Yb8khVv5ydNzbWuBlTz/s5SX0Aurc=;
        b=QI5whCHjMffmGVwReTeMaw4KxzHsw5BLA7kljMRLP2XJLMN4MXNP1e3XIEs5awhqds
         WV0Mnz9of8d3JwQzl+z1h1gArnRxTtFTUIPk/JjPn/5OIfOWNEpQPReUXDzjD7c5INyb
         /6uIRTxkIepCYNZedp4FxZyFWoGiAnKLWly76pFZKUkEG9z7RQHWOdvv2fn4NAxWf+mF
         Wp1QTK3ZIIgJge5oiUD6pWWMX05zlgkIGBch0+rWB06oR2QMXrTAEyG4WlUFvaJ1Im4c
         bKN4lkfRv0AIjceK5kzt3SsbMwk1wBgMWUe1dUNnQGehhjch1iovjnxszGWNysAn+5F/
         RLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365152; x=1798969952;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFmYqIuwjDlO0Yb8khVv5ydNzbWuBlTz/s5SX0Aurc=;
        b=pvUPGJ+T+DTg2KfILCQtWnmgQxiCYg+5yadxG6PsHqhR7GD5tuEfuItkIGFex5yHw6
         axeAqJzPFHQb2SfGcNfP3HivZVTt/v8jYKGiDVQx0OpcLdA2eFVzFUNhKfbcRoT/74hU
         Hs6LfjLbmMvIBLYtMhWmVnw3s+IdUdW9SaTM8vNpFFlxEUu06o/YNPsMj3n55lDw/neN
         +LeHPh6Ep02f0pNw/BJnbConUjjFnDFJWL24bRkg+DVrX8sWqgb3sJmeKa3PPhctDMgX
         a6d0rAifVWcLW0eJCKByM7ED3mLQOdJm6MKN6cAxZbQMD+vV+Mnok9wnuxlYEyGZWvnZ
         S+Ug==
X-Gm-Message-State: AB4q+uFbEUZ7ehMmot6JZyI/08RpsqxwcBEN96yLMAtC/CMen4kxW/8e
	I578uJK9c+ocNZYVtpmMBgbSOugwvt+VNpLbS2MkPykDo4y5yhUvh3ksVqv8XKwXJfnF8nWFGt3
	gA4LT/iEhuLLBxork/dU95mmbFXaraw5FW6Xb2L8zoA==
X-Gm-Gg: AZFdTZcBh5nh70wNZlxHiv7xAQxHtAQo3p6fbU4MHWZJN8HJpONmqExYlKj/XKDFsWL
	k42g4VDbESc8N2LolrDYy8e9oPxuZ25MPUoJvrSdDIwBglOz5JYT0/QChgDME6pwU1PFcVZHHan
	ZyIAUSRZOarv4wUYQRBM/fQZ1+7A9GoO39Dq8N9qijzan1gE451WryDLQHzh1eswPpilQqx2K9J
	0JtBMPh1tA3/TchIZV8Y3aZpg9T2JOjJkPI4spyODLpo+mmjKvmqgvJSPE4WA1mmztY7N97fPZp
	mN7KluLrCXanxFI0OCUxI2JJhETfRRkgI6DWmpSzQPh1dwBKY2yW/cyBki51HJmCpDflasdyaze
	Vrw21iuAjuQvwTFB8rme9OyI7lKJRxiAmhdbsbv0JKxupngw6s8eI+nFW0uQgqAnwnCr1xiJESE
	5t1N2ltbAWKsh7A1CCWWDCmmPxL8Nmr268X2n39NQ=
X-Received: by 2002:a05:690c:c61a:b0:8b9:2244:15cb with SMTP id
 00721157ae682-8b92244175fmr28445387b3.3.1798365152450; Sun, 27 Dec 2026
 01:52:32 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 27 Dec 2026 01:52:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gatien Leclercq <gatien.leclercq.20@gmail.com>
Date: Sun, 27 Dec 2026 01:52:31 -0800
X-Gm-Features: Aa3M54qTARMZn9Yfv21YaduPJGG3du8OGBIGtPrx8LxccaY4uWW_tk-3WloiecI
Message-ID: <CAAiY08Z+vBpNBM88rJ4QMG1nFhZ795RLwSU6VYyco3pXARCLpg@mail.gmail.com>
Subject: Request: modem DSP firmware for SC7180 Chromebooks (needed for Wi-Fi)
To: linux-firmware@kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	andersson@kernel.org, linux-arm-msm@vger.kernel.org, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: multipart/alternative; boundary="000000000000169cdf06639a84df"
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000169cdf06639a84df
Content-Type: text/plain; charset="UTF-8"

Hello,

Could Qualcomm publish the modem DSP firmware of the SC7180 (Snapdragon 7c)
Chromebooks in linux-firmware, under one of its existing licences there?

sc7180-trogdor.dtsi asks for these two files:

qcom/sc7180-trogdor/modem-nolte/mba.mbn
qcom/sc7180-trogdor/modem-nolte/qdsp6sw.mbn

and sc7180-trogdor-lte-sku.dtsi for the LTE versions of the same two:

qcom/sc7180-trogdor/modem/mba.mbn
qcom/sc7180-trogdor/modem/qdsp6sw.mbn

The modem DSP is what starts the WLAN firmware, so without these files
Wi-Fi does not work, even on models that have no modem. The rest of what
these machines need for graphics, video, Bluetooth and Wi-Fi is already in
linux-firmware.

Today the files only come with ChromeOS. Its credits page lists the package
(qc7180-modem-firmware) under the Google Terms of Service, so a Linux
distribution has no licence to ship them. Users have to copy them from
ChromeOS themselves, and can no longer do so once it has been erased.

There are precedents in linux-firmware:

- qcom/sdm845/mba.mbn and modem_nm.mbn, for the same driver
(qcom_q6v5_mss), under LICENSE.qcom. modem_nm.mbn is also the version
for devices without a modem.
- qcom/shikra/cqs/qdsp6sw.mbn, added in June 2026, under LICENSE.qcom-3.

The version in ChromeOS 16868.39.0 is
MPSS.AT.4.4.c7-00332-RENNELL_GENLCNG_PACK-1. The modem-nolte files are about
9 MB in total. If the LTE version is a problem, the modem-nolte files alone
would already help.

I work on an open source Linux system and cannot submit the files myself,
since the submission has to come from Qualcomm or with its agreement. I have
not attached them. If this is not the right place to ask, could you tell me
who could decide?

Thank you,
Gatien

--000000000000169cdf06639a84df
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hello,<br><br>Could Qualcomm publish the mode=
m DSP firmware of the SC7180 (Snapdragon 7c)<br>Chromebooks in linux-firmwa=
re, under one of its existing licences there?<br><br>sc7180-trogdor.dtsi as=
ks for these two files:<br><br>  qcom/sc7180-trogdor/modem-nolte/mba.mbn<br=
>  qcom/sc7180-trogdor/modem-nolte/qdsp6sw.mbn<br><br>and sc7180-trogdor-lt=
e-sku.dtsi for the LTE versions of the same two:<br><br>  qcom/sc7180-trogd=
or/modem/mba.mbn<br>  qcom/sc7180-trogdor/modem/qdsp6sw.mbn<br><br>The mode=
m DSP is what starts the WLAN firmware, so without these files<br>Wi-Fi doe=
s not work, even on models that have no modem. The rest of what<br>these ma=
chines need for graphics, video, Bluetooth and Wi-Fi is already in<br>linux=
-firmware.<br><br>Today the files only come with ChromeOS. Its credits page=
 lists the package<br>(qc7180-modem-firmware) under the Google Terms of Ser=
vice, so a Linux<br>distribution has no licence to ship them. Users have to=
 copy them from<br>ChromeOS themselves, and can no longer do so once it has=
 been erased.<br><br>There are precedents in linux-firmware:<br><br>  - qco=
m/sdm845/mba.mbn and modem_nm.mbn, for the same driver<br>    (qcom_q6v5_ms=
s), under LICENSE.qcom. modem_nm.mbn is also the version<br>    for devices=
 without a modem.<br>  - qcom/shikra/cqs/qdsp6sw.mbn, added in June 2026, u=
nder LICENSE.qcom-3.<br><br>The version in ChromeOS 16868.39.0 is<br>MPSS.A=
T.4.4.c7-00332-RENNELL_GENLCNG_PACK-1. The modem-nolte files are about<br>9=
 MB in total. If the LTE version is a problem, the modem-nolte files alone<=
br>would already help.<br><br>I work on an open source Linux system and can=
not submit the files myself,<br>since the submission has to come from Qualc=
omm or with its agreement. I have<br>not attached them. If this is not the =
right place to ask, could you tell me<br>who could decide?<br><br>Thank you=
,<br>Gatien</div></body></html>

--000000000000169cdf06639a84df--
