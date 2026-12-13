Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A995A606A31D
	for <linux-firmware@archiver.kernel.org>; Sun, 13 Dec 2026 15:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCQJvZUe
Received: by smtp.kernel.org (Postfix)
	id A293F1F01562; Sun, 13 Dec 2026 15:19:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1797175181;
	b=gJVu1emHKrEw/Kncr/tmTmt+ARcuZAONZlEGZelH5LiaOkzZtegHY50u/8jCNSDo3QMr
	 XF6Y6roXFXXfxmGIcyUbrIKv8IpLy9zqrvCKgw5hGdjjHRu1/eXK7K8tIO2eJUdmrFYWf
	 Vo36q5u9Yicf3ZUzsrVqMIfJOWxHD2FNXoGkEVSa/aBgIDbMs38/WZsCS13tEoNhb602C
	 NmebJZxFfOJkSbhkSDbbxxjsR2xspfRPuN/I4N3zFsbBJf7L9PHnVRogQv75bcf0f/BSj
	 7ube/rSP3OFqaA4LvNQPQZclKyUC+ngA26AyfyuvzdSdKaw2EB1syW+wN6hg/8WyafQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=s82S0/MIaSEtHGUamb06NWQG/GSwdGe4hYMqpfTAW8A=;
	b=RIcL9FqEjFWQfF7zZJD6D3oRS+bG645xR7G46HseSF49KKH3/CV9wbv0qNTlwmuFu7Iw
	 aphu6XzZ7v18RqDFItMi7QAOAXTh9g6DGWuLygWrAmlH4b39hclpYqsgfxHX34Xez/9Hj
	 mq9IzaeN7PeYYiD1AHDc2Kge2ZBoGo9178PFwszf44v2BUf4pnQIpv4/dYdVWo6mngGzI
	 l0eEmUuSbz2Q9JpALn3erTNlUWNFSMYd/gz0FpucTFzffPzhJiSufzFbSqJcdgla9hetN
	 5clTz4/ZhGSR30xy+C8d1tDQYzye/r/tP3Fqci+ZH9ZASP15MBHwllVBtzpBH2juU9A==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCQJvZUe;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01E1F1F00936
	for <linux-firmware@kernel.org>; Sun, 13 Dec 2026 15:19:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCQJvZUe
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 01E1F1F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so408592866b.1
        for <linux-firmware@kernel.org>; Sun, 13 Dec 2026 07:19:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175179; cv=none;
        d=google.com; s=arc-20260327;
        b=hZOrz2apVnttbSP7lbMHsIA24ydfPE1qqD0QlsDTOaREbZWv+vsfTiUk+TnMzAdZWf
         OmnZUMhIpXyZPm2pVhdUiu1nUWz48BLi6qZAtLpwwjAegDNxJMY39zHHwWRaoPwGbD1B
         Dwf+yG/Tu6YdtsF5OwUc9tjzLsRFMELsXKt5B7hmeP/5UlYtO9K6mOKAMPr3xLuZ3ByQ
         M4JEd15JxU6VZRP7o2Ih143io0XE46Ahb+0aKe950DH6XElM34md9Y6KXrgeYAtgvTiX
         IT+7jZsVgVpS4uVV4fsOc20rQcKt3Hosz7St5HrHHacCfYC1dGLoIzeR2tbc6YKMvdqv
         rllg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:from:dkim-signature;
        bh=s82S0/MIaSEtHGUamb06NWQG/GSwdGe4hYMqpfTAW8A=;
        fh=p7VkLOXqO8eQfzEMRxz9d+ggiRHxPj0e+7BkN/i6FtQ=;
        b=WQCrYSSEPNch6cjjo4MEKNkdiDxN/sf4zL+v0BAcrKjqt0TTtXaqVKr6KdACMokv5J
         fiePAXwGBjILv1Pd8jGeY3tD/XmAMbiIIQVjSuBy0UuQtYrfd5O1HVsHTCBhViRjrEq3
         SW3FtTMzBfwYWhqx0ggiJpQ49BgGTovIIx2zzqCfH792cikf2BirVx6plCI38dAYb8+x
         JvbiuabzV7i3Ve3dsGIENInyUFgPf18VwDRSq+36WIK+sUeJWjtMH67ztN4J7f89pnIP
         9jVR9NWvSUbNum25FVw2Cfy7PxAGRJyPL/kvo2dJA0qNtN6IxvdFbGnucY7npJYW+snS
         GEnQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175179; x=1797779979; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s82S0/MIaSEtHGUamb06NWQG/GSwdGe4hYMqpfTAW8A=;
        b=MCQJvZUem+3ELdYsKwZssKxz9iuSUtGy2yIulVAOg/edP+itBbVaa+t3Pzlx8y1PuR
         2hqKKzkfI7Zy+ScYbx2iFf2S41WnUaxvbd2mXGhqrw7s5d5UCjwuNbJytREHs4AJ0aFs
         /vQ/zu8VM5qrAblEFCuasa6ASfuvZozHDwD/mzV2esEwKrEDpoVSUB5lrP6k0QVFqjRk
         5bQCcpf5pi5M2Y/LEfdfwFd3k1sclD/Aip+i9P1d56RdITLrT1XvwvsmXvm9cq+sFrSD
         red5U0sdC89r8atznFeVzvPN5Xmmj6oOTk269KSoxJUXRK/jNWE2hMv8Xd+UFuybgKQ+
         yEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175179; x=1797779979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s82S0/MIaSEtHGUamb06NWQG/GSwdGe4hYMqpfTAW8A=;
        b=brvwTDF4tgizleX0gNZBZUMgB6VTKL/sbJKuvreQ6iOCqYmYCo4fiojM3EPWxErL34
         S76xexzZjpQUHZayZ7ExW8GHxQN726y2wYomtRAhwFyWd1YyZYiHg1LWP3ayVu3Nu6OP
         tGt6KCE2dTgdWet1rDRQgWauyTkKWefloVuVsW9z4IZQ+ejpiZNPaNCO7rSWaKi1L4Td
         eIv7BDdLCeyT0BxSFPhdr/QCSKyx3KfmwQZ+OCA6UkrkyaVkl9c6P5HR4/1PGIaKo4l5
         xfNyVEDyzA6AMFibp2K/sA0cGyGXmrP1QXZukU7oQMD0eNgqulo9Ft5Dd430eeSYAOhH
         7jhA==
