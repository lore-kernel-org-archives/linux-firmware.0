Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795C5606A684
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 10:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CWVPphSs
Received: by smtp.kernel.org (Postfix)
	id 72FA61F000DB; Mon, 28 Dec 2026 10:06:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798452417;
	b=gLNh6eYSlxr8SoQW667iFKhuOvcnUilIfvXs73Nm5A5c3SysP6+giwW+a0kWpVOiU1dP
	 pp2Y+QQE83FLUyvSemYZ1AzqTfNPr1oe/gzv70h1xhiSnORi+0OZYdj2tFQA8Ozo6jn5d
	 jn6FYnp3B3xM9PcPs9NCMLkEMTaNWCUZlTN4J7mMV+mKdZj59PILOY8EY8QJVWlrONu5e
	 reydY5mK1xADbbrtVNXp4BdDoef1K5a12hHXGMbiBGN1gAgj5pb8Td7w5XfUIovAPH6Qj
	 7iDpcK9D7qo4WJJfg5biqqwDxFG6p2mYlYihmMKy+fX8awjgODxSjTg4DedL8vn4wBQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798452417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
	b=y3c8HqWchtXBoPDg31skKPzjlmstLESD5mNA1dA1+MaQdXyZhQurmMKg0E9rdgAuhi8p
	 ZIPRjUX+DVA7ACMdaR30/ql7emdfEI3YJThaiBAJ2viSt27rhEZPZrWl30rbRENrqvINO
	 5guTgTmmJrtR0JTGb23Rz9fEdC/LHOmuZPQ9LOo5+ld7gbKRH+7zwpJyQwwU5wbcATWfe
	 A/Hbftyjf3CUgTiH388ccUyCONZD8anuScekfGcohug/bRvJZliG4lwFIuviz36qN5Dec
	 8rfXlzp3WB5JWwvWVmL97UK/za9A3Icy42MrxDatqfsB1X5vwJNCe7hxWPOsZWu2zmQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CWVPphSs;
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2F031F000D9
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 10:06:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CWVPphSs
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A2F031F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=suse.com
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3c4c70879c0so25561041fa.1
        for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 02:06:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798452415; cv=none;
        d=google.com; s=arc-20260327;
        b=Uo2mW7cswX+PQtsAmcby9envLkYlgFMiu4riDxpnwxTk8WnGFy4PvlbLpEePi2tA8f
         A2eaHZzjaaNI4IVUu9KsnSadZEXQne3Ma71Rh7Uj9IW1Q0Pu37omwHMf1Nww8Xb54R9F
         5SzCX49WQpnCkXU+0LGNJTYOocicjSbR88UwQBbBawC+Eln4bo/pz4UZurhsXBExR2TG
         7v65IFhsmfYcX1PK/+wC2dvPyezeig5a6I7e1ufp1Xp27qriI60JM9dvZ50WDLwwG93d
         dKF/Q22L9otoOJgVWemHEST9P8LaWE8Hsn1vmFPvNsbmovLK0+gyXZThHYIB84Vso+Ju
         ktOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        fh=vX8waDX4B5YVyVVuVvaRC60UXne4RjjEb533F+RAP+Y=;
        b=BUw+509rEkNWvyCFyXt35cNGy8SbHcNbNYChEtGo0QzXRRQNZij8pNSRndnLDTlFfB
         JnI5vRKCAF2BeNSfjPZuNXJ1Lnz7//8w866Ir8lYAkdPn4bOpN56XuINuVLrYjl8MqE2
         zeCVMBCdh07+KMsu13qy4Uo8RUhzgvyOIwf5Xv92CKr4EnbAJARfV7fU57x7ttCG3P1t
         torwB+xc5YWSzD8yfA39cfOHwp+FXvo12IMXwuqsVdtfAglkYtQwNs7vS3WDCWjduUUI
         MxY+9Y1htIVgUMsx5A6yaKYRBvDRvXa0tnpHekDoZOs4AGtBfJcxWTGS5E2XZGs5/qDm
         XGhw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798452415; x=1799057215; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=CWVPphSs38GjpFO5Zk2OaWvGxtkg9wpYrtcK4S+yre3jO7BmAJdX2awavvFVlyk3mx
         8z9bfEUA0wrBk0kvwvjrW4PrufyMy3wu+quYOO8Q+1va2p/r2fLRRkoAuVKOsYTcnVi/
         SEzBad2dg1Xxq5nWskItJR/iQtAalQllG8cus6o3p0nSshUstlBoszwx8VjAnzVos3jG
         iihcQ2mAS67p5aWrbUPOsyN7wNJ1PyApvIgdOENRkhdxG8QFzNhim3OAviJv2kIrxopk
         63e7R8HWYS67m216eCSjRlo8Ae+wv1k+zrjdnKqQqutuYLjFIPco5pqZfbMH2ZSmhXpu
         TyKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452415; x=1799057215;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c1JH115Q4eAhVdGxJyzzM98RksB8+hOeBSGE0xJM7HQ=;
        b=BeK4mOnuF2om1YvtNbhG0tKr8TNMDcU5ccIZFWhwZqlHJmuyVo+GoBFHQVXl6wSCw0
         dLXLSSvQm6i2+qottFgyCakDCcQ6graICRSelG1ysg+xqwB2YqD/3dCLgr9IgrdUhw+B
         DwO+VDV+tJGBLw583ko72DX5fI4qtjXd81xZBBWqrSeE8JgVn4cRG+qSuNb2hzl5WEls
         kx/LNwd8RZ0mUmExo02CpKN8ChJl18wnwxAkS/w6UG27onatq2aBhocUhSszxSkJOZ6S
         CDLCwtNaeaCK7trp8lpwy/njkNaDD/zDD2SV+vX/AtMiGSv0Kk8JzJ5SMDWLdn5MjT6q
         g1aw==
