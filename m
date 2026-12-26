Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD36606A322
	for <linux-firmware@archiver.kernel.org>; Sat, 26 Dec 2026 23:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=umass.edu header.i=@umass.edu header.a=rsa-sha256 header.s=google header.b=NlxGWFS8
Received: by smtp.kernel.org (Postfix)
	id 7641D1F000DA; Sat, 26 Dec 2026 23:03:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798326199;
	b=mfbK6rwcBFGinScD/3wAgjTFPbXcXBSbXVwpBLKUOZUrkXSgYjrQiUvfbJMpqYFI2W21
	 tc5I8jsEO4zPzcRysaWeXHzZfMTH7aVZ4B6FYFZ+GTJNWe2AKptxznLe2GNYFZbWBdNKM
	 j+gZDEjvGqjVxVOliSH58mRf+AMpTIKVKcdpfZayRbakWJuCxqKNOwIeGcsC3JBDZr+G7
	 OEpTbYM4GzzGmHd/ksqdSdZMA7MBp1JPySWBhURkD7BgjBqPSu8T+9ToQ2qzx71nmCZel
	 nEFlcvlG6sGUDFArSlwGnISKf+ZdSoqtfrHixjvtM+owiVpk/z0NQbgs8sQkW4YCwOw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798326199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
	b=Vxtsh5hNtTZXPilQkK8DzbN53lCXhfs+LKPZpVcsLoOdDDtyxaW1dxyz585JHqMXLqP2
	 OQAXcqw+i/snOGArni0Q1xPH1ST6as3TI3NGCU1ffef5OlcNCdDWoxKzuTUCqHEB6AG0o
	 M0NvtW9rgB2AvwpTOOMH2LsKDXRWc7DPgbTKbgjvYNdtXfsGT2ykZ1XNjuebBaT+hR/ph
	 TGIyPzym5PY4LLKgAqOkBR9fBKipujmOWa+C4vighwlmppK5SYGVZrw2zOwi7TrD8XTED
	 qHab4OOt7PHapp+BjwPGyrhPl/Jtp6KhyT2kgXuxyFUgvYm/X+koGS4gZXe9wzJVrag==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=umass.edu header.i=@umass.edu header.a=rsa-sha256 header.s=google header.b=NlxGWFS8;
	dmarc=pass header.from=umass.edu;
	spf=pass smtp.mailfrom=umass.edu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B5F11F000D9
	for <linux-firmware@kernel.org>; Sat, 26 Dec 2026 23:03:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=umass.edu header.i=@umass.edu header.a=rsa-sha256 header.s=google header.b=NlxGWFS8
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 2B5F11F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=umass.edu
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=umass.edu
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso2804089b3a.0
        for <linux-firmware@kernel.org>; Sat, 26 Dec 2026 15:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798326197; cv=none;
        d=google.com; s=arc-20260327;
        b=TV9DJJ8e+0qp5MJIIv7Ogw7ebCFmRR4aXW/KNGhWOqNfyy6q+ago8DcwDsDuL+tnxz
         yov5spBl49nvt50T2qaLgIml/tRemcFWY4uNbOVyLLkN8muhjQ4aPan0vS7JrVFqatxJ
         L7jt7PZH8IghbsU7XEbAkBIT2bwttidBav4lguCFaGKZFTC5qWGLLNWm8jHUcZK5N1HB
         bEvOXEu7JyJO3AchXg7e+Jqvw7DHrf8VFb+0NY8s7VKsxaVKsmooBhWmj2JBF1UtRuBZ
         lMapSjISPSxrvHgr63Qj6WZk7mxcX1qD0SiAHXyWdHJOGjYq5UNnAhsIODVMvLYEduC5
         mRRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        fh=lcCaJreo387AnLuPH+oDs2hJ8FtTs2XrjpRQ6XoOPW0=;
        b=YpQ6lZZRhu7AMs2HoGyEgazNACNvA7l9cF5GIwkgBcxlW914E67AyR9FwewwfmY4LJ
         f0Y/NaRLwvyu2S5Hp95veEl2I0r87ipW1d3qstwaTQmEGXqvvBGF5OZksxxJrvC95A1K
         uceecgTf8IyT8pWpeoigP5rPZEnGwRapoAnrklTMfNf70HFrYqePl6RfQnZ4P4iAku8L
         aFLjpjKT1wj3o1q2T6P3j8uV8238G1d79m3eTr0IREn4nJMzde7heTrcDUwx93nDvnkW
         4KszkoJVGVuEVfJ1ht9aNHCBUpiMFLrUC+5BHYFu96atzp3y/aVNQSfVbhciabb38K3C
         BFYA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=umass.edu; s=google; t=1798326197; x=1798930997; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        b=NlxGWFS8HX28cK6ZxGXeoYV+8kj/uWrrP67DkkxJCnHkV8KzvpqvM0CS5deuDcU69y
         /xO+u0hTV2Td7leE5MBxtGd+R/wrQXeDenAbHYPNlRiTlW/+quSJFPnBntesLHM2foLR
         uFgy2wWFKgi9ilpRz4Ot0dCpWcwpgxXHP3WkM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326197; x=1798930997;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OO2DAGDEH01+rU2OPglytVsm0urVhkz8m0l/lR80le8=;
        b=PGRkMbYMKBeKbK9x9KpVdmFEhz6Yiei02GoNRZZjB8EgTXlKUhFaI398kmbTqD5bHK
         KzITlIwrHP6cExqywRHOYmwEeszG6iFsx0OkaAQT+aVtdWxqFHd4j+kgj3cYhXX4at2Q
         3O3milv4wcwCCwPe8QszO4vL+rEy9vCFPMEY57Aq492+f2Iu1hdJ/JmwByhdigBDtuBk
         PClGIhXZO9f+Tqtscmj9eJtp0Msf91/8fYRmR5T+1FJBvks3wA7kalSjlOde19PaBf/H
         883KRMS9nSfOdaTP1LaFKXliOMazBemg5IZptFqv5nhPqelpXN/fU5zRgz1+dB8KMdLQ
         GSgA==
