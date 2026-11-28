Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873A0606A321
	for <linux-firmware@archiver.kernel.org>; Sat, 28 Nov 2026 14:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6GsKApa
Received: by smtp.kernel.org (Postfix)
	id 811E81F00897; Sat, 28 Nov 2026 14:26:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795875997;
	b=z9B671oUcsVke/IQa2lyBL7lIv4NzWsGwiLiIQnUy1mm3Vpz+8vnqBqnLAxXtsQpy+sE
	 jLRNKeK5mVkHaaGCY705XU29wK5F4zJEtBrnkAABS4F6//Ay14ROOUAfIpy/HC7i3aVHH
	 atv4THBij9cJxrvs9Y1YOJ5aIapOvwrKz5stP1LlDz1roDPkFb5lTer1r3pc8Z2637V7U
	 BKKGMmkDT77UcDxhFZsglnBIOYEuSHNdROkP8mNjN5zEyD5iSmoze3cizBFhscbdv5eCU
	 G+d3BIQhlSRcX09p6j8oYvvMACvQkewKbdHpBlmUT7Stppeis7tV4PQWrkzq4VXJFXw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795875997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8f3ESZ6EIaPSQbylI4/a5z/Qzi0VliJzMaBVFvz0NEQ=;
	b=3K+DQQCnKjBsAm/uERyBfGkEVKYQaj7G+a01H9XrMdf3BTYOSVaxWrw9Q9ULx4YWDHMQ
	 uuCuPCKc1va70FQVDI7qkIT3gvzLoQ1uSbkENus6KTm3JJXDSDe/3RV+qadvbKqNAAlMo
	 zyra012af2CQbfkMtKd9Hm8KfRkrraxMwHtgAOgJbO3D0sRM3WKs8uvk2f/CxUynF9LIE
	 lUWkyZpq/5csba/iukHeKvG25oE+aUgclHJkd9WDIlgLIsFbyL5kwU81tvlWKo/lq7whS
	 7yYdaBRljl86iuXvHSmTrvTiIJ7YHYTlY2FB35C7l0UqTZQgr4+RHTASed5oTqrytgg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6GsKApa;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1B0E1F00893
	for <linux-firmware@kernel.org>; Sat, 28 Nov 2026 14:26:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6GsKApa
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E1B0E1F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5edf97136aaso5408917e0c.2
        for <linux-firmware@kernel.org>; Sat, 28 Nov 2026 06:26:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795875996; cv=none;
        d=google.com; s=arc-20260327;
        b=LMvLCEhQrSRRh0eG/58K2gTYkCi+fMQbGxpk0oNWBE2MbR3dcATfjxuAAUTU6oHw6/
         RYp7wR5LgeW9NkhJKIV/J4dKxf9kJKK/2OQm41momdwRf+zYMhp9Odp3q+oybw7Yqks5
         82ldpGwYsKDDLcBUUhvbv8Qjy6gB8+QeZX24F8iMd06cuNvEQz98dzeZPTecVC1hLWyI
         Fu9etXEw/hUdsNt+5W2W63w2nHHw8D544W5/80Upj3oawrqN83pWSkLvNnii1SgfELbm
         GUafnR8FdqXeOHyfmMgnQ+dAUpwDWHMn5Yl9Q8rDKeOTuiHe28mpAQVOmtcDd0Tn25AD
         Zc8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8f3ESZ6EIaPSQbylI4/a5z/Qzi0VliJzMaBVFvz0NEQ=;
        fh=MgunTQN4P2UFyw1Ct6ZlU23pCDegitxCxeba5nRFOOQ=;
        b=jOIRN7KQ/JDCmaddi6JIOoFfMXtth5vnIDYxVFjvziF4QuBaQmUPIIeopRHKRetxxC
         1CIlspXJR4curVRnDKGz8jSPWzg89M+DhgqHeJplHKynAl9OR18BXL4+wVfmTaD4C8TX
         VT1MNiHVS5QJ0s6yGv4y0PsMYjvaE/ntJkpwWeB3pKdbXq9RTksScGHZNniTtvWg3Z7Q
         5UjYhxsf0SX0szqB9A2gLjHQz6MZfv8eFFo9z1dT0jDIDiDohXKfj4+Z8ZotT2VBEsZK
         8zOhXLUrqi3RtZW35HjSvw2wFpo986DxoOxLRj0AitXtXOSJ3xWJU+6TZK33pKsauX9p
         mklg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795875996; x=1796480796; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8f3ESZ6EIaPSQbylI4/a5z/Qzi0VliJzMaBVFvz0NEQ=;
        b=g6GsKApa3bSQTaUNKcP/Zub5P6pD03VWdlJ8oUheEbS0n8jjLzb4VPw7ajgYO2igQ8
         YFPDwygsi5yp/Afg1LpecvxSWtb6RUVetUjhtNMDxRIxG1ZerzKnQowXiJ8BbK8kJEKw
         zNDKIiICeCnWUzsLZe/gOpHJdiXuFqdlY4/xzkZUhKoA+efxdtwn6Uogq80OpcA+JEr3
         TfR2Ia1r46r+sCUh1Uvd+SXbpGPZCk9H5qAn/G2QyaZtWyl0/j3sDmu6IIQrPD2Aja9B
         o9Ei9x7nPgyiMNWHpXlngm6rkwUTk2CuGKqq91+GR8Oxa3iFV0oV9jHUge6OGZ48RNTO
         9w1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875996; x=1796480796;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8f3ESZ6EIaPSQbylI4/a5z/Qzi0VliJzMaBVFvz0NEQ=;
        b=ELtbVg3FE9jVBpD2aYvMVfB2TbXtD0A4jJ8B7vBAq66+CJsySN++jXoVi+2Bcy1yCj
         RfehQws6HOLb6NRdw6fj99qv/ONd4iU/LQyT7mmcjXPlIdGqjT5nfucvlVrw1zHtWBOu
         ChMcYLBSbNbEx5eUvkxlwoGmvgjsL9GVlhXUCh8VHVwk4Lu2u5TC+k9jvxUge3WknjXf
         zI9QLEJNx30zihHi2gaJ1suqLDIoORdqwotPWM0M34iqldy33kwexfCwVVKMgOPQQzax
         a2pXolinRf15jXBQFHWfeV5gVXO7gtrsZd96ohz/JOaElTN7HdKHE5stegy+NaKeINou
         yQmQ==