X-Gm-Message-State: AB4q+uFF5+K6MMZmeysvvJqN3rJf8h9wEDra1qNMmZpIm5YS0lJ5A6Rn
	aANK5yD2i/uibmcgXtcq/+t/Sd/Cfun3d70ftQGYLlN1C9sVXdBRnMs4NwHysZKAcA64Za40mg0
	2UO9QQqq6JWhbRBIejJ5Hn8pyRIvai3074ASOqtT86gv1QJFQA5GiZjna9p6d
X-Gm-Gg: AZFdTZd7c6f5lHQF9I/MSXCeGO2QzBYWnqp5NSQTLGOo3xWZEhXYbkeH5SHAX/nyCm3
	D+qgDx8qjK15JpmlVrtNaD7oQLENbBqs733gy4VWQ+tkR+FIdYlnr7FwBiDW2dDyCw/NB5VCMe2
	mg8/MMt0RO20CaqmmgHdymlMfKoJwTycwIHd8/YOYeAV1/o21gItlr6/6RZdcRuA6itVQYz35Kw
	Q8VUjQejk1VpkP+cZUo4pk3kO3rEFkKSs2Jrw+ip5x8b2yfeLoLhJ4tChyzKg/V9ppAtBGUuVZf
	pkepsK7Od0acf91SMogQS9V2lpEb5+Z5jEUgYTBLlGaT9SFNTXe9oxdkCPf38RjKP0AWDf5NzxX
	lEnM/JhNWKw5zl0EDyn8ZveV7XxssASJnydn1nowSe3Pu4CuLp1nKdTbNnVRfQx8OPtQda/fpJ+
	eX1ZKgVg==
X-Received: by 2002:a05:651c:1987:b0:3c4:9307:e80c with SMTP id
 38308e7fff4ca-3c49307e93amr26667651fa.18.1798452414671; Mon, 28 Dec 2026
 02:06:54 -0800 (PST)
Received: from 722389167566 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:06:53 -0500
From: pietro.terrizzi@suse.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:06:53 -0500
X-Gm-Features: Aa3M54qYUjKBrMbjIV9NUmjJkO7QzGjPqrBl4Nil5DbWczp9_P4Djd1cEIHI8UE
Message-ID: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Subject: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org, 
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
linux-firmware-atheros from 20261124 to 20261224.

