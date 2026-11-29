Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5317C606A32A
	for <linux-firmware@archiver.kernel.org>; Sun, 29 Nov 2026 18:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hq8zn6yY
Received: by smtp.kernel.org (Postfix)
	id 4D8C41F00896; Sun, 29 Nov 2026 18:49:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795978162;
	b=Zasyj62jD71TsUIrk2rAfSrWyMI0wOlxqyobTga/UFJv1356FACfbH6t4vAYsPq0y/ng
	 44tJsZbnQhCfgPcHqdtPhroAHXBNqO/syAMOlL40xXsWdOfr+UfY7RWAWGguvsmkN2eQ1
	 kBsobHNJcCipdeUKi4KwNY9l7MtpBkQ3vXGpIZzf49YVFJ7tKwj2MQ75AQpDhFYKwcZ1k
	 Xc8tE870wq1ZgHipzu5XqsFmM5O1aQsXCipOG2HO5pcVYLzP9iXpCHFIAL5oYsA2fWfEI
	 x7adhJKorhPCN+ewNitYEEj1NNTpAIO8zp7X4K9TDtA4oxCjOnbeuRu754FYk3p0qkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978162;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OXV7WJ6aTYju6Bzv4+jT18e/LiUOiLe63Y3uYPHrS98=;
	b=LhhyLBzkQU0lTKFtYjIaFLBA0EDZaKhdhsuEKhj9L1ge76kZWDtrjJMnH/ed9YaX2opP
	 U9ZybkSAFy9ymbLEneRG0dzJOWEfAULRpkeKGatb8EG1/lyshwRZsH9XBZYBqmZKuUe7O
	 mz6Ku9V15s32F0L53mfwnDCYotkci59JmNxqdZciHZCXM3YS1MgyfTwZk4811MN/qeN4U
	 g/DGRJ9PLArUPe7rrhHgigJOyX/wBSnjGDWdjMnCgg7yJej8DnS46zDdA3RjbqsWszeLr
	 CLTK2ecjqAVYgPriLEDh9nel8ugsZlXMwJqFc86qt4B3JbeIreo8AIBRaoJlC0SVLOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hq8zn6yY;
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CF321F000C1
	for <linux-firmware@kernel.org>; Sun, 29 Nov 2026 18:49:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hq8zn6yY
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4CF321F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795978154; x=1796237354;
	bh=OXV7WJ6aTYju6Bzv4+jT18e/LiUOiLe63Y3uYPHrS98=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=hq8zn6yYewk1aztynRHXTL+tW5NfOPW+cZJJjLixvgjXQrs5SNVUmNkQx7KUipnH+
	 YAQwRn5DFzZ1LHj8PH7jHE/SyXCPEeYPcvwpD3GPzLCsvqlAbT70xhj0bHexFbR3wB
	 3PxPQCFHOzjNRWAa5x10Y88AGA2gx+2cEwbqBLbShU5Xt/UBKx7kyyp9P0DwkaFvkf
	 ZkORpKaKdC1JDJeiSeOIZ+Zp/8dqqaCe8mzYfcs1uSnJ0ls3UW9lR+k9uiUztptBcO
	 a1QQiomiiFNEkzPMbdJgvsVwb0IETs/vilb6h/OqsAjIOnsgJj1rIAkRtrtb69B2yv
	 De2RW3VZLzwGA==
Date: Sun, 29 Nov 2026 18:49:09 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Kjell <thewizardofmagicalcolors@proton.me>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>, "linux-firmware@kernel.org" <linux-firmware@kernel.org>
Subject: rtw89: RTL8852CE firmware crash loop after linux-firmware 20261124 (fw PC = 0x20150b6a)
Message-ID: <mWlUIGwzmjJrwQ283sGe75RpV_ecPn8t0wIWF4xRKnO2qQmQQQwH0sb2XVjBbcMpqGvYEhUImFvFoModvnUKRmdr4Q5Dget7lKhfZ6gS9Y4=@proton.me>
Feedback-ID: 175153768:user:proton
X-Pm-Message-ID: e90eee643e4215671858904948e5d8951561f826
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hardware: Lenovo Yoga Slim 6 14APU8 (82X3), Realtek RTL8852CE (10ec:c852)
Kernel: 7.3.6.arch1-1
linux-firmware: 20261124-1 (regression from 20261019-1)
Driver: rtw89_8852ce

Symptoms: with the firmware shipped in linux-firmware 20261124-1, the card =
enters a crash loop whenever it transitions out of low-power state.=20
Traffic drops in multi-second bursts. dmesg repeats:

  [ERR]fw PC =3D 0x20150b6a
  FW EPC/RA =3D 0x20148bb2
  SER catches error: 0x4000
  firmware failed to ack for leaving ps mode
  c2h reg timeout
  rtw89: failed to leave lps state

The same signature is reported by multiple users on the Arch forums:
https://bbs.archlinux.org/viewtopic.php?pid=3D2315161

Workaround: booting with rtw89_core.disable_ps_mode=3DY (or
"iw dev wlan0 set power_save off") stops the crashes entirely and
restores stable connectivity. Users who downgrade to linux-firmware
20261019 also report the card works again.

I have full dmesg logs and packet-capture timing data available on
request.
