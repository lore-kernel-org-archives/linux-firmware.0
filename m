Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407FF606A323
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 10:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jDXt58LM
Received: by smtp.kernel.org (Postfix)
	id 2A5C91F00896; Wed,  2 Dec 2026 10:35:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796207716;
	b=TVWQ7m3A3XCXXOYUu+qON6Rvg5EkGbb1y0aVerDULb7DZRn8ouX1jD2Djy3TszprSGHZ
	 4yIjQFCoFvYSb4hDzs9hISE9kPsLYYSHhuD8EmwM3HfiN1DoW+Tjo473cyBk0eRqONJr7
	 1AIk9BPYA3fqYhJt9fLbMS7W1GgQ/MFCl1T583aB70kHk63dfGINDx79XlWgsOzncDr1Y
	 5+SjW5oZjqTC3qoAh06KigtyzginSdPeVCvgw7Pf+ipPwDymxtp6+uEhV5nlJ0r0Z384L
	 ZeWtKgATsHp6ayyb4yGWdApPT+P0sH9BrqDMQh0UA6HED09GL2ahLEhymN47iQfSxnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=hKVYPb7VKgFBKhqjikv9I8k1SBZ0DSN8FD6JIJR4t3g=;
	b=o4eK6Q7Uny5S9FuqPmc5Vka+uKwoy5AEX2ZpJrGbhTRKzEx/UWqr4trZoLoXwokgV5PU
	 +UNSnBmrMnoKmyhcLoukxT/2121IGRQj7t9tqbJc6WXalbYWZx/ZZHBSgfRviv5prrtkO
	 8mcHWjhw7VxPBZg/x1mXU4iPobi7U5ESknzP+ZX8hYOTVa1xzENoio2jzXd4RZGeErdlK
	 3K35SgjpFLRiq9IRNBQxIu1teSSWaf+fIkIqOMGykhzU83qg2FDJ1jvNC6mgIdpm2bOOa
	 GQUUM8fNRwDcQvSZOk8ZpvfV1q/cQ/y+yHjietwCtOuqqei8z4LlOeBzZxi2YgAT9PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jDXt58LM;
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79D491F00897;
	Wed,  2 Dec 2026 10:35:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jDXt58LM
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 79D491F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jfYzf4zdrz6L4Y;
	Wed,  2 Dec 2026 11:34:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796207694;
	bh=E39+9HGTyQCdqmNjJI+imnGib+p1wrVhw+CJWWOEpII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jDXt58LM716tYDzE958wdoj15i7+564EZE2Znbro617095VNoitj+AT/kA/MN+6c4
	 JK/emUjS4eXiuRWRmEUe7R3emrBGQShRIwbPJweXTJ87sVJODZbwqgjTiJkxRj8YZR
	 I6iFx7gZXzaT+CL5uw1aKKddhTr2Ju4M0SwdJOpd/Iorvjftgd1onuCS9ISnDkJt/x
	 qjghUv4edW1ZyPVdkEAFrJhJvKmafkZ1jL22OrwIBl9jY5q5T6BxFI8WaFncVJd5Qp
	 SnjDAp0xCJtc7IHmGKsOxnf6+libiJkQddaM8pSbFKZaXw5FrD33iqF98/b8vwhprT
	 jwi+8vATQO8mg==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jfYzf4C2qz4xpj;
	Wed,  2 Dec 2026 11:34:54 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.898
X-Spam-Level: 
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jfYzb1xtdz8vLJ;
	Wed,  2 Dec 2026 11:34:51 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 3F1045F9D2;
	Wed,  2 Dec 2026 11:34:33 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
Date: Wed, 2 Dec 2026 11:34:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
 linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
To: Cristian <cristianpacheco@protonmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>,
 "cristianpacheco@fastmail.com" <cristianpacheco@fastmail.com>
References: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179620767375.838540.13207874751641022316@mxe9fb.netcup.net>
X-NC-CID: zkSrVe02pJr0vz0m+P77ZKKg+RKjVUESr/G4JKQfKyiAMDO6grk=
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 04:09, Cristian wrote:>
> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
> MT7925 can no longer transmit reliably: on 6 GHz it associates and
> completes the 4-way handshake but never gets an IP (almost every TX frame
> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
> heavy retries. Downgrading only the firmware fixes it on the same
> kernels. The same new firmware works fine with the 6.18 LTS driver.

Thx for the report. In case there is no reply here soon, please report
and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
for a revert while  describing the problem, as this from what I should
not happen, as explained in
Documentation/driver-api/firmware/firmware-usage-guidelines.rst.

Ciao, Thorsten
> Hardware / software
> -------------------
>   Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>   Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>              [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>   Driver:    mt7925e
>   Distro:    Arch Linux
>   Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>   Regdomain: MX (6 GHz LPI, 12 dBm)
>   AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>              WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>              (WiFi 6E and WiFi 7) work fine on the same APs.
> 
> Firmware versions (as reported by the driver)
> ---------------------------------------------
>   linux-firmware 20261019 (good):
>     HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>     WM Firmware Version: ____000000, Build Time: 20260813113118
>   linux-firmware 20261124 (bad):
>     HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>     WM Firmware Version: ____000000, Build Time: 20261016233029
> 
>   Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>          mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
> 
> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
> -----------------------------------------------------------
>   kernel           firmware   result
>   7.3.5-arch1-1    20261019   OK
>   7.3.5-arch1-1    20261124   BROKEN
>   7.3.6-arch1-2    20261019   OK
>   7.3.6-arch1-2    20261124   BROKEN
>   6.18.65 (LTS)    20261124   OK
> 
> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>   signal: -44 dBm
>   tx packets: 21   tx retries: 210   tx failed: 15
>   tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>   NetworkManager stuck in "getting IP configuration".
>   Packet capture on wlan0: DHCP Discover/Request frames are sent,
>   zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
> 
> Broken case, 5 GHz (control, 5785 MHz):
>   Association and DHCP succeed, but TX is degraded:
>   7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>          rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>          tx packets 53 / tx retries 305 / tx failed 7
>   7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>          tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
> 
> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>   tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>   tx failed: 0, ping to gateway 0% loss, ~3 ms
> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>   tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>   tx packets 45 / tx retries 29 / tx failed 0
> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>   tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
> 
> Since the receive side works and only TX is affected, and since the
> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
> this looks like an incompatibility between the 20261124 firmware and the
> mt7925 driver in recent mainline (possibly TX power / rate control,
> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
> 
> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
> packet captures are available on request.
> 
> #regzbot introduced: linux-firmware 20261019..20261124
> 
> Thanks,
> Cristian Pacheco