X-Forwarded-Encrypted: i=1; AL+hErE5ogq9H6y1IvajMLDAwqx5F9ZoTkGWi6249oMDjXga2Zuum3z7uv4CfPMQytss2FEqcASerw0XmAUT606UUA==@kernel.org
X-Gm-Message-State: APuU4Z9vklO6fRe+my8joWwXwD44z7EJaobBgBVGnh5uCbAfqJybA15R
	uCskK3l326uQ1pLP7dfwjS0Hcea2QjqSumViCLwXgWRd1enUoJcwy5C4Y6hB8w4UXVBW0zcKVFz
	ZUwDif6wyYHBRxQrnMGb7I+pkBEqB/jNLL6yQErA=
X-Gm-Gg: AZFdTZfW2AYROUkNZr4l3cy/YxzjJ/ZcMxAH/+Rza0hTv6jtgMwDwcP4snyB14fiZqU
	D5tJ6gXDnZ5HwoIJAmDqwNcYPL4AZ8iiZvTeTj4Hj45U+9Fss1tsvO/J5KV8/eD5UPCRpfWu4x/
	SgdcBMMbzb46JYcfAemkjLwXEkcjdGdx6xVPGq3FlTKb8FR34DgbsEyCLtpdUXzVcFxznZSPND3
	FVSlZz8tdsSzHcL2FSKdVSYtnVkrKM1C94rq/nZpMLqq+ffoB2hh9IHqlGrnpJGk98R/pvnYvl5
	/XGr/d4u/YI9V38AGUHpz3pIr+UG4WdKo93ep6B9P4Y8zjHhR/DEtHM+cKgB4iajQzEJCz7KZYZ
	b6MwYNCV8AKptRMijL8UGXa1N3zu/R/doakEr
