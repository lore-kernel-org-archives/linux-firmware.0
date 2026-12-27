Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B880606A31A
	for <linux-firmware@archiver.kernel.org>; Sun, 27 Dec 2026 10:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkaVr69c
Received: by smtp.kernel.org (Postfix)
	id 02A4A1F000DA; Sun, 27 Dec 2026 10:37:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798367858;
	b=yXdyMVg1SngLRaM1PYyc4Fhuj7hkqcY+n8Jiv1wam88gj+WCKhZgG3zYLzvANyaltGAe
	 OqwJzdc6RryMtHhKgRd/nXTOFs25yyjaEMlqQEKa5JTo6ctU+oBeQS7KENbZBDb3DtB3J
	 U78qZMLHvoY1FBIj+4ZkMlREExnuSSe9PXoQ+EYNx0Ptq10XkVTgWFPfYUpniXW8Sxql7
	 6rM9B5qiao3hZDkaNTDP2I11CtxeJpnt5AuIBbz14Kt3BRw2I4iDRfRftiZiIMxRcz4zH
	 reaV2hZtggH77czSQLZr4N3ggkVLPwKZ5mr3c3xVL0cnfOJxHKkr5K2wOMykiHuflSg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798367858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=u8+x5bEbg2ahalLV15JKMPOv8AhIzUHe0EzY5LSund4=;
	b=Pw6cDGGLun6LEGgFkAdghIisLb/9AxUySsaPrZMNAOGqB1esbfAICv0I7L575xLLUUPK
	 zP/jWJRLicEHcj0vup7SZKprQgDirfYzrxTPEtOIIDZsSrGSjGi1+mm7MS7jIBdBv3C+k
	 EzvIV8nL/yno+A7wCRjkDAkSRmF0LhcFub7skW5gChsmyeiOccsIkVHnB8K7Fb2MTbyxK
	 nNlMU+Zb+4d4ANwUHtiYyn5y3IUNn0BeyU7T2TNqhA9tk8DBJ/AgqJotp26ScpV+JUVy7
	 Yiff3t2uGrqHAzV/6lTShzzENHLXlGt0cGNF9tjd6JvUkSR9ZDQ4q+a4pBrnpvn2Ukw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkaVr69c;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F05E1F000D9
	for <linux-firmware@kernel.org>; Sun, 27 Dec 2026 10:37:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkaVr69c
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6F05E1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68254bbaa18so303333d50.1
        for <linux-firmware@kernel.org>; Sun, 27 Dec 2026 02:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798367857; cv=none;
        d=google.com; s=arc-20260327;
        b=AnBB4pLh/xzKaGWDq/3dPCxgELqJopEmJ1IViCBGbNB0hntAv6zLIWx/FABFAgl9Ic
         WrPy8ShMBZUnTm7k9gvjPDtu8oO210rWWuWqWrUeJbVZeQqXoeE2dR7gwh92L8qSS5RF
         CBgd2VWsg/Knro77MS/htrPj5x8M/Xlf3xqbk7bR9A0m3zNMMGxrNUNIaEr6KBRfDeXj
         e9PxTBZk8OXeninrcrH04X7ebzdG2eHYVVvj2mNpCWq8BDzdbRGfUBr/dPhxADabqVw6
         SjT8iBXtklsd8461xyBT5RMTDKm9yU4KgwGksR7P+O5brANm7dtl5UMBe+hlw9uvKIno
         Sgew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=u8+x5bEbg2ahalLV15JKMPOv8AhIzUHe0EzY5LSund4=;
        fh=lIPNGc5msBVVt99AimXAMToUUitBB4GIRX9GVPjryjo=;
        b=AJ6jY+cRrVydwUfPmI5v6gjxJzrrqoGr8Huxz1WElBxw36LyY2XrmiYzYE2Tf833QV
         ZuO5Aj9ancNZkfuDtevtowJI9Vxkhhe+gXTiDkfHRbuy65o+UfcLF17e1joQ5lRmo7bC
         8ZmlupdksUgKnlXKtoPCxwmGkhYYaGtKeQ8dSlncKekKkTCkTwYQ62SHmznZXCIQypSn
         E/cuIOFOKy4gNnHYAzv3zKen3OCtIXTNfCiSzAWv76npzibvN9v0EloS+X6V/9gytrxe
         +WCQ2uzgv1iKpjIUV0tTJIwcbXI9zLbsev1XNZy6BxKMhUj9ajzVa1rpANfNsBg/np74
         vy/Q==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367857; x=1798972657; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u8+x5bEbg2ahalLV15JKMPOv8AhIzUHe0EzY5LSund4=;
        b=EkaVr69ccFDOIopqfxRJP61lqT8w3Ph6ZS6OPu6uHJqYAoBIN3+Y1Dc4aZzrhO5req
         sQFVgBE18XKZW42BRQf3cxIQjVUUpxLcfgcKAc84/9/Qk25tuFPD0a5KZL+e6NXnLj46
         IjDVYRzJAJtcX0EXXO2pymiPReF2oYhfIDi8pmknXm/Bh/FURpoE0fPmX3AEcvNzZVRB
         ZfDeMgJa6Z9irLwrYG1j3y1c+ya+rcUxREh4sd6LaNbbgBwKrZcyGXL2ko5qNPYaEEg3
         /XJphPrnk0VqiJzXVz8I2SOimF+DJ/19I+SL7xVTxSLIyC0QHy5tisK2sWELnPfsQidr
         tZgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367857; x=1798972657;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u8+x5bEbg2ahalLV15JKMPOv8AhIzUHe0EzY5LSund4=;
        b=Qd23SNkNzJC150ODPJLZnE63abCVjwzGr+KCUC9RT35ZLjIe0pakGK/zhjej/DhZgU
         qvcZB4t5bIjeAzfgYgsdBXi0rC3Eac6nhi9/zLZAA8olAwHmRDRuVwZlHr2vyftndWCy
         5XJ2ilHKzt/s3BkiY8yOasyMpe3q9Z06lP6m7LS17I62iwOwjmPKfOOQ3DA88TP+wmTM
         bL6vCUQQ1ScVd4EW7RfEYaGwIPXOX1AjfMeI2WcQaagW4Rl58dnCb0zTHrZxn2tmxVFT
         Z4MBQpGQ9t5DEx5zoQvVmONg9eYWf/Kxi91jwuYPokHUDFxVWl+3CwMJp1k1u1oTDUbd
         nWVQ==
