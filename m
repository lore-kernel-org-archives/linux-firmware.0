Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7002D606A31A
	for <linux-firmware@archiver.kernel.org>; Fri, 25 Dec 2026 06:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=subjective-work.20260707.gappssmtp.com header.i=@subjective-work.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=miP8GbLt
Received: by smtp.kernel.org (Postfix)
	id 691261F000DE; Fri, 25 Dec 2026 06:32:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798180373;
	b=O5uQJzLA4u9NBnssmmxqnsViyTCUJVkljE5DnY2DdJ5/4oFhdo4eWJUtWr9XKKSXjTB8
	 f8gaSremfWY3jmg369WJFhCLYB/YRnX6vic5NXer6PQ1hCv1G2W8r5cLdxQYq4hBZPcW0
	 hwJ0Gf0FLDo58237XpHNXI+Hu4kp8i9Wj/d9/ckWWLtQaaRMq0kkOrjOAVFXNKscFFCuB
	 1iU+QcevgpXNLJsAzniSezx0NZNSbdYIWNTViDnVI+3Ob2XrHSdPmnovi+MltIVesALWG
	 bo0lLn12rMrY8+jdt9c1mYLmJhxtOgAuElH4JxPwTlJ4fZVTGbFHhuZwbIiS6nr90oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Kmy3owiUjDLTijQIXMVXrACG8mf5lpP8ovYpoM2GTV8=;
	b=KQMa0QglrNM/7xD7MG1u4mJpvf6CdUWHEI4gtfrVLE1iRolANUtYSI+EzXrJFnpb6l8e
	 oJJrHFQsUFXgdIlSTaFxkYe46Ay0ejYQnqSEWNckZCYoE0kHTtNATPEVWfddUqMJmVW3m
	 I+m2Y2ycKqhr+iypZLK/T2oF8sWNueBrgSWZxOl8FMBzxH+0PdnDZy8YRGXFs6pSt6DyX
	 h0JJnjnZ9nSxuS9rhna9M/s8Nhkc0zP9IwJQXh6WI4l+Ke5B8ajElnCs3oTGAyBUMU2Y8
	 1WpS1Xq6c3MTKj++tS97Nht33B9EdtlUbBPSBbJBGuYz1ZrN6gQg5IXPloMlnN1u62w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=subjective-work.20260707.gappssmtp.com header.i=@subjective-work.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=miP8GbLt;
	dmarc=none header.from=subjective.work;
	spf=pass smtp.mailfrom=subjective.work;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9498E1F000DD
	for <linux-firmware@kernel.org>; Fri, 25 Dec 2026 06:32:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=subjective-work.20260707.gappssmtp.com header.i=@subjective-work.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=miP8GbLt
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9498E1F000DD
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=subjective.work
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=subjective.work
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso23396485e9.0
        for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 22:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=subjective-work.20260707.gappssmtp.com; s=20260707; t=1798180370; x=1798785170; darn=kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kmy3owiUjDLTijQIXMVXrACG8mf5lpP8ovYpoM2GTV8=;
        b=miP8GbLtQmQ61p6SW0CDUmNBtX7Iw527p0+ujnN4h0orvILyjFs9ms27Nqv5CViU44
         NkvN6Riv5UmTlyZP779cljeAQPfY/Nr2s1gTIzK41Z6IU0HWuC0mS/P5EkbzoaPs6pO2
         rRxwAYI68X9JzOlXe1dKhb07/8gdVt6QQZ/K56CSOQl5K6lNO54VG+oPLD+mxxurSerN
         G3V9tBARNPMoZpKKDriwdZkg4oP2l6tsrFfhUbu00J/UiSDSn4tFaIIjW56NT02DvwA4
         KfW6cePZj1HlUnEWbzyuxPZosC+EKhY+7JJXd9EkWuEESN/QE3aeeel/PA7Q8IL4E1Wt
         JQhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180370; x=1798785170;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kmy3owiUjDLTijQIXMVXrACG8mf5lpP8ovYpoM2GTV8=;
        b=Glt+KK7Ly32MR7f67XdiDDL0yMUz0rVt0hjrfZAUDHnBHKzRv8UtzjZYmaYQKTiVPe
         d1o8GMXtmA7wuBohrhNBFIMWOkHIwafkAHqO17twJ/CiiljDoFh7wztfzsiPO+S7atQG
         45hdLBftNWRpiPGiVXgmITV59F6arQWSO9SQOz1pCagCnXINUXp9kQTu1kGq56brHwYw
         H/B0t4U12nrfa/HqmpjuoRFPP1WwWpLwcxXTGY97g0+8ucgyLdffbyzqeyH5yVBIPaRC
         Yzp3soulB2KHYVT+//ZwT7XuTMQc6voCGzxgzMtS0IzRr09HeBo5BQ2aHIuPSvVMGROw
         ncLA==
X-Gm-Message-State: AB4q+uGaWlYSE/CriG8GUy30dEonkREseTO3IPO/iJVJ+1gQFBshYUc2
	L5ODNt3n9AI772NnY/DxzPQUFCWVOPqG5A4h4845o3czubedCGqG5Fpy36NDF98cgAfeek6Wb70
	Ug/8YU+E2KNLH8w==