X-Received: by 2002:a05:6123:14f:b0:5c9:c60e:3a48 with SMTP id
 71dfb90a1353d-5ee8afac64bmr19050266e0c.20.1795875995758; Sat, 28 Nov 2026
 06:26:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Lautaro Lombardi Borsatto <lautarolombardi19@gmail.com>
Date: Sat, 28 Nov 2026 11:26:24 -0300
X-Gm-Features: Aa3M54rZDrUuzWVRrUp3ymhEhA-NejdcDEbid_rGZayGnZ_12ZShIZoEdR_VcRY
Message-ID: <CAF706keitnKyojm0AOdWe__dnLeehVWJV9BJZozmi=TvFJKVzw@mail.gmail.com>
Subject: [REGRESSION] rtl_bt: RTL8852BU (0bda:b85b) BR/EDR link drops with LMP
 Response Timeout 30s after A2DP start since FW 0x127C_FD78
To: linux-bluetooth@vger.kernel.org
Cc: hildawu@realtek.com, max.chou@realtek.com, linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="000000000000c9b3f1066156f638"
X-Spam-Status: No, score=1.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c9b3f1066156f638
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I am reporting a regression with the Realtek RTL8852BU combo controller
(USB 0bda:b85b, lmp_subver 0x8852). Any BR/EDR A2DP link drops consistently
~30 seconds after AVDTP Start with HCI Disconnect Complete reason 0x22
(LMP/LL Response Timeout).

BLE devices (e.g., a mouse) on the same controller are unaffected. The
issue occurs with an Anker Soundcore Life Q30 headset (also reported on
Fedora [1]).

Firmware Test Results (rtl_bt/rtl8852bu_fw.bin loaded via
/lib/firmware/updates)

  - 0x0474_842D (bb5d129bceaa, 2025-02-06): OK =E2=80=93 Stable for several=
 days of
daily use, no drops.
  - 0x127C_FD78 (4ca3317e935e, 2026-03-26): BAD =E2=80=93 Drops at ~30s (re=
ason
0x22).
  - 0x42B4_F01B (2f74cccbce85, 2026-11-24): BAD =E2=80=93 Drops at ~28=E2=
=80=9330s (reason
0x22).

Not yet tested: 0x098B_154B (c1a6a1a2030f), 0x42D3_4E04 (8bcc91d13bbe).

Ruled Out (Drops still occur with reason 0x22 on bad firmware)

  - btusb enable_autosuspend=3D0 and power/control=3Don
  - Default/link policy 0x0000 (no sniff, no role switch), disable_ertm=3DY
  - SBC codec instead of AAC
  - A2DP-only mode (HFP roles removed in WirePlumber)
  - Wi-Fi radio disabled (nmcli radio wifi off)

Environment

  - OS: Arch Linux (kernel 7.2.15)
  - Components: BlueZ 5.87, PipeWire 1.6.9, WirePlumber 0.5.18,
linux-firmware-realtek 20260916-1
  - Hardware: Laptop DMI product name LX15PRO (vendor AB8139)

btmon Excerpt

(abridged; ACL data packets omitted)

> HCI Event: ... (0x05) plen 4                     #1887 [hci0] 14.291347
        Status: Success (0x00)
        Handle: 4
        Reason: LMP Response Timeout / LL Response Timeout (0x22)
@ MGMT Event: Device Disconnected {0x0001} [hci0]
        BR/EDR Address: XX:XX:XX:XX:XX:XX
        Reason: Unspecified (0x00)
bluetoothd[893]: =3D src/profile.c:ext_i...                14.292061
< HCI Command: Write Scan Enable ...               #1888 [hci0] 14.314333
        Scan enable: Page Scan (0x02)
> HCI Event: ... (0x0e) plen 4                     #1889 [hci0] 14.315347
        Write Scan Enable (0x03|0x001a) ncmd 2
        Status: Success (0x00)

Reverting to firmware 0x0474_842D resolves the issue completely. I am happy
to test any intermediate or candidate firmware builds.

