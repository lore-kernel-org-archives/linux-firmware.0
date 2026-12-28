Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64AD606A32C
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 01:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi0w8rZo
Received: by smtp.kernel.org (Postfix)
	id E1AC91F000DA; Mon, 28 Dec 2026 01:36:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798421811;
	b=blbHw0yrKNX0zZbFw8a67+PoyY4kufX/h3HrT60hxQ+yHRoAb7aTvQD3uvszGItLTUsw
	 7YFqZNfToTiJArmQuUn9NrTVHWyjmBlBeRFu33XU2IMTft1Y1bSj+cwyXuIJ/KCO4m2Z3
	 kd+yuBbpg4FP2kLpRZGHLq/pAymhyKBwxKeg1PPrXSakCXcstRz3YFUbeZ3ld88LYNlF7
	 V5dzC9zh/yugg6NVrVhjppyW9kFeSUTd9hCWTVJyjKTQly3/zgRlmJJP2fvQRFXZzy9Hn
	 pMH4HYY/rWCHqvVhtBxJ84fxrNttWfMPU3h/tHU1O1P1QW350fftQKG9NmtoNIYpmhw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798421811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
	b=UdiFBc0FcoktCR/C63CWSGTFwCQ40i+eh1+4omAQx6EsrSAa9IcdzqD9QBnuSHXMoo+x
	 fO74fCeQGvjPf2HOb15bHcY5ANsp3JlsvjNPM4E6haZrjgbG/l9Jwk1Vy1TyLxwmxfWDY
	 uBBJ0ilCYMuOjeLQXNIf/4TEvXSeJUzIvJqFadkbrZh1612TgrufFXWYvO0f9IwqMsPc1
	 veBpXq9ljJpak8ofXF/qvB9F4Ud0kD8oSXmRsCapP2YHF6P8VU6tS2GsixLalDzMnlFKi
	 GYfl0l2JS5HPNrvedcJmMrDF2JXyO2A/fZKUE0hrAkTvp1zTFgz4aL3lkdZlSjUOgyw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi0w8rZo;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6144C1F000D9
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 01:36:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi0w8rZo
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 6144C1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6821040f40bso3468675d50.3
        for <linux-firmware@kernel.org>; Sun, 27 Dec 2026 17:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798421810; cv=none;
        d=google.com; s=arc-20260327;
        b=PjGsinPk0BgHbiGtZAFMRGY7w7tq8Xn+CV5x7NAgIbD0JqoktwihuRy/sqElu/mdco
         c1cE7xSVX9vRvG/vWcUWuhOXk+ZT0oxTlZ3GT0iDKKu6f4d6MSduH+GtP/HiW1U4eB6L
         U6L8hfsMXfSKm5YeAeWRL4t1I+nsxZYf/HpJsablca56I3hTir3TkHLKmsRGdgMuago4
         85JbVbFZ1PNZ3eYQEcqbyT9T+HOHyiGowchY46mAQ/C3HBJjvqKfNg6pq+pv74hT8FzK
         3r7LDQwlIXiBIZgaN9lNp6pmtjpR7JXuHvA1R6mGkZ3xVOltLydtZ/M3p1QZFmyxGqsz
         8NSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        fh=gqSHW5+DAHYn+p5dAje5qaC88LxxAFQjbDam5+n3ads=;
        b=nKsih0mxPX5ZJeiHriDVFMlkWmjB34JLs5ZkXBsutjVNQ6ddGwRMG2Kwo3FTKWhAVE
         QcgP1IgGVsX4FoXjvWJnH1oQR0dQFnflg0YomBqjSdHcZPyDC+ebvyygx4eErmDA1Q8r
         cBWekovDYGBsXQVGntOgzpY3MqDWlVetbvGekil8PDr8Z5QxYwjcZrVf2bZmVYPQ2HiY
         W48YNMpu7MgkW6rp4fvEzKCVFjsj7i4hUs5P37gaxdxrU+c9+uzm5ODZPuRfHzjw90A+
         yIdqc1ZqqWFKfLs4nslFJUOTOO1NJBzlzT7EnlDJsQUvdZH5f5aSxNZFNXvSmSbFLcvG
         p+8g==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421810; x=1799026610; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=wi0w8rZoINyIFY7vNDMLHJEO5YpS2Dn8++FyhA54w4rD92mY26YfyPbSW3hImCgzw5
         Lho74cSkawAHUxqxWmvbCbXKzWISTOfV10xHbE3dLVD/HA96j2EWeM8fxq2lNliW2CgY
         G+0G7bwSwpwFfeXtlyU21HW+y99iwADkmy98wW5rBjDi/+/zmayGp1URmeKCRvFXxIy5
         M2+N05qGdHW1pwGmU24tnMaBCc00knbq38EYihpJpXpDwGtlInkutVFdXd44Kr1TbAYJ
         yJuJZlgkFCOAJhigAb7lEt4V/Vfa1WWVy9a+tGlJc7CMBqMWR2kJwZEiZqCAu3aImvJW
         Cm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421810; x=1799026610;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nf/ZqwfjP5mld0zrNaIym3LRuWw4By9RxdZW64MIS2A=;
        b=2Zw2Bqp8JRhJC22sf+bxaUnJiqf3+AMY/hGJfkQT7Jn/oL8QBv/II3Pfu0e+WPXk7R
         8oO6AKj2mXnOFiHuSJgzYa2KJNiq0VzxhgRAHHpT6pMRQr2EoNvnCD7uEDOvaxTyPBCr
         FozDwJ/mBfbrUZN5U2gkAbms/+RdczuUUJQdM6H3Fdo1Zw3il7GFxEYEGuDh+tNuk6GH
         Y1o0k5QYdpFub5PSDOm5iXBqHulNtzTo8cvQc+azvRhswEzs+9xKBS0aSCxnetGdcXYA
         Hd2veA+jSdePE0fk5AAOGlsoq+TyG9CAGR1fFofvN08bAf6dgCU0uZ/ydL8HFPlfuu4w
         XruA==
