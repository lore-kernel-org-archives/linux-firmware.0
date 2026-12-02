Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D896606A31A
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 01:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qEpbnyCl
Received: by smtp.kernel.org (Postfix)
	id 8EC511F00893; Wed,  2 Dec 2026 01:09:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796173759;
	b=a/BDyPoXjzPM0KnGAXFKBYJYozCVNPzavorY5apGMoCms0U1pwiCfd3i/9iMYcRHHwaZ
	 qrl5YtYgLLu5cRPJ/uKCvK4U4ImezPoDuiNj46lPwn0nC6kw059ioJ46KtFK17TQDP8W6
	 Zl5NA1pX/bUjfXMukNi2HxdX16XoGgaZvsGinvyFHg5BvKoLFtLpBdlrtIWZX7K6FM0A5
	 1/TNRQ39JUylD52pE1BoLGNlRXVVb+31oserchM01J8ctjxEkfLEk0BJkXY7PtED2y4Cy
	 a/+aHoDLzJZNdrGHPG5ivdN9hYI+4HDbXNjCs5LM1y650ZehGPtoXhWO6sGjLjr+Ekw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796173759;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/7xghrgDutAwiv5e8b84lBXVAd92qtgq0o2xgEuVJQo=;
	b=0Eeel3eoorZWeMP+cpSwq++kJtA14mbZUSV2MV5VIsh5e4CSFtplzqLiN6l3IsmIL2Kq
	 tYF1Qg4/Y8E65PC1/9f8NCnIqm+kmazeuFjOtYpFZgzozlbtuRKw4CKyQ7PIBhmEX4YJ2
	 u+I+xXPJRAz8GQ/O6YhwAMpl6PQ57rY1QOk5S/xHmX5pSVBr8ASjldO1X/d0Zf2P9FHbb
	 vFqEEpYylzShWTb/t09YIvgNA0ubO7cNBjRisAlAQ47+nX4jPvx5plnzsoNbRFfrnNg1+
	 PDkcImIAHgmaLijZ3aEpQX7rbTA5glrQQb75cJzf4UeURboHOzgRIBN3Xk3KRfFCATQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qEpbnyCl;
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0F121F000C1
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 01:09:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=qEpbnyCl
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B0F121F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=realtek.com
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B219CpxC521960, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796173752; bh=/7xghrgDutAwiv5e8b84lBXVAd92qtgq0o2xgEuVJQo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=qEpbnyClBCu8mbB/uFP+O36E3wdnDoEPrhJApYYJWzp/uerP2PPpjpOYLJ7fPTLnK
	 1MV91uwJGWhy0OSgXk1ZbgofBSW4AOGtPrVwb8YXPQNl9zi0UhWD0cTcoJv8hGTaC2
	 4k6iZGnd0/us50kGD2jQwt0Oia7uRO+7u8M0MpxsU6EflvCYH4FuuR/5IZ7BB8SKpV
	 Qj+Buz82fOKgDFFQKiQH6zyG2lkHO7gC61nLFka7pSzUVZYDRQU9xUEH0Qrm+0qecA
	 LTfCc78kFFlHOu5K/dQ+68X2Ecz+mHC4/7srDHAcTLbMmPKxWi6q6DbTG1+o9ffjJD
	 uA6hCpz06K1mw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B219CpxC521960
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 09:09:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:09:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:09:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 09:09:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Kjell <thewizardofmagicalcolors@proton.me>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "linux-firmware@kernel.org" <linux-firmware@kernel.org>
Subject: RE: rtw89: RTL8852CE firmware crash loop after linux-firmware
 20261124 (fw PC = 0x20150b6a)
Thread-Topic: rtw89: RTL8852CE firmware crash loop after linux-firmware
 20261124 (fw PC = 0x20150b6a)
Thread-Index: AQHdgDJjXmDkhDAskUiyl3tdrR0gmLdI8ukA
Date: Wed, 2 Dec 2026 01:09:12 +0000
Message-ID: <a165e10b9a9742be8d4c1f475d186a64@realtek.com>
References: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
In-Reply-To: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