X-Gm-Message-State: APuU4Z/q+ZS+2N5PlX6wGRKhG3eiJH8OqHnktXAsEXbi8bmr3jP9zUTM
	QZ7M3UqOV8cMsav1Chd++InTjNM2bZ2aoGYGQSgGWRESl7W58wsIvGSZfTk88TCSnCoCOrydrbn
	527ilqC2luWGhpJDqbXdEhULwHqEV0lC5apOW
X-Gm-Gg: AZFdTZcRFitDxdDe15dNo7U388kWVwGACFHyoMdShJCj2SKpdgeesXbKJkIr+u2+JSp
	dwPjSCsfIK77+birXmt3RPFUD7EW957Qv89Oqyrrd0QhT0rTIA6FmTJa4dnKP2ry+eJGyYZnb4I
	JecTL19EXlhXCsVirt1jWwIWdidp8pnU6ellXWATpIhI3rWQj4h0VohZg/vfRKSOERjUwuIYEXH
	FLOVtUJwP9m/UsPQzxzqWPMgKtXLgrp+EDAaVhNvRgQ5K1thCdk3qOB50r6aFxmjGyCxsEeCHxk
	kVjWQ1iUw1mHdNK7mtpkbIvmPyIc/djqo89kU7tQy6WBXnWfhqzELNn4DP5Gab1KPDnJXT+SWBb
	rSJYT9PPOS0fmkD11eOa4P3R9RkCkA0X2
X-Received: by 2002:a05:6938:a091:10b0:c55:f536:2a3a with SMTP id
 a640c23a62f3a-c55f5369a11mr126671166b.40.1797175179087; Sun, 13 Dec 2026
 07:19:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 07:19:38 -0800
From: lxldev.contact@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 07:19:38 -0800
X-Gm-Features: Aa3M54oXgmciPgVyvqynwVlaRAy1WuOfxk37U1Xuk14vtcJ6JL8s9Oq1GDPAt50
Message-ID: <CAN0v7AqCZQYZB=oz8kZiAtEeEynBXRQydwi4gb3jVQ9pGp1HGA@mail.gmail.com>
Subject: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM Panther
 Lake ISH firmware
To: linux-firmware@kernel.org
Cc: srinivas.pandruvada@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I would like to report a missing OEM-specific Intel ISH firmware image
for the ASUS Zenbook S14 UX5406AA and request an authorized upstream
submission.

System:
  ASUS Zenbook S14 UX5406AA, Intel Core Ultra 9 386H (Panther Lake)
  BIOS UX5406AA.310
  Arch Linux, kernel 7.3.8-arch1-1
  linux-firmware-intel 20261124-1
  Intel ISH PCI ID 8086:e345, address 0000:00:12.0
  DMI sys_vendor: ASUS
  DMI product_name: Zenbook S14 UX5406AA
  DMI board_name: UX5406AA

Before:
  intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_ptl.=
bin
  intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10

The error repeats three times.

I downloaded ASUS's Intel Integrated Sensor Solution Driver 5.8.62.0
from the official model-specific support page:
https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbook-s-14-ux5406/h=
elpdesk_download?model2Name=3DUX5406AA

Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe
I verified its SHA256 against ASUS's published value, extracted the PE
resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded archive
without executing the Windows installer.

The extension INF selects the following PTL image:
IshHeciExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_5.8.1.=
7779_V0018.bin

Image SHA256:
e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060

I installed this image locally as:
 /usr/lib/firmware/updates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin

After reboot:
  intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
  intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded. size:477696
  intel_ish_ipc 0000:00:12.0: ISH loader: FW base version: 5.8.1.7779
  intel_ish_ipc 0000:00:12.0: ISH loader: FW project version: 52.7779.18.13=
177

The ISH HID sensor hub enumerated and its ambient light sensor (als)
appeared under /sys/bus/iio/devices. iio-sensor-proxy 3.9 successfully
reported changing light readings (approximately 12.6=E2=80=9314.1 lux).

Would Intel and/or ASUS be able to arrange an authorized submission of
this image with the appropriate redistribution license and
model-specific firmware name?

I am not attaching or redistributing the firmware binary, since I have
not verified redistribution authorization. This is a request/report,
not a firmware patch. I have not tested other models or an unmodified
upstream mainline kernel.

This report was prepared with AI assistance; the device logs and local
test results are from my actual hardware.

Best regards,
Eser Kubali
