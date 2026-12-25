Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEFD606A320
	for <linux-firmware@archiver.kernel.org>; Fri, 25 Dec 2026 23:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RP1+4Cif
Received: by smtp.kernel.org (Postfix)
	id C5AC41F000DA; Fri, 25 Dec 2026 23:56:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798242972;
	b=HQlSJtQrMv6p9WEFZLTNdXQaoxM0ksau7CQ74w6w5BtpR2KnST69q43OPOT2n6f9S3PG
	 N1OL5y/JfJ+x2U16KWVHOnJnYFLiwHehJspfHH6PQt5iM7GxIDUY/twTKBd5wrfl2OXlG
	 pccHU5vozG0x/MuyiztGQU6VEjzsHKF+UlDAKIsHjHqoxZQUIF1jOlLHNTAeZlQJiC1ZX
	 Wu8rN2LtbVK1NzPv6vZv53R9LCylUxEbzyFDFKvlx/IotZ9tRKR3bfAei/exK6Z/N2iAt
	 +ylCJYyBV6G7Xs443hMJKwfygjMXKYVN0Se8TwH+3WCSpYhxeHUbrdiQJBHa2ad6BYg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798242972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=m4qgPhfFK4V6yMUyg+i09LDWLB92INdvnE7sd76+cHk=;
	b=PiThGHeATdrpZhaCsrhpch5perQY6h4rX5cJAyT30/VWFFJT1ncYKL9yh8ayJx6oP7pI
	 SOn/Cl6XfXMHiQCa77cRO9dYcxIW6LBpqVfd6snVZzaoX6v4pzHL7WDJZn/msf7aHqyRH
	 IQL4bBE2+xz4734WdXGP19IUcaMqXew2I395xJavLQW70hH12xgB0xEH2I1JG7zxAIshw
	 gJPIE/zs4FII1hXhXJiQK/NwTsldfO8O9iZw4n3G0ybzxBygI6QBd5jINStugjC8AgYao
	 kLFG9GIhiY1x3657FrAiwf8oe7YNPP8UXOw9Rll5IJT7rMIghCSeGGt+j1udZM+UtfQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RP1+4Cif;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36F961F000D9
	for <linux-firmware@kernel.org>; Fri, 25 Dec 2026 23:56:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RP1+4Cif
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 36F961F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso439436266b.2
        for <linux-firmware@kernel.org>; Fri, 25 Dec 2026 15:56:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798242971; cv=none;
        d=google.com; s=arc-20260327;
        b=sR906Zi0pm/TkpO38BG0AYzdvjsAks7j+udWHlUtH0IU3DNbZj7aFE+1goHYSWzNJI
         NqpHzv+bX9XW4mtzmHKiEyeJdf6og2tntORlz8u7EwUDUDydsIxDNfrxU7vDXBUJZ8uv
         dGQuWM4rC6YI6NhdNCAL2+ImzZAAYjF9k8n80XWsK6bVXecv88cbgK6eglDeW4T4QsCY
         xJJ6Vc9z4pu55EijvXLIsuf4HC1YdgCm7HfqOP8IVQ/OHLqn89rScFatp/uUwPVnwDZx
         KawOEzHtWlpaU1wvm44CyPRGz+hmVqMwSxGGIEZPOymrYU+JgnZbWnSq5nDiphebdTS6
         6Ojg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=m4qgPhfFK4V6yMUyg+i09LDWLB92INdvnE7sd76+cHk=;
        fh=8Boy4mUqiXhrvKQoLPEmfPmitXbCTtuN0jrDHDYI30w=;
        b=iGg63NNFh/riivkcS5S88LZyQB6jWuWQuNVy+qNiLuloPKocZ+4hnyG8LngSZsJXB3
         dNLE78iN4vGE944IuPAZx7cSjzjdz9k/FInXH7ad6nwAKwgwiCt8dPFLaH0DFEq5XKYk
         C8kgtgAzVbs+ZB/gOmYEX2a9krUCDYnNHfsULk3M3CkosyJ2zsrwlb1tPhTIHRAZxCkB
         gwVAQ4TNdtQSqKeC5r5ER1JMhQYmMqKQZ1lEYP5llcsxuBmvOJUe6NTN3V+3M0ESxjYN
         RjtUXiT90jEd4UcOsqbTbNKa+viQFOZC4yuucg6ANUza96YHJtaz+cSNj/94qY9n5awN
         WWew==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798242970; x=1798847770; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m4qgPhfFK4V6yMUyg+i09LDWLB92INdvnE7sd76+cHk=;
        b=RP1+4CifxKtJDN0DdxP5fNOJfQI5B6bsfw+DEYqt+3nchQN/2dGvwWCqB4FXpBjwrT
         rlWmoBX8W41zGTyQMfdU2b4DRGmTvaVbkR+RJBHEh6J8nYaMU8jb4dxBgCcSF9G9faPL
         3TcNrSAC1ws0jVhk6aRaVW/kFXhy4kSVsWWFpbgtOGq/d1+IUkN7gZsdDv1Cncfj7MTN
         vzWRPkk5w3RMSFMPsVerbO1F8qAJZTyugxUdcmPpsoyjuZb8w6nxoV0CVmSDOO51VF4w
         Wu5FbRjH1LT+Xlj+GperGtuk+cmfUcAC4doXuAWJ8ItIEyzfeUsYCDxSR82B0GoXeg6q
         xe4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242971; x=1798847771;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m4qgPhfFK4V6yMUyg+i09LDWLB92INdvnE7sd76+cHk=;
        b=HTRbDe/v4sKVxlwtl415Z0nifuEUCGAMzoz7f0KS2NATWFrT34R3YNgT54cQeYVYaK
         W9Kae2sGJ/pqnsrgAqWLqm5XAzJq0PCs1OrrcXce/E1RX4m1hgFfWQYXxRA75C51HCNa
         zYXYDY4n6J+io9X5OXZzifZuO+DfdePc91Rm0AO9aqQeOQV3nKFbo6YcEVzsg/jlyAM4
         Fok70PAPw7SF9MkBxGa/DV0QciwVKqUQL3Km3B2a2Z8ZHyflyI2xOdl/f1WQNTtpzrAS
         icK4wXflG5tG75vFKNXnMy5nbOdCiod3tO0yT6BE9gbrRyPSDr2pa3NeWzbI1KHsPeKs
         vEYQ==