X-Gm-Message-State: AB4q+uFvPd04UqEA9sqWRHTfnBQQlKzQ92kuy+HOL8KDLR2Dj2KtDHoS
	8GLSQ/Xdu5chvaGzRkk8eCVHoNcaKBOTgqgr39C+DpQebjnkBqJDwKgwcEZsc5vSTRAqBrbFqxU
	SENJ6XKhSVOXGnVrUz6JjKiDyHHWkStihwDF6OpY=
X-Gm-Gg: AZFdTZeeYFIgDPSUaTI9eqPONHUiqM/rD0h2XOFqXHIuQ+B+0NsTxllrCczy8HbOznt
	5HkCQYsmnzpkdDy6PVNX9R11XQSh2Gi6Hd2WNXV7vzUX37Rvpjp2kSpsqWBfLPzJVVHz+49+zH6
	EEsjng1sFPiZES/shmp1cnhk1AOsYSpQju/izrA+y74nDUiHhJAUcVbXqzvcriqeUPy081i3gN8
	8fTYkYmiv5GsA7ehCctELygqG/P09F1L7OcmbpMMhHnAj+LZlbmlektFnKOpxwfNUQyivyp5Rwk
	qsBKxt9HVG9dz4Wyh5I/XsN3CFXL71sBfsO78NqP35rUmAdPgj+GT59SVtd6j1bGlKCIePkSUYP
	qMG7uhEiY2IH/TPFfN3LtG80QkHGXtN/rLVFEERkxH1r511HbVA4rlWYv8THAJdwlaJmhXMhO9R
	Xr6aSHIKb02bhJXMoi
X-Received: by 2002:a05:690e:4084:b0:679:afc8:9d2a with SMTP id
 956f58d0204a3-6820eb69f10mr5576917d50.54.1798367857141; Sun, 27 Dec 2026
 02:37:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Sebby <santosjester738@gmail.com>
Date: Sun, 27 Dec 2026 04:37:26 -0600
X-Gm-Features: Aa3M54qjWoOr7RCAAL-0sUTBZ8nG8_GVz6JkiVj3hib468n-vTe_I-umikQPSOU
Message-ID: <CALePzo4RWKfWZ7zJ9B8h8B6JbLEq5jNayq6A0ycx-cZ5m2vSwA@mail.gmail.com>
Subject: [REGRESSION] MT7925: throughput capped at ~7-10 Mbps w/firmware
To: linux-firmware@kernel.org
Cc: "jb.tsai@mediatek.com" <jb.tsai@mediatek.com>
Content-Type: multipart/alternative; boundary="0000000000004cecbc06639b2574"
X-Spam-Status: No, score=1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004cecbc06639b2574
Content-Type: text/plain; charset="UTF-8"

DISCLOSURE: The regression discovery was made *with the assistance of AI*;
however, this email was composed by human hands. So please DO read this
with a grain of salt so as not to waste too much of your time.

