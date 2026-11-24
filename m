Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDFF606A31E
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 06:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaesler.dev header.i=@kaesler.dev header.a=rsa-sha256 header.s=google header.b=nAysfJkJ
Received: by smtp.kernel.org (Postfix)
	id CCF7E1F000CF; Tue, 24 Nov 2026 06:33:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795502017;
	b=SSZyD0eleFOQUJRzxZrm+E+77JjBTR7I+5fGjlcvgfkqkODCsl7KO1K/YHIDcWt7a7RO
	 mREIegIj3xHcfS6b+gwIpBWnWBULikSPVGRZ7i4jAYo2WoP9hHDigJAcVLYEXyPlte9fv
	 vTTDG4UC99PKQ3praGG0v2bpgzUjECaAPgSfICzCg3ulGxTLMfbRJkKMdV9DS9J2Zo6Jg
	 a7xvLOzeyi5xDC47xz/Xp34nHc5z3+S82Q1ImpTw8FnYONwhOgyzVg8/DbI7XBjmunIg0
	 PaoxvHg0JO3m9yiNYK7VcvhXBEW8Z8zpCwFNPbxmOqcKISxtrJ7IiJbyofim2D+VoHQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795502017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=REhh7/YTz3wNrV+EzNK0lmW1EoLOThAiLGQTMtY6gxI=;
	b=DsdokuiZl6X+X3mQuv1C5jZ0iKnxMrxyamsqjjoNOECBmWfXT+0jgLJBdDpFedaIsr06
	 vOmlCjHQ9QemiaU+SqV1Oy+zdWREkW/QTqH/R3yuYu8SlVs0bVEPdrUe3Aev0HUZXPqYE
	 CaL5O350pqsh9OHaHZjvV+AcaIOkPioOQisVjVlpmCdIw1KGcm8LZ84PlYrKQshpZEbQg
	 0mhrNuUBM5Pdr5y5WTF/iPAr00RbssRY1ccOhX++zU8qizPXUke92yiuESrhCUx084L4P
	 /mf9XGvZervnyjr4vJPf3VOKtUwyiJEA/7fBvGpYOapzhkWNXFeMZ8gJE8PDAllkCEA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=kaesler.dev header.i=@kaesler.dev header.a=rsa-sha256 header.s=google header.b=nAysfJkJ;
	dmarc=none header.from=kaesler.dev;
	spf=none smtp.mailfrom=kaesler.dev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A78A1F000D1
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 06:33:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaesler.dev header.i=@kaesler.dev header.a=rsa-sha256 header.s=google header.b=nAysfJkJ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 1A78A1F000D1
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=kaesler.dev
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=kaesler.dev
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b50a4bd2f3so853823c88.1
        for <linux-firmware@kernel.org>; Mon, 23 Nov 2026 22:33:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795502011; cv=none;
        d=google.com; s=arc-20260327;
        b=QuorWpTprcfOEw2Nsi772fR1P7rEDq1UmBXrdfZtX+opd/D66sUNVNb4bypk5NBVmZ
         oJ61o6X82slWgTaXW0D1+2Z8V4fYjcbm9QsunSsYNHMI5mkAEp8tA/22Sw4lwCF4HpAF
         yi0nlLO2qKBrGcr29il0uUAw5zE4LCAcI2+R712NMXyTT1TYYW5DABfXpE3wmNA4OYla
         Qqi/OgxOYpydKKb6pIKgEh74KZzkGKporfho1DfaQY+S0a2ycUoWn4MAsbSpDdj90IFr
         NTr+zweRVo73fTHgUrbMH+QcysoFL2GtRZxL08bCK079Fxf63LOCwLbvzrMeY8DQ8Dxe
         G7rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=REhh7/YTz3wNrV+EzNK0lmW1EoLOThAiLGQTMtY6gxI=;
        fh=viVwRC0IG9DWn5i9HjFvZ6uelHhwYVi7M/L4hUemNqw=;
        b=cfxkmnbyWeJNrHO857oSvLmldTpCqHnABpK9D5qhfNtXi59w4wM5/KfftDQPCvR/GS
         1kOellKugh8vvtPaiUHTGj1Pq1j+4xYMUJaPc3VIjqy9WDW3SeqprOvP9xQQkOJXZCc2
         h+R/2X1SywHf9P9jhSZvzvTZl9COnjujP+oZSQfuamaZCwkx8ayDXYu621hImE0UxaME
         zlU633qRv9r+karu9zi7z0RO1sm3AFq09vJ/agQtCEn7FSttZAFOl/sSQ9VEbjMyZeQ6
         W459xfvA9lL8OAPwurn6kl+obbuOdYNq07FCtH3bVCzpAEXrUdHdY1B1Q+iU0CYQfUzK
         Z6SA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kaesler.dev; s=google; t=1795502011; x=1796106811; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=REhh7/YTz3wNrV+EzNK0lmW1EoLOThAiLGQTMtY6gxI=;
        b=nAysfJkJuS0QOqWu7ZM3tvoyTqX+xjoEQnIYUGYTgrAoo6HECtixSP4n2tPDMF7f+m
         OvToWAVZfUHfv+1WqZfIWYV23nIGUSJX9ZUCuvtLb6TYjYhX4350UC1wfUcuJjiLYZcm
         Qj7JiUzn6aEYzgyYiilJt4dXD6d2fYourxAyWPABk0yzUvZ7WNMTqoMPfTC4brx1u+1j
         S/niS1JaMFU/RGSm0LuLDlc3MBCzIia9NjVy4PbD6LkKUOYX+oUCuS5UrRZlvpS6GgoZ
         Iv9FO42+aNtaWnBv8ObAHEbloQQX28cq12WgTcQHDiFwFWuMIELsqo1kJiH3/xnMCQOz
         HsvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795502011; x=1796106811;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=REhh7/YTz3wNrV+EzNK0lmW1EoLOThAiLGQTMtY6gxI=;
        b=CKHzJMc3iLSM4VtKf4VzdhK/UjubWoi4XryfzsyFsA77Uzi/4ejx5xJe//obtr2VXG
         Iegqr+SC2On++SvTSRCZxtD+Plmie9xuHEuWsEkpbPW2rllrCLPucK75P8A2jm54ed+8
         QaU7kElwlJS4rMbEuQN6PscVw219O8ze5Yu49/o+SyfpgDUfHtNQjT7uZaCc7l7iLsR9
         LWUOZulFBRPH6FPgs6fX3vuCeY/62JLnjgVQrZpCCzoOlHQcrlSAmRvamRxrXb3Hrwb4
         EjT/eVe5ecWIWjtrGQyyD+7ijWZwGGKaroyXYPZJ473+FEM391gfyGO7k0iV6XPG84w9
         0TgQ==
