Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C1D606A323
	for <linux-firmware@archiver.kernel.org>; Sat, 28 Nov 2026 14:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4PrGUZ/
Received: by smtp.kernel.org (Postfix)
	id C0CE31F000C1; Sat, 28 Nov 2026 14:30:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795876209;
	b=wCemIdzGyvuVesR1yogec4LnnyFi8zRLLIjObmWqzUChzcxb41vZni4iWnKK5iEt0JzD
	 K7C1m+i+e23FdT5IeET8rsDwUcWUiy8W1msV9hqI+MnodzIGoi4q8lbRibr5mS5dmCjFB
	 BndyCqC42vzlKawX9bQ952HnOB1XKnvaHQka/g0njPe+3/4Ewz7UcWeGrG+/2s6EaEl7v
	 Xwf9gzTx4ig53uwbYKUpXpiivJo6mykr+E0VheUVYeTsy2hwyK+2EaXsucoscdxBjksI1
	 jhnAs7/eILDB8vZ9GAy6GGeSMcHPS7dwwjiNh3p7uaIjMRtF9MnvY0bv1pQ4IDlxDOA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795876209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
	b=uydczcMUPqYqT3/IKXnDH7kHUcY82w1TC95Z7tx6RcV/exSK4NjQZXbDnYmtggxdyZxF
	 uSlSi9wW/GHIEW7zrcx/KKc02Pr6JMbcasGjcFwsFWsRxCMJhW91or7SUjn3p/RauOd3r
	 k2VDil3TAxi1k3cHZEHq0cUuy9qIvtp4CjU/dGE4ZLLD0TdsJlthUnwIsjLa2X/0mlj+q
	 nC8f1gRffWmIakF5rvVex+WweArxvSQvMxM2AKhatsPy7cTr3oysYViuVTxOTYG0TJRMB
	 usXIMCVkGGrqfzpA7P8BztV0JWEzO29IX3xlhhxRmmyk3so5S0bf2PQIPdKDlL8G5TA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4PrGUZ/";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFC7E1F0089C
	for <linux-firmware@kernel.org>; Sat, 28 Nov 2026 14:29:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4PrGUZ/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AFC7E1F0089C
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5eaaa9b1591so6276130e0c.3
        for <linux-firmware@kernel.org>; Sat, 28 Nov 2026 06:29:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795876196; cv=none;
        d=google.com; s=arc-20260327;
        b=TkqPlxXC67RAI1NlyP4jQuqmvyMNbRtd94HHcs+OIw8vE7m7Jn0cgVjjpzuCFMVtt4
         b+wqwYUWKyWB1ypg7IgvDHz5tibcgibtG5k5MA8lMqqr9EJrHpyHCS/4IXqe62Qbf61b
         f2UgG0QOsmoWDLVK90cwWDiW65OLfq3vcrc7Wuy7bLFr//O9flwsEbleFMaSOEN08wCi
         MEw+So+l7o6WrpBTK6XcTKRqTST7tNMAr2jqjFA29FnIlA9MP7PHWiC+/ilvrtCOzvWq
         JI5J65LSCxZAz9Ui5H9haBnUWiKaXQjBEc/nlLr+HDBLxNMYj5yZTz7jYjfpQphVipbR
         2+Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        fh=htEhKW4pOpsXJBjnF9wm+Ne3Ys5NKndA8bf/sABuly8=;
        b=CcHng/mBDby5e55rgxCHVj2S27RdQu/m5Hgx1XgomwUfDkqqH0KideRTCbqAwN2WOZ
         yRd1u5kwNpkspszBpeQZ9HNc/uwLdhWFhEMGUCr4JQN/PGs0Y0qi++4/ELW0DhBRjgRp
         2he3Zdcziz0VFAlA8NOXhjWjIFl03+IYG67+u2BB9RPQS8gDy4kLJ7OfdRsIJ+FV3mGB
         PFPgTR82gcwvP1g0IqP+2hviN40lsVW05m4J5BfYp1MbfkPZc4cryFXiPdzlq7HeWmg8
         /asrUtZYjO9dfny1yx3Hr2SPUoQqn8o0F1YnL23KaFN4nm09lNuFvtlIsZ9rNYJe0ff6
         j8og==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795876196; x=1796480996; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        b=N4PrGUZ/HiChdE4sPU2u3SCG2Ghuuok3GgPSAUyf/ni5/zR8n/x/WlWaTwwNoH4ga6
         HSGUOlR56/zDxAmaUOCqKVGMGV83JX9T4Nb9BMDRcNMbGbZCTxYcXduIn1pNndqCaNyL
         2NiXfv3S+P1iKQClf8PuMVELfitEEZJeng4UH0wO+/NvN7g5nIOc+aqSPhgwd48Qxxr3
         KCsJPePeIZzyG35ZIRLBbuv9z/ZXXQjNS3n7ju1axn8TwLzKvJIiHMdJYGzWJ0adSNyf
         +ujt91id18VDiv4r/I3xsjnk9vUFnENSdUq380YG80fz2KW25iAhEF5BvsU+yAwZPJvd
         5XTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795876196; x=1796480996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        b=j0MCFe/HawinYJo86W9r3kW+KVMjcwB5KNCB1+/AqZOHf9z04DIcISSbcZWp0NfzKV
         wR+a3ynm5jmJUJhjSaqHvPIE3ky0Ci6N6Aoy6+PXMLMkRb2nhG4VBpDEea7yXKWsw9W7
         d2DBgh+BQ8RMCTOwI7P/X3z6ficjPIUIf9Cb+Dck2wrVDl30PAut0fdK2jcQa3BzPIh5
         8hIhs9Srvk2LCiZWsC2mITyJnMlSRUafsvfY8Ggg1IOV7mVVTTNpartQ/rj/Omp+22el
         bATLxSJpUAAU/ZNg/zNThtZIsBh30xH4LONlDG7rSafA2iRU34gdnuphUO0coPmivRAs
         GNRg==