Hello, maintainers!

I am seeing a throughput regression with the MT7925 Wi-Fi firmware update
commit 15110556531baf9ce28f4f187a4d29d0c3dfa081 ("linux-firmware: update
firmware for MT7925 WiFi device", firmware versions 20261126112940a /
20261126113102, shipped in linux-firmware 20261224).

From the previous firmware commit 5a3f625f2e9d9f70134af2340d82af3f19ae6891
(versions 20261016232915a / 20261016233029, shipped in linux-firmware
20261124), the same machine on the same kernel reaches 461-539 Mbps down /
325-340 Mbps up on 5 GHz. With the new firmware shipped, throughput is
'capped' roughly at 7-10 Mbps down, and 10.6 - 18.19 Mbps up.

This 'cap' is consistent with different wifi networks (AsusSecondary,
EeroMain) and my mobile hotspot.

Downgrading linux-firmware-mediatek to 20261124-1 fixes the issue for me.

Software / Hardware:
- Laptop: Framework Laptop 13 (AMD Ryzen AI 300 Series), BIOS 03.05
- Wi-Fi: MEDIATEK Corp. MT7925 (RZ717) Wi-Fi 7 160MHz [14c3:0717] driver
mt7925e (PCI 0000:c0:00.0)
- Kernel: 7.3.11-arch1-2 (Arch Linux)
- NetworkManager 1.58.1-3 , wpa_supplicant 2.12.2-1
- AP: Asus (AsusSecondary), 5 GHz channel 48 (5240 MHz), 1170 Mbit/s link
rate

Please consider potentially investigating this. Thank you for your hard
work as always, and happy New Year. :)

-- 
Best Regards,

Jester Sebastian G. Santos
832-813-9295
santosjester738@gmail.com

--0000000000004cecbc06639b2574
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>DISCLOSURE: The regression discovery was made <b>with=
 the assistance of AI</b>; however, this email was composed by=C2=A0human h=
ands. So please DO read this with a grain of salt so as not to waste too mu=
ch of your time.</div><div><br></div><div>Hello, maintainers!</div><div><br=
></div><div>I am seeing a throughput regression with the MT7925 Wi-Fi firmw=
are update commit 15110556531baf9ce28f4f187a4d29d0c3dfa081 (&quot;linux-fir=
mware: update firmware for MT7925 WiFi device&quot;, firmware versions 2026=
1126112940a / 20261126113102, shipped in linux-firmware 20261224).</div><di=
v><br></div><div>From the previous firmware commit=C2=A05a3f625f2e9d9f70134=
af2340d82af3f19ae6891 (versions 20261016232915a / 20261016233029, shipped i=
n linux-firmware 20261124), the same machine on the same kernel reaches 461=
-539 Mbps down / 325-340 Mbps up on 5 GHz. With the new firmware shipped, t=
hroughput is &#39;capped&#39; roughly at 7-10 Mbps down, and 10.6 - 18.19 M=
bps up.</div><div><br></div><div>This &#39;cap&#39; is consistent with diff=
erent wifi networks (AsusSecondary, EeroMain) and my mobile hotspot.</div><=
div><br></div><div>Downgrading linux-firmware-mediatek to 20261124-1 fixes =
the issue for me.</div><div><br></div><div>Software / Hardware:</div><div>-=
 Laptop: Framework Laptop 13 (AMD Ryzen AI 300 Series), BIOS 03.05</div><di=
v>- Wi-Fi: MEDIATEK Corp. MT7925 (RZ717) Wi-Fi 7 160MHz [14c3:0717] driver =
mt7925e (PCI 0000:c0:00.0)</div><div>- Kernel: 7.3.11-arch1-2 (Arch Linux)<=
/div><div>- NetworkManager 1.58.1-3 , wpa_supplicant 2.12.2-1</div><div>- A=
P: Asus (AsusSecondary), 5 GHz channel 48 (5240 MHz), 1170 Mbit/s link rate=
</div><div><br></div><div>Please consider potentially investigating this. T=
hank you for your hard work as always, and happy New Year. :)</div><br><spa=
n class=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"=
gmail_signature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr">Best R=
egards,<div><br></div><div><font size=3D"4" style=3D"background-color:rgb(2=
55,255,255)" color=3D"#0000ff">Jester Sebastian G. Santos</font></div><div>=
<font color=3D"#000000">832-813-9295</font></div><div><font color=3D"#00000=
0"><a href=3D"mailto:santosjester738@gmail.com" target=3D"_blank">santosjes=
ter738@gmail.com</a></font></div></div></div></div>

--0000000000004cecbc06639b2574--