X-Gm-Gg: AZFdTZfh7OnWgUyDWRu9EmDgmOanJ9lzfc61hrcylIIW5C8qX43SGW6kXPeioDBYESY
	1QT+0Fa9nIMnw0VAG8yVmfT20P3wmxuwLEwZzEbEkbMiFNLVnqv+o8Y8Mx7qT0Cho/HhEdmlfCZ
	A1v6PkMosxBAcEw2dblyuxl/aDxbl9R6h5p9xjmlVu3XGRkLTBLYGPV/Ibbh9GAPsLTsBY5Bvk5
	omib2+46hqYxYQCA1MuGeLPD/kzz/FHD2eASEqrfLdRWN5ZnmSrdc9p6BRajhEHk0htnp7akhNZ
	iw/Rtz44pqY9SSFunl2wp01/B3LA0yrL/t5/xYksYDQTYXFPsKroEMvnF+hyuawzOMibGPWfLxU
	PfEd0W2N0Ccj4YwQ2A2466LcSldndgvib0o3zYoW8kYk9YRw2CqmR+MU8A2Qw6W2pbkh+EJdbdP
	38D8+vyTPzJ9P2yV9mOuqwZxyG47LNVVx8Lrc/gMcIzPv/mfXtmd+vxMekkyUp3N6UXQ86RN2De
	GcxjKQ5GgRCxUFqTwvdrZYuHqlFu8xEJ4rMOzCQSwel8wI/J2YjFrVYYFw0ScQpvV0T73zYjFGW
	P3qzPUt+0QSxPGs/iaH69Rv0yb7Zq6dZLY+ToGqUg4w7Cp1sM+uputq1c0YOgIJeIWvBUoo1wjG
	FdH1nuqL5roHdf0/UMFBjxuW8YbJrFFXa835SwHf2632JC9le9tl5sU9QTElKCXqwMfS75j4KQ4
	X85UYnQBsDgUDzOKCt1VC63zjxH7vnLgEyVwitVIAaWw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr189145565e9.5.1798180369850;
        Thu, 24 Dec 2026 22:32:49 -0800 (PST)
Received: from localhost ([169.224.0.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm337003985e9.2.2026.12.24.22.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:32:49 -0800 (PST)
Date: Fri, 25 Dec 2026 06:32:47 -0000
Message-ID: <179818036796.811984.17896887359734203029@subjective.work>
From: Mohammed al-Ramadany <me@subjective.work>
To: linux-firmware@kernel.org
Cc: arend.vanspriel@broadcom.com
Subject: brcm: seven Broadcom Wi-Fi files still have CVE-2017-9417
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,FROM_SUSPICIOUS_NTLD,FROM_SUSPICIOUS_NTLD_FP,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

seven Broadcom Wi-Fi files in linux-firmware still have CVE-2017-9417,
which is public since 2017. An access point with the name of a stored
network can overwrite memory in the Wi-Fi chip, without the password.
What may be new is only that these files have it:

  brcm/brcmfmac43602-pcie.bin     7.35.177.61   bf4cfc23ee95
  brcm/brcmfmac43602-pcie.ap.bin  7.35.177.56   7f735b725452
  brcm/brcmfmac4350-pcie.bin      7.35.180.119  5691d1e0ceb7
  brcm/brcmfmac4350c2-pcie.bin    7.35.180.133  423c2373faf4
  brcm/brcmfmac4371-pcie.bin      7.35.180.133  ffb7180db84d
  brcm/brcmfmac43430a0-sdio.bin   7.13.53.9     ad85074b7919
  brcm/brcmfmac43569.bin          7.35.143.46   0a57d51cd676

The last column is the start of the sha256. The files are the same in
release 20261224 (6569e83c), the newest one today.

The WMM element of an association response is always 24 bytes long.
These programs copy as many bytes as the element says into a record of
44. I ran the function that does this in an emulator, without a device.
In all seven files the lengths 45, 60 and 255 write behind the record,
and 7, 24 and 44 do not. cypress/cyfmac4356-pcie.bin, which has the
repair, writes nothing outside. I only read the way from the frame to
this function.

brcmfmac43602-pcie.ap.bin also has CVE-2017-11120, a channel number in a
neighbor report that is not checked (run in the same way). The driver
does not load this file by itself.

Broadcom wrote on linux-wireless on 28 August 2017 that "quite a few are
EOL" and that only 43430, 4354, 4356 and 4358 would be updated.

Two things would help:

- A line in WHENCE that these files do not have the repair.
- Newer files from Broadcom. Its Windows packages of October and
  November 2017 have repaired programs for the 43602 (7.35.240.62), the
  4350 revision 8 (7.35.180.162), the 4371 (7.35.180.162) and the 43430
  revision 0 (7.10.323.85). I have not tried them with Linux. For
  4350c2 and 43569 I found none.

Removing the files would leave the computers with these chips without
Wi-Fi.

Found and tested by AI agents working for me.

Regards,
Mohammed