X-Gm-Message-State: APuU4Z85NLEwxbdP2QNLCsAq9MyYThb4cGq23B+ke5HOM5AibHyIqGCY
	kOXK6uzxfFIbjjWz/LiJBAjoIqNBTHI6ixnGLkhvfovAXiHHSQfqodzZrYg0wahRFw4XJ1h6+/J
	G4HY/G6DjJrICVMSSzYZkuTbfRn+9EeGX0+lvcLK5m6M=
X-Gm-Gg: AZFdTZfqs7Hz2En9j5LxORdUle7anDBS9wjW3TRoY1LV4EJJ+05vulH0U3Gqd2SmN+m
	XwvFmwdH1OV/t+dei1vXrSgyihIcgQVDuMzXfOP+UYyPVOir7yyFC/dnnLDe+Ze2DsvhqiAcJU6
	TttVFGThNqYNE0l4sS1yP8Wb02D4erka5+qaAcwKtIeHwewBk4WlwLKzhoHk6GD7H+wzvZhjBNJ
	Z0T69pfnML6hX5sPJDbXVRFAeKQguNicRj//jxvWp18TYbFGYHF7lfwt1zzEqsBdciZv8ptaGAc
	scxDT3LCyXEd0eu1G4EH3wyiY8ndNUEGCwbRIlyptDc250oQp6HeVvmWstjdGhdV2fFj07z0KSm
	0uRquVIvjM+PafOAQptkkYiprWMvJKPvSRvyFOlnpdQ7++wfeKOoKOW9Gy/WmukkR4Q==
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id
 a92af1059eb24-1b556900476mr15797052c88.36.1795502010974; Mon, 23 Nov 2026
 22:33:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Rene Kaesler <rene@kaesler.dev>
Date: Tue, 24 Nov 2026 14:33:20 +0800
X-Gm-Features: Aa3M54rkonNeAsd3ahbxAXwlPLYqstfwu2PFg0OzXDlYY6hghEmJRB8TTs3-9tY
Message-ID: <CAJZ8yu0udm=+cdOdxBpReit3LQSAndoT_sgAz2uzd0EMKqd=nA@mail.gmail.com>
Subject: Request: Lenovo ISH firmware for ThinkPad T14s 2-in-1 Gen 2 (21YY)
To: Vishnu Sankar <vishnuocv@gmail.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_NONE autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vishnu,

The ThinkPad T14s 2-in-1 Gen 2 (machine type 21YY, Panther Lake) has
no matching ISH firmware in linux-firmware. The kernel falls back to
the generic intel/ish/ish_ptl.bin, which fails to load, so the
accelerometers and gyro are missing and auto-rotate and tablet mode
don't work.

Kernel log with linux-firmware 20261019 (Fedora 45, kernel 7.3.4):

intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_ptl.bin
intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10

Expected file name:

intel/ish/ish_ptl_53c4ffad_81cd9dbd.bin

sys_vendor  = LENOVO
(crc32 53c4ffad)
product_sku = LENOVO_MT_21YY_BU_Think_FM_ThinkPad T14s 2-in-1 Gen 2
(crc32 81cd9dbd)
BIOS        = N4UET24W (1.07)
ISH PCI ID  = 8086:e345, subsystem 17aa:235a

As a test, I extracted the OEM image from Lenovo's Windows package for
21YY (n4uss10w.exe, "Intel Integrated Sensor Solution", 2026-04-15):

IshHeciExtensionTemplate/FwImage/0004/ishS_SI_7782_sign.bin
sha256 9df21980357dd84f269587a9de278bf2172bdc3e21914953007443a930b14c2b

Installed under the name above, it loads and works:

ISH loader: firmware loaded. size:522752
ISH loader: FW base version: 5.8.1.7782
ISH loader: FW project version: 1.0.7782.13373
hid-sensor-hub ... SENSOR HUB HID v2.00 Device [hid-ishtp 8087:0AC2]

accel_3d (x2) and gyro_3d now appear, and screen rotation works in GNOME.
Could Lenovo submit this firmware (or the proper release for this
model) to linux-firmware, as was done for the X1 Carbon Gen 14 and X1
2-in-1 Gen 11?

Thanks,
Rene Kaesler