X-Forwarded-Encrypted: i=1; AL+hErE1QpkJA+AVz/Afcbi5ukkRMF1xdslcBb/CH6JQL3d622fpkRH+lJAySZ7r1JQbXcZ/zbbDzJ8Ekj1nya+NIg==@kernel.org
X-Gm-Message-State: AB4q+uEp4V/rLvd93dSZdF0OoOJKrcVWLxnQ6YG04MaVET/wNqM7nI5n
	1owfgEgGMDJSA5bvwAGv06viLZXMDXb0ETmWA+iIwLWnRf0WYQGdrTEI/K3baRcSdbUMF2kuYbI
	+LBkvlrL8ygoXuk8VftPl8I0I8o2VL/yHMEefxv//iG6sg3Gg6mMIEbA=
X-Gm-Gg: AZFdTZcZhR0T1OOSmMIaSexUpUJNlStuZ/78bRwI7nRCg1KYRU87+Su6rYbYYMo/jl9
	pu4UzvTZTNqjaO029GnnBHSK3sDMEx3GZDLiCe+gJUBWSeIjU+F6GnvTw/QEtBsq/OX4Sesc4hy
	j4R/xUXVWvfSUKWXqRXOmfVqm4BCgQPWlY5DL423kA+bgK0L2zf+V4TlVvyMDJAId2zKP3H0HFJ
	6eJq6Ml6g3uAqvUNZlCxfCqm/OAPY7ce4LHyvJOhvudTaaOwaVn6Il3Xb2aKl4qxVfcXRnoeKay
	rA3VAOTVSRKD64utbHi/da2pee8jDwF582ieQ/kYNS8b7V+7FM7yqXAGj+3iHkpv/gWdU2UjFZp
	h6Z86vhQhDtik4EuSKy+BeopoUPSYPMxsr0xQPG9UJGBCsY9HZzBLxO2udjNxZSx4RXYhmyI0A9
	O2P5rrIztwZwPHBCgoq4O57JN/CCi3
X-Received: by 2002:a05:6a00:9514:b0:8e3:f90a:7b86 with SMTP id
 d2e1a72fcca58-8f274dca52bmr11449724b3a.24.1798326197338; Sat, 26 Dec 2026
 15:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jared Cole <jaredcole@umass.edu>
Date: Sat, 26 Dec 2026 18:03:05 -0500
X-Gm-Features: Aa3M54rVesiCwQbRvZjsC6U-u2zJTLjvOdHrgbCVNFnVVImVbetDhb0yBG2c7P0
Message-ID: <CALMx9ERmFu_PBpt3=NGc5nGK_DixYWZZN=cG3zV4ctfeAXYY5A@mail.gmail.com>
Subject: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow
 downloads with linux-firmware 20261224
To: jb.tsai@mediatek.com
Cc: linux-wireless@vger.kernel.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi JB and maintainers,

After an Arch Linux update, my MT7925 repeatedly failed to connect to
my home Wi-Fi with automatic band selection. Forcing 2.4 GHz let me
connect, but I got about 2 Mbps down and 14 Mbps up. Downgrading only
linux-firmware-mediatek from 20261224-1 to 20261124-1 and rebooting
restored normal operation on the same kernel.

Hardware and software

  MediaTek MT7925 (RZ717), PCI ID 14c3:0717, driver mt7925e
  ASRock B850M Steel Legend WiFi, BIOS 4.43
  Arch Linux, kernel 7.3.11-arch1-2, NetworkManager
  Home network on an Xfinity gateway

The original system update also changed the kernel and wpa_supplicant.
I kept both at their updated versions for the firmware rollback.

With 20261224-1, the kernel logged these mt7925e build times:

  HW/SW Version: 0x8a108a10, Build Time: 20261126112940a
  WM Firmware Version: ____000000, Build Time: 20261126113102

These match linux-firmware commit
15110556531baf9ce28f4f187a4d29d0c3dfa081
("linux-firmware: update firmware for MT7925 WiFi device").

On 2.4 GHz, iw reported about 206 Mbps RX and 138 Mbps TX despite
the low download throughput. I saw successful association and no
obvious firmware load errors in the kernel log for that connection.

After the rollback I verified that the older firmware loaded, removed
the 2.4 GHz restriction and got close to 500 Mbps down. These are
Internet speed tests with different band settings. I did not record
the band used for the 500 Mbps result or repeat the upgrade.

I also tightened a loose antenna retaining nut during troubleshooting.
The poor performance persisted before the firmware rollback.

Is this a known issue with these builds? Would a comparison on a
specific band or additional mt7925e logs help narrow it down?

Thanks,
Jared