X-Forwarded-Encrypted: i=1; AL+hErFxVBmuxS6k+V8S9BVd7TdoeafyND98JtTVt1Xp/ClTwVzjQrpkupVeG3O4S+IDLjB4A4PZi7i0R2ykM34CZA==@kernel.org
X-Gm-Message-State: APuU4Z90xtBAc8MAXQjZIc1rd8C0+Lf3jzQCmI7F8j4i0Tdja/yO1teg
	vxEvjYvHK0R5cMzmsotfu/d+q47RQdVbZQQP32JJwxfRW81urUOXJkFFYIvw0X3RXmIb7APYIJ2
	laHivY9rT35p9APsUwNSbS+GjiJ2IyGptWxRG7kN7nw==
X-Gm-Gg: AZFdTZc2j/cW59wviF7WC92jnxcQHsOZ+pzx3CJRszVLV9dDErJqixmPDoGcCKSH0Wo
	T0hgeqqZxzhzdHUlPntu3ZYPbRHZFsXXNQC3GR4ztJW1wTfBCqdI5MoDQWtZcJ1nEye4HiQVOX/
	OUVdJHcySfhQdFgfroikIdwoM7Ia7fjzzuvDJUC9P/zfhgBhrg+8lwRvkJwjo3R0yGcDC4yuMNL
	8d1/3r7Nyr+akML5ikX3bzvt6fwOP7y7RZrHk7iWHpSj6gYc/E784A8JheqiZV4+PmVUvpJwE3N
	A2Iw8SvvKZZutxwh+uaNb0y1HOFFIULIYLXw0bsgudXZnQoS6r4YGBgZfLQM1QLj2Vbv0GeHXVi
	9tq7GANWb8x4tFrUbCjGoZw4LrUBa/lrTlaeeqQ==
X-Received: by 2002:a05:6122:2192:b0:5ee:200a:8cb7 with SMTP id
 71dfb90a1353d-5ee8af7ecbfmr17356226e0c.17.1795876196689; Sat, 28 Nov 2026
 06:29:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Lautaro Lombardi Borsatto <lautarolombardi19@gmail.com>
Date: Sat, 28 Nov 2026 11:29:45 -0300
X-Gm-Features: Aa3M54oz97fUv7D7DIqPVwG7TrCo74bgxPASizBTADeQdUm9KVqFod77hf84NyM
Message-ID: <CAF706kft2cPXaoLWCdzby_wE-OCxut9B4seTE0dsyzi7DNK58w@mail.gmail.com>
Subject: [REGRESSION] rtl_bt: RTL8852BU (0bda:b85b) BR/EDR link drops with LMP
 Response Timeout 30s after A2DP start since FW 0x127C_FD78
To: linux-bluetooth@vger.kernel.org
Cc: hildawu@realtek.com, max.chou@realtek.com, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I am reporting a regression with the Realtek RTL8852BU combo
controller (USB 0bda:b85b, lmp_subver 0x8852). Any BR/EDR A2DP link
drops consistently ~30 seconds after AVDTP Start with HCI Disconnect
Complete reason 0x22 (LMP/LL Response Timeout).

BLE devices (e.g., a mouse) on the same controller are unaffected. The
issue occurs with an Anker Soundcore Life Q30 headset (also reported
on Fedora [1]).

Firmware Test Results (rtl_bt/rtl8852bu_fw.bin loaded via /lib/firmware/upd=
ates)

  - 0x0474_842D (bb5d129bceaa, 2025-02-06): OK =E2=80=93 Stable for several
days of daily use, no drops.
  - 0x127C_FD78 (4ca3317e935e, 2026-03-26): BAD =E2=80=93 Drops at ~30s (re=
ason 0x22).
  - 0x42B4_F01B (2f74cccbce85, 2026-11-24): BAD =E2=80=93 Drops at ~28=E2=
=80=9330s
(reason 0x22).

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

Reverting to firmware 0x0474_842D resolves the issue completely. I am
happy to test any intermediate or candidate firmware builds.

[1] https://discussion.fedoraproject.org/t/soundcore-life-q30-bluetooth-hea=
dphones-disconnect-after-34s/201492

Thanks,
Lautaro
