Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA7606A32F
	for <linux-firmware@archiver.kernel.org>; Fri,  4 Dec 2026 07:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=EHKEkPx9
Received: by smtp.kernel.org (Postfix)
	id 64E551F0093B; Fri,  4 Dec 2026 07:42:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796370122;
	b=EJsxlGfILezEUReS8xv0xxWV6l6YinlUzXHZjUdKg+Lh5zm+31YKHb3sKqbUbhHX3Zm9
	 H8eaMH08Bg3WNO77Dk3rWHYVEAdpfXB6S+yBTnZs7TBgS5Syj9cK0T6k1q/tud7g42iJE
	 b3vM1saFdOmPiax1i2KoUrB3ssE4mkKwUKi2/6+Y3r6NeZ5ozBZUIm1E5iGLK1yXvTMD8
	 ApLzHyY56V4FJ9LwZukfur2xstpAY6PH+9ge9ITNTj2ZdGir6Wftvg7s5jO3RzMZyIjYv
	 msiFjlG86GBTyAIGlvqHYL8G1e7iHYvU96g3gVTa5vYrJbAGwComWxXUlnYbobeeIjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796370122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=LkXvJHMQTJU/5/DhvBrf1oLUcVKCCUVTPQzjJp7s9zM=;
	b=R60i6HTnahBvnRQpDl0mbeC0mIBZ6YCgmEbh1AUQ6FcW73yHSa7zh0a8XWo5yobsbHxc
	 wB+j61TA3OOw9f1tFRqp1SLVA82dju4y0zyrSoVXwrrAUVQ0fawL7PggQLQIoIfeT5ezS
	 HiKV/IF9R0sEapMYnCvAyyIC3QSU4F0MjDg1+llpvAwYDjZl0m7RHQq82dY3Q8FjKLh5O
	 s6YfJrqUCJWYFMoB6pytavYV9w1dEW6D04x/UxEZl5aF9a5pJyEpEEqfV+yYm9pzGkWOm
	 BgWpxt7V1d2Qgf1GpMz+cFfhy4JHptIpxxLVPtGKmOAWUvvlpR58f5LJODi/Fz5RcRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=EHKEkPx9;
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFC961F000CE;
	Fri,  4 Dec 2026 07:41:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=EHKEkPx9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org DFC961F000CE
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jgk320V8Zz8Q4B;
	Fri,  4 Dec 2026 08:41:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796370110;
	bh=7AaTDVBelfUoNfW8dfpd0C8G5mbBt7TkMrYAfD7FLNo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=EHKEkPx9glRoFQmOeEE528oX02tY1IWbt5i+wm2dtj8YESqf6Th+DsD3IsTvNyAym
	 2NzJvbIcxI0JaNITA1S0+n8emWxlTOerX/dR+fw+jQhCWy2aobZSe5IDheCwyNSjpZ
	 YUzOlXoivZMwdasS8AojCYKy4eRNH0n1WDCrODj6GHzgx8r9GclHOtG4ILeLEqUF/D
	 olCOMr+MTTx19OObM4jnKPZbjIBVfNdiJhRWdCgxB17s7uJDJ8w/Kn1EaNPXZE3xID
	 o7S+HO1/iCDThtQ3n0F6ucOUHSWzC3m0/84hysPRwEkfXE4uiMqtAkg2BGngaNRefV
	 hcsm2urvNHjqA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jgk2g3jY8z4ysc;
	Fri,  4 Dec 2026 08:41:31 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jgk2f0JNmz8sZw;
	Fri,  4 Dec 2026 08:41:29 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 1E7335FBAF;
	Fri,  4 Dec 2026 08:41:29 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
Date: Fri, 4 Dec 2026 08:40:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
 linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>,
 Cristian Pacheco <cristianpacheco@fastmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Cristian <cristianpacheco@protonmail.com>,
 "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>
References: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
 <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179637008969.850322.8340977726082242921@mxe9fb.netcup.net>