X-Forwarded-Encrypted: i=1; AL+hErGsrvEmpdz0F91nyPwrhTcLpe6nnhiYgf5T30i86rRCU48qCXeyk4NZon7cRQkHohfn+Y98FzBPcLcK2n8q1w==@kernel.org
X-Gm-Message-State: AB4q+uHtmDHzJzgeJEvjGw2jlPfifhoaZJ+3lLrqHpuVcfrqvVa4sMv/
	yhTebBj6jAnD7TxdpZ4n/x0cwF1PhvKQXwcEGIG8WZSvxlU4A98abfitAzNQesHbIP5a9NMv9dB
	vCDXr4kXx1rA+PKyDiDKua9Ct7VxaSGA=
X-Gm-Gg: AZFdTZegjoBCQd5t0IcAHoCHQRHwTVYKzu7o1/3K4gQzhmfL1y6adVMJUgo6YdadwEs
	mt/0c6hslgXgj929lCrl/4ZIX3z0aW+RvqY2uKZeeZoAMGG5PmNr9mfz48+MBo/3DBYAO9glHhJ
	FYYnAwf8ofKk+d2QLcdgJR9IiWsIsr9cEGp+WbJ0GSz2xvOklRtwMSDedQbpIUQ7rB1u/PfpWek
	Dvm0SL5s/i2pMZjfLvXAyOs8ocDNf5hm/GWYALXhZwlOk+tRo6lumzLxeNc1Q3QID1Axh9ki8Ti
	ccVPmr2Fscmxcc3QpncjLoQDYItn/lwauWRE/y2INd9JiDv0YMKnqoeEMR5cRL38moEMDMkV3aF
	hmCHoX72wGULoINxVufX1t+7q+9ElyiqGmKwvzkp2KIOP6Ft1g3atGuH3EV74lfrWPMI8HXJDJj
	Y5uBWYkgGSEf4=
X-Received: by 2002:a17:906:4fc9:b0:c50:5d6f:df2 with SMTP id
 a640c23a62f3a-c59ea947592mr755001966b.45.1798242970345; Fri, 25 Dec 2026
 15:56:10 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 15:56:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Emmanuel Benisty <benisty.e@gmail.com>