X-Forwarded-Encrypted: i=1; AL+hErGzWYPaeEL2iGtkLTtNPq5bHV/A49bd54yTDpS9Mws7pe4WOd0S9I8lUnFECpccT6L5ZvrvPGw9pGaZB+fmVQ==@kernel.org
X-Gm-Message-State: AB4q+uFjueft99mJtrdBwlOUrMnN6xC6rQP6GppxyPBnE+bm8SlvSp2Z
	aUPAssniSROOoM77cOrbp2a9ZzthIANRkBfXQUgFK5a8+89bw2kUjzg4AmrYRPadLzoMee9nv8E
	QWOfZkQpsi4WNy/R72wJuCg6IqYneHKg=
X-Gm-Gg: AZFdTZeohPR51zsomj7am5Y7akAnS3JAYgOWO7fi7qWKluAmG8v2ioYDdkkTFjSbFaB
	t26ZWqe+Ln3E74Tg5oMMVdJvKUkj/3euHCXQ91kEeznKlKzPPIrk1L0OXug1SpGvfKCCbJ3DgOJ
	X6/cpJ6c4epbMGpDbJOzvLLfhh5BdYyzqJ81Xy06ln5vN+vtDlsObs6joULAbR6b8YzAjz8iFVW
	jlDP3spd94xqNjmYEdovMvnHHbYXJS08ypua0BshyUOWqLslrj3PCu/oSlNZkW36sFHM9mRgOEq
	IFHLALJaxCFeI5RN3aTH1d9qwtrBAUoCguewwlb5aNZ8JlROOwVNazJE+b6lrsdfPdliQB+bpaR
	NSwFZDFJjtsApPFLHMgfL3785RIIqqNQuH7FcsMwLZWCzb1kkOPdYOwMq
X-Received: by 2002:a05:690e:4084:b0:682:29ce:18c5 with SMTP id
 956f58d0204a3-68229ce27d9mr2639302d50.11.1798421810494; Sun, 27 Dec 2026
 17:36:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Drew Noel <drewmnoel@gmail.com>
Date: Sun, 27 Dec 2026 20:36:39 -0500
X-Gm-Features: Aa3M54q4WpGZc0ShRF_BZfyB4PL9DXRnT18rX8OtHJDvmwaoGhqSS5hczsCS_Ms
Message-ID: <CAF3yUvcA1-Tg7GLo1QMq_yAnh+XPu-w8K27P-AwdMi6ftoNNtw@mail.gmail.com>
Subject: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
To: linux-mediatek@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

My mt7925 wifi on my Framework 16 got noticeably slower after updating
linux-firmware from 20261124 to 20261224. About 25% of pings to my AP
take 50ms+, some at 104ms or 1000ms+ (similarly-positioned devices
average ~10ms). Almost no packet loss (about 0.1%), and nothing in
dmesg looks like a relevant error from mt7925e.

I swapped back to the previous version of the mediatek firmware, same
kernel (6.18.71-2-lts Arch + zfs), and the pings went back to about
7ms.

good: 20261016233029
bad:  20261126113102

ping -i 0.2 to the AP, 5GHz ch 40:

good:  00/225 over 50ms, avg 6ms, max 16ms
bad:   34/125 over 50ms, avg 34ms, max 209ms

The first few runs on the bad one were worse, avg around 80ms and max
over 1000ms.

Example of one of the ping sequences (in ms):

3.7 104 104 104 1.93 1.8 2.3 1.99 2.54 104 104 4.82 104 3.15 2.57

I figured it was power saving, but turning that off didn't help, and
neither did setting runtime-pm and deep-sleep to 0 in debugfs. The
downgrade did also rollback the Bluetooth 20261126113256 ->
20261016233221, so I can't definitely rule that out, but nothing was
connected to BT.

Happy to test stuff out if that helps!

Drew Noel