X-NC-CID: k6RPopgxs0n5frzSw9QlBrM2fce1Qmbm8CgZRQVT1vstMa26D7M=
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 21:46, Cristian Pacheco wrote:
> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
> 
> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>> Thx for the report. In case there is no reply here soon, please report
>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>> for a revert while describing the problem, as this from what I should
>> not happen, as explained in
>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
> 
> Thanks, Thorsten. Issues appear to be disabled on that project: there
> is no Issues entry, and /-/issues/new returns 404 even when logged in.
Ohh, that must have changed recently, as I think the path I outlined
worked a few months ago for two other reverts (or I'm confused). Anyway,
no problem, in that case lets get Mario into the loop:

Mario did some of the most recent commits, can tell us what the right
approach is, or maybe even directly take care of the revert.

Ciao, Thorsten

> Two updates:
> 
> 1. Culprit commit in linux-firmware
> 
>    Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>    WiFi device"), versions 20260813113015a / 20260813113118, in tag
>    20261019.
> 
>    First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>    WiFi device"), versions 20261016232915a / 20261016233029, first
>    shipped in tag 20261124.
> 
>    The versions match exactly what the driver logs in the good and bad
>    cases.
> 
> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>    20261126113102, merged 2026-12-01, not tagged yet) is still broken.
> 
>    Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/updates
>    (the driver logged Build Time 20261126112940a / 20261126113102):
> 
>    6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>      tx packets 33 / tx retries 196 / tx failed 14
>      tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2 NSS 1)
>      no DHCP lease
>    5 GHz, 5785 MHz, signal -31 dBm:
>      tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>      tx packets 27 / tx retries 85 / tx failed 0
> 
>    The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>    still unusable.
> 
>    For comparison, same kernel and AP with 3c11e660:
>      6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12 retries / 0 failed
> 
> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
> linux-firmware until a firmware that works with current mainline is
> available? Alternatively, let me know if there is a driver change for
> 7.3.x that the new firmware needs. I am happy to test patches or new
> firmware builds.
> 
> Thanks,
> Cristian Pacheco
> 
> 
> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>> On 12/1/26 04:09, Cristian wrote:>
>>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>> completes the 4-way handshake but never gets an IP (almost every TX frame
>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>> heavy retries. Downgrading only the firmware fixes it on the same
>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>
>> Thx for the report. In case there is no reply here soon, please report
>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>> for a revert while  describing the problem, as this from what I should
>> not happen, as explained in
>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>
>> Ciao, Thorsten
>>> Hardware / software
>>> -------------------
>>>   Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>>>   Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>              [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>   Driver:    mt7925e
>>>   Distro:    Arch Linux
>>>   Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>   Regdomain: MX (6 GHz LPI, 12 dBm)
>>>   AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>>>              WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>              (WiFi 6E and WiFi 7) work fine on the same APs.
>>>
>>> Firmware versions (as reported by the driver)
>>> ---------------------------------------------
>>>   linux-firmware 20261019 (good):
>>>     HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>     WM Firmware Version: ____000000, Build Time: 20260813113118
>>>   linux-firmware 20261124 (bad):
>>>     HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>     WM Firmware Version: ____000000, Build Time: 20261016233029
>>>
>>>   Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>          mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>
>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>> -----------------------------------------------------------
>>>   kernel           firmware   result
>>>   7.3.5-arch1-1    20261019   OK
>>>   7.3.5-arch1-1    20261124   BROKEN
>>>   7.3.6-arch1-2    20261019   OK
>>>   7.3.6-arch1-2    20261124   BROKEN
>>>   6.18.65 (LTS)    20261124   OK
>>>
>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>   signal: -44 dBm
>>>   tx packets: 21   tx retries: 210   tx failed: 15
>>>   tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>   NetworkManager stuck in "getting IP configuration".
>>>   Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>   zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>
>>> Broken case, 5 GHz (control, 5785 MHz):
>>>   Association and DHCP succeed, but TX is degraded:
>>>   7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>          rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>          tx packets 53 / tx retries 305 / tx failed 7
>>>   7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>          tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>
>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>   tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>   tx failed: 0, ping to gateway 0% loss, ~3 ms
>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>   tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>   tx packets 45 / tx retries 29 / tx failed 0
>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>   tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>
>>> Since the receive side works and only TX is affected, and since the
>>> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
>>> this looks like an incompatibility between the 20261124 firmware and the
>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>>>
>>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>>> packet captures are available on request.
>>>
>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>
>>> Thanks,
>>> Cristian Pacheco