[1]
https://discussion.fedoraproject.org/t/soundcore-life-q30-bluetooth-headpho=
nes-disconnect-after-34s/201492

Thanks,
Lautaro

--000000000000c9b3f1066156f638
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<br><br>I am reporting a regression with the Realtek RT=
L8852BU combo controller (USB 0bda:b85b, lmp_subver 0x8852). Any BR/EDR A2D=
P link drops consistently ~30 seconds after AVDTP Start with HCI Disconnect=
 Complete reason 0x22 (LMP/LL Response Timeout).<br><br>BLE devices (e.g., =
a mouse) on the same controller are unaffected. The issue occurs with an An=
ker Soundcore Life Q30 headset (also reported on Fedora [1]).<br><br>Firmwa=
re Test Results (rtl_bt/rtl8852bu_fw.bin loaded via /lib/firmware/updates)<=
br><br>=C2=A0 - 0x0474_842D (bb5d129bceaa, 2025-02-06): OK =E2=80=93 Stable=
 for several days of daily use, no drops.<br>=C2=A0 - 0x127C_FD78 (4ca3317e=
935e, 2026-03-26): BAD =E2=80=93 Drops at ~30s (reason 0x22).<br>=C2=A0 - 0=
x42B4_F01B (2f74cccbce85, 2026-11-24): BAD =E2=80=93 Drops at ~28=E2=80=933=
0s (reason 0x22).<br><br>Not yet tested: 0x098B_154B (c1a6a1a2030f), 0x42D3=
_4E04 (8bcc91d13bbe).<br><br>Ruled Out (Drops still occur with reason 0x22 =
on bad firmware)<br><br>=C2=A0 - btusb enable_autosuspend=3D0 and power/con=
trol=3Don<br>=C2=A0 - Default/link policy 0x0000 (no sniff, no role switch)=
, disable_ertm=3DY<br>=C2=A0 - SBC codec instead of AAC<br>=C2=A0 - A2DP-on=
ly mode (HFP roles removed in WirePlumber)<br>=C2=A0 - Wi-Fi radio disabled=
 (nmcli radio wifi off)<br><br>Environment<br><br>=C2=A0 - OS: Arch Linux (=
kernel 7.2.15)<br>=C2=A0 - Components: BlueZ 5.87, PipeWire 1.6.9, WirePlum=
ber 0.5.18, linux-firmware-realtek 20260916-1<br>=C2=A0 - Hardware: Laptop =
DMI product name LX15PRO (vendor AB8139)<br><br>btmon Excerpt<br><br>(abrid=
ged; ACL data packets omitted)<br><br>&gt; HCI Event: ... (0x05) plen 4 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 #1887 [h=
ci0] 14.291347<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Status: Success (0x00)<br>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 Handle: 4<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Reason: L=
MP Response Timeout / LL Response Timeout (0x22)<br>@ MGMT Event: Device Di=
sconnected {0x0001} [hci0]<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 BR/EDR Address: X=
X:XX:XX:XX:XX:XX<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Reason: Unspecified (0x00)<=
br>bluetoothd[893]: =3D src/profile.c:ext_i... =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A014.292061<br>&lt; HCI Command: Write Scan Enable=
 ... =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 #1888 [hci0] 14.31433=
3<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Scan enable: Page Scan (0x02)<br>&gt; HCI =
Event: ... (0x0e) plen 4 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 #1889 [hci0] 14.315347<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
Write Scan Enable (0x03|0x001a) ncmd 2<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Statu=
s: Success (0x00)<br><br>Reverting to firmware 0x0474_842D resolves the iss=
ue completely. I am happy to test any intermediate or candidate firmware bu=
ilds.<br><br>[1] <a href=3D"https://discussion.fedoraproject.org/t/soundcor=
e-life-q30-bluetooth-headphones-disconnect-after-34s/201492">https://discus=
sion.fedoraproject.org/t/soundcore-life-q30-bluetooth-headphones-disconnect=
-after-34s/201492</a><br><br>Thanks,<br>Lautaro<br></div>

--000000000000c9b3f1066156f638--