There is no wlan0 interface, and boot fails with an MHI timeout:
  mhi mhi0: Requested to power ON
  mhi mhi0: Power on setup success
  mhi mhi0: Wait for device to enter SBL or Mission mode
  ...
  ath11k_pci 0000:02:00.0: failed to power up mhi: -110
  ath11k_pci 0000:02:00.0: failed to start mhi: -110
  ath11k_pci 0000:02:00.0: failed to power up :-110
  ath11k_pci 0000:02:00.0: failed to create soc core: -110
  ath11k_pci 0000:02:00.0: probe with driver ath11k_pci failed with error -110

The failure occurs after about 20 seconds and is reproducible across cold boots.
A full power-off with the charger unplugged did not help.

Hardware:
  Machine: Lenovo ThinkPad P14s Gen 4
  Product: 21K6S0A00C
  BIOS: R2FET71W (1.51 )
  Wi-Fi: Qualcomm QCNFA765 Wireless Network Adapter (WCN6855 hw2.1)
  PCI: 02:00.0 Network controller [0280]: Qualcomm Technologies, Inc
QCNFA765 Wireless Network Adapter [17cb:1103] (rev 01)
  Subsystem: Lenovo Device [17aa:9309]
  Driver: ath11k_pci

Affected package/firmware:
  linux-firmware-atheros 1:20261224-2
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  3557a7dd8bc800dd844f06d7b24e31c091d9d7ea0e3bb96161adf0862a755de3

Working package/firmware:
  linux-firmware-atheros 1:20261124-1
  amss.bin version WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41
  sha256 of decompressed WCN6855/hw2.0/amss.bin:
  e12b23ddc4b8d2d2a10a651a5d6fdcd00f60fcae884d2cf5dad17627211fcdfd

With 20261124-1, the same machine boots normally and reports:
  chip_id 0x12 chip_family 0xb board_id 0xff soc_id 0x400c1211
  fw_version 0x11088c35 fw_build_timestamp 2024-04-17 08:34
  fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

The only relevant firmware change between the two packages is
ath11k/WCN6855/hw2.0/amss.bin (used by hw2.1 through the amss.bin
symlink). board-2.bin and m3.bin for WCN6855 are identical.

I compared the two AMSS builds:
- 3.6510.41 is eval_v2_TOQ/HASTINGSPRIME_V2/QURT 03.01.27.06.00.00.08
- 3.6510.45 is eval_v1_TOQ/HASTINGSPRIME/QURT 03.01.27.06.00.00.03.

The regression is not kernel-specific: I reproduced the same -110
failure with linux-cachyos 7.4.0-6 and with kernel 6.18.69.
Downgrading only linux-firmware-atheros to 1:20261124-1 immediately
restores Wi-Fi.

I found similar reports from other ThinkPad models with the same
QCNFA765 17cb:1103 / subsystem 17aa:9309:
-  https://lore.kernel.org/ath11k/5dB86jzHVaQqwIvjc09ZUpVcHfGi-VhnA3-BG9aVipSRjds4HXSgKpXZmQFj2cgkay70XfH8QHRcna6HSrtUjPfMCdjYQjlp-m46RGIP5VA=@proton.me/
- https://lore.kernel.org/ath11k/my4n94fg.4a2d8c5e-9d2c-4544-ab3b-13b317964966@seagle.sh/

This appears to be a regression from commit
d2f64dafe28f275d763e086463968ca9ee4b05c7 ("ath11k: WCN6855 hw2.0:
update to WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.45"),
which updated the generic hw2.0 firmware to 3.6510.45.

Workaround: keep linux-firmware-atheros pinned to 1:20261124-1.

Happy to test a candidate firmware if it helps.

Thanks,
Pietro
--
Pietro Terrizzi
Platform Engineer

Contact me:
pietro.terrizzi@suse.com
+34 678 18 27 77

SUSE
www.suse.com