Date: Fri, 25 Dec 2026 15:56:09 -0800
X-Gm-Features: Aa3M54pYcCDwwEF5CT0GYnohtTQL8RwggnySUmNTGfVyOPBU3R-EiSkg8D2W8fM
Message-ID: <CA+i8gKJph_awDP=ezbRTzAa2hzpb6nQQ-4EQB_e-n5NGAcVqFw@mail.gmail.com>
Subject: Regression: WCN6855 hw2.1 fails MHI power-up (-110) with firmware
 3.6510.45 (commit d2f64daf)
To: jjohnson@qti.qualcomm.com
Cc: jeff.johnson@oss.qualcomm.com, ath11k@lists.infradead.org, 
	linux-firmware@kernel.org, linux-wireless@vger.kernel.org
Content-Type: multipart/alternative; boundary="00000000000077a4ad06637e11b5"
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000077a4ad06637e11b5
Content-Type: text/plain; charset="UTF-8"

Hi Jeff,

Commit d2f64daf ("ath11k: WCN6855 hw2.0: update to
WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45") breaks Wi-Fi
initialization on my Lenovo ThinkPad X13 Gen 4 (model 21J4S0P900, BIOS
R29ET68W 1.42) with WCN6855 hw2.1 (PCI 17cb:1103, chip_id 0x12, chip_family
0xb, board_id 0xff, soc_id 0x400c1211).

With 3.6510.45 (shipped in Arch Linux linux-firmware-atheros 20261224-1),
MHI times out after 20 seconds waiting for the device to enter SBL or
Mission mode, even across multiple cold boots:

ath11k_pci 0000:01:00.0: wcn6855 hw2.1
mhi mhi0: Requested to power ON
mhi mhi0: Power on setup success
mhi mhi0: Wait for device to enter SBL or Mission mode ath11k_pci
0000:01:00.0: failed to power up mhi: -110 ath11k_pci 0000:01:00.0: failed
to start mhi: -110 ath11k_pci 0000:01:00.0: failed to power up :-110
ath11k_pci 0000:01:00.0: failed to create soc core: -110 ath11k_pci
0000:01:00.0: failed to init core: -110 ath11k_pci 0000:01:00.0: probe with
driver ath11k_pci failed with error -110

This reproduces identically on both stock Arch Linux 7.3.11-arch1-2 and
tip/master 7.4.0-20045-ga79543c10b20. Downgrading linux-firmware-atheros
back to 20261124-1
(WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41) immediately
restores Wi-Fi.

Happy to provide full dmesg logs or test any updated firmware if helpful.

Best regards,
Emmanuel

--00000000000077a4ad06637e11b5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Jeff,<br><br>Commit d2f64daf (&quot;ath11k: WCN6855 hw=
2.0: update to WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45&=
quot;) breaks Wi-Fi initialization on my Lenovo ThinkPad X13 Gen 4 (model 2=
1J4S0P900, BIOS R29ET68W 1.42) with WCN6855 hw2.1 (PCI 17cb:1103, chip_id 0=
x12, chip_family 0xb, board_id 0xff, soc_id 0x400c1211).<br><br>With 3.6510=
.45 (shipped in Arch Linux linux-firmware-atheros 20261224-1), MHI times ou=
t after 20 seconds waiting for the device to enter SBL or Mission mode, eve=
n across multiple cold boots:<br><br>ath11k_pci 0000:01:00.0: wcn6855 hw2.1=
<br>mhi mhi0: Requested to power ON<br>mhi mhi0: Power on setup success<br>=
mhi mhi0: Wait for device to enter SBL or Mission mode ath11k_pci 0000:01:0=
0.0: failed to power up mhi: -110 ath11k_pci 0000:01:00.0: failed to start =
mhi: -110 ath11k_pci 0000:01:00.0: failed to power up :-110 ath11k_pci 0000=
:01:00.0: failed to create soc core: -110 ath11k_pci 0000:01:00.0: failed t=
o init core: -110 ath11k_pci 0000:01:00.0: probe with driver ath11k_pci fai=
led with error -110<br><br>This reproduces identically on both stock Arch L=
inux 7.3.11-arch1-2 and tip/master 7.4.0-20045-ga79543c10b20. Downgrading l=
inux-firmware-atheros back to 20261124-1 (WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_=
V2_SILICONZ_LITE-3.6510.41) immediately restores Wi-Fi.<br><br>Happy to pro=
vide full dmesg logs or test any updated firmware if helpful.<br><br>Best r=
egards,<br>Emmanuel</div>

--00000000000077a4ad06637e11b5--