S2plbGwgPHRoZXdpemFyZG9mbWFnaWNhbGNvbG9yc0Bwcm90b24ubWU+IHdyb3RlOg0KPiBIYXJk
d2FyZTogTGVub3ZvIFlvZ2EgU2xpbSA2IDE0QVBVOCAoODJYMyksIFJlYWx0ZWsgUlRMODg1MkNF
ICgxMGVjOmM4NTIpDQo+IEtlcm5lbDogNy4zLjYuYXJjaDEtMQ0KPiBsaW51eC1maXJtd2FyZTog
MjAyNjExMjQtMSAocmVncmVzc2lvbiBmcm9tIDIwMjYxMDE5LTEpDQo+IERyaXZlcjogcnR3ODlf
ODg1MmNlDQo+IA0KPiBTeW1wdG9tczogd2l0aCB0aGUgZmlybXdhcmUgc2hpcHBlZCBpbiBsaW51
eC1maXJtd2FyZSAyMDI2MTEyNC0xLCB0aGUgY2FyZCBlbnRlcnMgYSBjcmFzaCBsb29wIHdoZW5l
dmVyDQo+IGl0IHRyYW5zaXRpb25zIG91dCBvZiBsb3ctcG93ZXIgc3RhdGUuDQo+IFRyYWZmaWMg
ZHJvcHMgaW4gbXVsdGktc2Vjb25kIGJ1cnN0cy4gZG1lc2cgcmVwZWF0czoNCj4gDQo+ICAgW0VS
Ul1mdyBQQyA9IDB4MjAxNTBiNmENCj4gICBGVyBFUEMvUkEgPSAweDIwMTQ4YmIyDQo+ICAgU0VS
IGNhdGNoZXMgZXJyb3I6IDB4NDAwMA0KPiAgIGZpcm13YXJlIGZhaWxlZCB0byBhY2sgZm9yIGxl
YXZpbmcgcHMgbW9kZQ0KPiAgIGMyaCByZWcgdGltZW91dA0KPiAgIHJ0dzg5OiBmYWlsZWQgdG8g
bGVhdmUgbHBzIHN0YXRlDQo+IA0KPiBUaGUgc2FtZSBzaWduYXR1cmUgaXMgcmVwb3J0ZWQgYnkg
bXVsdGlwbGUgdXNlcnMgb24gdGhlIEFyY2ggZm9ydW1zOg0KPiBodHRwczovL2Jicy5hcmNobGlu
dXgub3JnL3ZpZXd0b3BpYy5waHA/cGlkPTIzMTUxNjENCj4gDQo+IFdvcmthcm91bmQ6IGJvb3Rp
bmcgd2l0aCBydHc4OV9jb3JlLmRpc2FibGVfcHNfbW9kZT1ZIChvcg0KPiAiaXcgZGV2IHdsYW4w
IHNldCBwb3dlcl9zYXZlIG9mZiIpIHN0b3BzIHRoZSBjcmFzaGVzIGVudGlyZWx5IGFuZA0KPiBy
ZXN0b3JlcyBzdGFibGUgY29ubmVjdGl2aXR5LiBVc2VycyB3aG8gZG93bmdyYWRlIHRvIGxpbnV4
LWZpcm13YXJlDQo+IDIwMjYxMDE5IGFsc28gcmVwb3J0IHRoZSBjYXJkIHdvcmtzIGFnYWluLg0K
DQpQbGVhc2UgdHJ5IGlmIHRlc3QgZmlybXdhcmUgWzFdIGNhbiBoZWxwIHlvdS4gDQoNClsxXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC13aXJlbGVzcy9jZGVhMGNhMGUxZjM0MzVmYWUy
MjBiMWE2MjRhZGI5OEByZWFsdGVrLmNvbS8NCg0KDQoNCg==
