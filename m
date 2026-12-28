Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FA8606A31F
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 15:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bowers1.com header.i=@bowers1.com header.a=rsa-sha256 header.s=google header.b=iXdUYNQR
Received: by smtp.kernel.org (Postfix)
	id EDCC91F000DC; Mon, 28 Dec 2026 15:56:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798473379;
	b=ocwV2nmqNXXjdoV1eWdhNF5AYkDTORqnIbMQBUswe1LPhXpM8ngVe63OvrH9e3aJIyze
	 oYF9S4iOx5RmzUjZILrx6P+L3yrwuE/wIEXNmUuYXmEugHntMe/5NGVaah5Se9B90pqrs
	 FaAbk8MBHKmJDv5gb1DTk3rqXfYKUJiBI1zefOfStP6vslmlqyEuKfxenql6J/oMwFUQS
	 kQwpdIfeEejgCRBS+drqOwDuFF2oLKDYsble/fOn0aTJnCBmVfSDCZxqVTgIIWdp+iqE8
	 gg9Xy7jajQZEQI+lGu/TCwOzxsQgtJIpyuaCTdhkfe7N9TC67IOSB7+hrm1KKiyZvlA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
	b=KAj8BsnyUZyJEMkKeUQHWO+gyF5h1x0ufsG36EfundzOrBDibllOh0XrK749/iacGUSP
	 6QgGStqR9BqqdLUgsGGtX/mhUUP57Osj/5RO/yIxr3/41lXWsraVdTzQ3RY1JUSI9AmUP
	 mwG5lhYbceL2v23Bm3h9i/xScRqMG6R4gdwvAxEI69+6aDgrUeshBh/O/28VOMRhO6Lnr
	 ACp23asCdGkvV/dTj5jU+1ytUYQDnfJJPBBq2Rq8DXoXMRW9ujAzcgvtf4F2kIFY08ZjV
	 1UToqpPzZiQlvV9sZfiBQOdhKX6p65axye6dOXhLecfHdcuZS1Y6oYaH9yEybYqvSjA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=bowers1.com header.i=@bowers1.com header.a=rsa-sha256 header.s=google header.b=iXdUYNQR;
	dmarc=pass header.from=bowers1.com;
	spf=pass smtp.mailfrom=bowers1.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED7961F000DA
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 15:56:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bowers1.com header.i=@bowers1.com header.a=rsa-sha256 header.s=google header.b=iXdUYNQR
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org ED7961F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bowers1.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bowers1.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9906870a9baso2576025241.0
        for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 07:56:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473378; cv=none;
        d=google.com; s=arc-20260327;
        b=NhAPhYUTqXWppRg3vwsCCBjNnG/tb9kISygV7BkwYUZYyJ9GASjP5E4YYxbI/tomN+
         U5cvth+YNLq1qW3v91vwtMA+Gn1xPzZfm27Qmw8yhsTvEruknKjDV3COayyFLOb4Q/an
         vaVjoXpZkK3Mcha8/KI3OSsTEL1SqCd2CxSM1P5ANKpt+HGUckC9kr5ZxoBc7k4s4W7y
         jrt6jH86Ur8iIfjUn4gZV1+f5gKAzgoaCw9fHjgH4GHbP6csXh1XokapFNrIDFVgvPT7
         HUPMiP6NDC3fPYSZl9AtDcD8dcdhj+I23yxHVoY3cvl7tLVZOUrLctMF/MTZtNnGq1W4
         racA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        fh=jGfD0BR6O5jJVRD3xFbqy/a1yULC2y1Vv7xU+E+W6uE=;
        b=VPbVjkHwt6Go1nm5UkCy0Ws/KcVw4lCOJIBdg1wgmBGolJlS+dIFi5S5Pf6V9MfpG6
         XhG46nfcXPYKzlTzMyEb0Vgh9VDteLE5mpNtzh/FZULy7eCXrriPJdhb5fBI9ladumhF
         mQ4IPoSpJIHLTHWxM3/NfGEHx1/WGG19P/IJXMHm/Id0nCRpW4FidbW9ySo9q0/7brVU
         UrOYX0XWKsFZ8b9+kgCcaXcUXalWUmOiqoplxtXiVSkP90mXT0765MFzwvmXlGl/XXMb
         jQO5Cu6GyBHWyWsWjHo8KVfZ0/yG2Fw4cgCNJQ/tPeMoKkzzQehFVujQkgKfbnrjk6mS
         fmWQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bowers1.com; s=google; t=1798473378; x=1799078178; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        b=iXdUYNQRRd48J0nKDJTUWIoZ5EWA7kDSWDaeVly6vwv49kFPaK1c8PO0VXYcVFsd+k
         Kr8g9gHt/tUUGjBSZUG2vmEIQ8dQ3w/bTdi0/xU4GP2thNGfvFsYciYMXkMwRV2XXVEw
         EW6NalGVHprFkCZCKiJXiiDRaegd83+r4BSng=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473378; x=1799078178;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AuVH3tMP2w4ZsW6m51xw6TD3dBF9Cf7+TPFMMV/BsjY=;
        b=ArIHWBJpW4lBfZxTsOpKk76I8NORVVv4kroKom/QeS9vQbFDwU1BcLiU4EbZj75ihQ
         FVxGfzJfd5F1fjLKCwr8121nI/5HbzymLyGYGJDbLeOSz3FYdi+m43NIccmuIrHgOAfu
         8+wzByOi3dWJsHuXte09lzirMgIYA7gx/d1N1CqNn/QACWlGttsfhisMgKq7AfsDLXX8
         QzHetJ5yhiNEdbbP/wX3daUNodp21MDddCYofoRoK80GmpwORUyGQ/U5OCRPLvpwTGXv
         2wSCL54N6Zx67E3KmwOxZOegvr4f87NnteMq6OsE4tfBJwzXZDOmpPB0gCKW3RQgECk3
         Aagw==
X-Forwarded-Encrypted: i=1; AL+hErGq1aJFxZFM77xFoSs/Xoe4bgVIXRVsEIpiUsGniDPjJ1Wt+Xx39vUVsgZrD2NCzc+kiqTiEH1iY93fGYUV6w==@kernel.org
X-Gm-Message-State: AB4q+uGF3ySLOGq8eaBIXpBjRUSTKZP5SigHKJ90Rpdm4BIUFEYrIpdQ
	uPOYcm2mSJ4qNXMC3Gi7jlcyxGjTLIXadluVUbp8ZMK+6Gph8xvM7IZtGk4gHgck9upW4vKuCUj
	p0z191MgvlVfZvshXnTA7Dj7GOEZsbZENA+2/OXwOgw==
X-Gm-Gg: AZFdTZcIbAcCtG/iCbTtJZ/w1gkcjw//J+hhsZPX7Hq+EsSbL0mcAmuTfuS8FpElG5a
	rQ2DDr4W/kkCO5QSHNNErMIh3HZTu0IzJ1FY+2KvDq21PBbLwqmEQpyTb8cazNH745Am9MqyFaV
	/yEtKMFKXc/N2UuuEL/FDuEw5vbGIhU4WGK5xTw0EP1UYZrWgF+UZR8irhcABNYnFtNvui0c4pw
	iZ9dJwVoKjwsH8e1AE7TJn0MamW/luBmsHmUk0yXF7HrTYCDIOJsdFw7VU5i24OX5Kfj/75A8Iz
	GNEnCRuFLTF3SS9RtA7l9UQMxku5O6S61BvkhQcw9gmgzVMGnKAiEcJAMshniWAvlw+oYVtMIc6
	Yjc3dW7SdYgXoBtMG5Zwq/fJ7gKzNPHU7HXb0X5kVwF4LVsii0VjVJORSsgwEDzlhACqkccZMFu
	doeKVJgffYDPNW36aF1tvNpo6yLoStk1/YTD5B6jSO+H0=
X-Received: by 2002:a05:6122:4907:b0:5f1:d47f:4e3 with SMTP id
 71dfb90a1353d-5f1f4bdee4fmr6796417e0c.11.1798473377750; Mon, 28 Dec 2026
 07:56:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gary Bowers <gary@bowers1.com>
Date: Mon, 28 Dec 2026 15:56:04 +0000
X-Gm-Features: Aa3M54oSwl6TSGBsI2ZyK_pT8tVQ5xji_m9l5ho6-1Z8ubgu9Uun0t-GFOHUYgc
Message-ID: <CANx==Fxp5oY3BW6vZK7rNxeCh37OG2WKgHUof7kcO9YHA6=2tw@mail.gmail.com>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails to start (-110) with
 linux-firmware 20261224
To: jjohnson@qti.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

I see the same failure on a ThinkPad T14s Gen 4 (AMD): QCNFA765,
17cb:1103, subsystem 17aa:9309, wcn6855 hw2.1, Linux 6.18.71.

It fails with the 20261224 firmware (amss.bin 3.6510.45). Going back
to 20261124 (3.6510.41) and powering off fully fixes it on the same
kernel.

I've opened a merge request to revert d2f64daf until there is a fixed
build: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485

3.6510.45 was meant to fix a firmware selection issue on the P14s Gen
5, so the revert may bring that back.
Could you ack the revert, or would you rather replace it with a fixed
build? I'm happy to test one.

Other reports: https://bugzilla.kernel.org/show_bug.cgi?id=222492

Regards,
Gary
