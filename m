Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7DF606A322
	for <linux-firmware@archiver.kernel.org>; Thu,  3 Dec 2026 23:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+wQI0QX
Received: by smtp.kernel.org (Postfix)
	id E75931F000CE; Thu,  3 Dec 2026 23:47:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796341633;
	b=P17eVgjM7REKlL/PgaGZrPR+R0CSObaV2TYbi6wWKwEBcmMqt7jL/7Z5ef/kotWqBQ34
	 DKGMNJm1oDopX79FMuasF9fh6mdJVrwU9XvLEsNp7S+6cn1xB/WRVz+UBlpufek/N/A/E
	 UU1EV4UDuB0Nsi2gwuNd/f7unHBWYuceEBRJHKsdWCnUv6lsR6bg2cqcHTBxZavdFSvHv
	 p8OFinemPdk5/3idgCtIsIBdxhysm2k72lzNeGnEOBDDfPE1LWNwsrrWq0MhDei73xbds
	 0C9ujDR+7HPpaD+FPyNf3q3A1bul835LwkOSwqMVFOb8QIDyFs2zZr+CjvuUCTwxuJA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796341633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hir5VHWgsZZxZvZ3y/2AUYHzEVmfft3uxLhS291+rtI=;
	b=RTKXfdRjsuk0/IsufZCv2mEZToj1PCp1PbzLcNLWTzAS59mseAfW1wg6IYYWHGnoA0qO
	 9wyf3eqCsX29Tzy9go4EBvHksYYy9hBxc5edE8h3t99Ca/kqfVdYFwXHjSF98OAYj+3dO
	 BPd+surpOb8o9ynoMmATsPf9KWiuHSBct2I+LgMhG2jRhJNgBONLgGhi6Q1Ir6RBMAoMr
	 Kh2xL2EODIlW9uUC08Nc8IZrLOktvCiA2EktOA9b+uzujnzIp8CUWuM0SGACgCPs00QOr
	 0YMZtIT4QezgLbkWudXdpzpm9g/gzmEp910pQ7QWY0GAO66BHio0khVYC/7HfXVxHdg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+wQI0QX;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F9021F000C2
	for <linux-firmware@kernel.org>; Thu,  3 Dec 2026 23:47:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+wQI0QX
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4F9021F000C2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adef977ad9so3207271fa.1
        for <linux-firmware@kernel.org>; Thu, 03 Dec 2026 15:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796341631; cv=none;
        d=google.com; s=arc-20260327;
        b=grIRM6iczfMYQ8tFrnN42WKYlhGQlaFIG/pX8n/01FE2LRnP3bysLjDblE/WYOnOdt
         BElKr3RSthlZk1mnv+59mBNjZAzJ34ZIJ2zs7RWZVHW3BHfBQJhpaG4ZTbp0451g8/ci
         KwJl6EvJD79Glet9aWa0WItZXtABDkdCx4lINjMEz8ZXaJbY/eQEjN+hUEw4yjtYqkOo
         EDXqMqs+XvCYiQPK1qW8RkKsEqjBIXwn0T0ftYdwGmNvBT3WLhbwmbVxbuLr89gtEYpc
         CusGAHFNmYzGuBtJm12Aye+7ZXTZKPMhNPA49o7+646VnpwLbHZMQx6rNS8LhfE4jHtL
         93/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hir5VHWgsZZxZvZ3y/2AUYHzEVmfft3uxLhS291+rtI=;
        fh=Zl56LEGnDeXK2yF8vaPot4lNbewlAdKHNp02s6+y+RE=;
        b=gcsu6s9Vok3pVlM4C4YJzDxb+NNo85ihRWByaL1krQ12amY+wucfh5cHfeid+k9e0j
         1PYFoyRsmQXKVLprvBdWvVmS8XluCiO42b+YzjbA6Y7SHER2XNTdWiAC19PZyKWg7xac
         KCcdCYGj7gqfbO/2MWrAagAuSGfUxfecJ3f2GFUFwkuXuQ2O+iBvrRZ6uWXzEsRANqmI
         t1vzrMIgtwlpOjVsGAXcFaGqe0aj552rikTT1uzpypWNVq760gcQ/MYi09BnHTHqvIgP
         sLTeRE09r73juMsv+khqF1E5Zy2R1OCwqaMfMHi5WH/xgi7vXdPt63cYOSGEK7n/hmw+
         toqQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341631; x=1796946431; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hir5VHWgsZZxZvZ3y/2AUYHzEVmfft3uxLhS291+rtI=;
        b=T+wQI0QXsy/9akZ8lbsx+Ef5pJFjGTU0HIguiXD2VMCQ9gkhIyp26o+WIyO745OOXw
         kRP6Iz2AY50XQHD8J4TgW+gojTXYcTrSd/B1q161MdeierDOSeuKsBoR7AT1KeS3oYsC
         //s/9ltf/r+ymyyjDQVCxGjzGIbeB0AKHAdvTf99qaMF+XPNJUFM2OkXOCHjceMP4UC+
         rKZklX52P+XyHD52OEvEk1aMIOeoIKnk7hRrXGGV2ECfP14uNh7G3z9UnXIrfCzBsrVc
         TJn1CLBZf5U1jT1L86B/VRSuUTf6i13h7ncdODlq8TzhQVq1PCDcNi0ADLmZXgGNDE/f
         EONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341631; x=1796946431;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hir5VHWgsZZxZvZ3y/2AUYHzEVmfft3uxLhS291+rtI=;
        b=U7jvyjwBWWWO1RssONrYWmj7pgE8vYFhcBQ/FAbfxOpyuqxVrYB7FcXiLMRsJAYUMD
         Ua8EAfv3SGm5tR8kKzGq/xSM1vg9iU8BPGbS/8J04hzk364wQBdKEwUFf6AiUAADKBKI
         S43VBmNOhtuZ8xQIoEZ7DO/+lnjjdugHmeGXn4LorRCaUoII2/rWRv0qXfWoH603AqCy
         bdSRXAXUV8l1lVjIOsRHd8hSj8lw7kReqepsQjsRLdsSKD6JhReYlIK6iuT21OnO7ntX
         v0tIB6cEs5u1WGq7peD4mPCNZ9Qda/K9ffNNXFWRKWagDMBFVOWKNhn4Euj7NY1KT+JN
         et3Q==
X-Gm-Message-State: APuU4Z/aqD63smhRWJ3JurfTVw77uar2YaYj5spYb8PN1KQR7b00rUR5
	naPXHfJlnd2Fq0AwLMRPmUpz6vOV/tV/Iu6to7Qn5l72WwV81+b3CbZmDLbBVL8UmkgI34Nuul5
	pmiLrZqqD1uvzUb1WaclrA7T0oA9FLis=
X-Gm-Gg: AZFdTZfWFU/wscLN8Xiq8BtGtyFoCTQ9TZivj2DnXPMg6Gs96KmdcpCxEVrmLpu3Nch
	jNmVyifQBNk9P0tHOeZSBflPMnrjjFTJ6AJVaMGnHl6ZaKSjGgBSQOEljdjhArgRc0XvEGb8/iF
	iq50Z5brt3uPnRnmvZcg2NqpbL3chMmeUz2d3662ZHo80SYqayqJDnFuXtbC3/ESp93lpwSv+4O
	wYilElT2Iq8GPohK7elNfyWhjKv43q2agB/pmXtdTmI2oUU9eMNC3ZbLdqG5fShzUAkUJD2W+4i
	wNZicZ5a5GgoTBwSwDutTuBPxy0SDvytVpM5Cpybs7uvYe2mBai9yhEHVYVa3dAAjbD9Kmu6pOw
	YhrIKX/YFTxUawZgrzQps4SRCYBoH0x0UX6jrhCCb6lMv3Aur/rGlcQ6a4DqBE1X2MCZnwIQARP
	g+whyw5KIQC0Mz/n+m73LWo2ImxdGbPX33NvoDK6GfU3mvvMtQxPtdrHbsSznbTw==
X-Received: by 2002:a2e:a887:0:b0:3ae:25c8:dca4 with SMTP id
 38308e7fff4ca-3b00451c965mr937951fa.26.1796341631253; Thu, 03 Dec 2026
 15:47:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAJZ8yu0udm=+cdOdxBpReit3LQSAndoT_sgAz2uzd0EMKqd=nA@mail.gmail.com>
 <CABxCQKvHzf4FpystQVpUQLDKijih60YJLkwEw9Z2iSvrVb8Zyw@mail.gmail.com>
In-Reply-To: <CABxCQKvHzf4FpystQVpUQLDKijih60YJLkwEw9Z2iSvrVb8Zyw@mail.gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Fri, 4 Dec 2026 08:46:32 +0900
X-Gm-Features: Aa3M54oXEzHKTJKZfdA66y_SUwnv_Wn6lzP81xCRjyOnZ_KzNwWvg9sTiy1v_Ic
Message-ID: <CABxCQKuHpCWA_--bj7qEtF1jjYO0XFVrHyWvsD5xX=H5jZTzqg@mail.gmail.com>
Subject: Re: Request: Lenovo ISH firmware for ThinkPad T14s 2-in-1 Gen 2 (21YY)
To: Rene Kaesler <rene@kaesler.dev>
Cc: linux-firmware@kernel.org, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	Ryan Jayme <rjayme2@lenovo.com>, Vishnu Sankar <vsankar@lenovo.com>, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rene,

The new ISH firmware for the ThinkPad T14s 2-in-1 Gen 2 is now
available in linux-firmware.

You can check the merge request here:
https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1422

Please test it out when you have a chance and let us know your feedback.

Regards,
Vishnu

On Wed, Nov 25, 2026 at 3:47=E2=80=AFPM Vishnu Sankar <vishnuocv@gmail.com>=
 wrote:
>
> Hi Rene,
>
> Thanks for the detailed analysis and for validating the firmware on
> the T14s 2-in-1 Gen 2.
>
> I=E2=80=99ll look into this on our side. We=E2=80=99ll complete the neces=
sary
> validation/testing and, once that is done, work on releasing the
> appropriate firmware to linux-firmware.
>
> Thanks again for reporting this and for providing the test results.
>
> Regards,
> Vishnu
>
> On Tue, Nov 24, 2026 at 3:33=E2=80=AFPM Rene Kaesler <rene@kaesler.dev> w=
rote:
> >
> > Hi Vishnu,
> >
> > The ThinkPad T14s 2-in-1 Gen 2 (machine type 21YY, Panther Lake) has
> > no matching ISH firmware in linux-firmware. The kernel falls back to
> > the generic intel/ish/ish_ptl.bin, which fails to load, so the
> > accelerometers and gyro are missing and auto-rotate and tablet mode
> > don't work.
> >
> > Kernel log with linux-firmware 20261019 (Fedora 45, kernel 7.3.4):
> >
> > intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_pt=
l.bin
> > intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
> >
> > Expected file name:
> >
> > intel/ish/ish_ptl_53c4ffad_81cd9dbd.bin
> >
> > sys_vendor  =3D LENOVO
> > (crc32 53c4ffad)
> > product_sku =3D LENOVO_MT_21YY_BU_Think_FM_ThinkPad T14s 2-in-1 Gen 2
> > (crc32 81cd9dbd)
> > BIOS        =3D N4UET24W (1.07)
> > ISH PCI ID  =3D 8086:e345, subsystem 17aa:235a
> >
> > As a test, I extracted the OEM image from Lenovo's Windows package for
> > 21YY (n4uss10w.exe, "Intel Integrated Sensor Solution", 2026-04-15):
> >
> > IshHeciExtensionTemplate/FwImage/0004/ishS_SI_7782_sign.bin
> > sha256 9df21980357dd84f269587a9de278bf2172bdc3e21914953007443a930b14c2b
> >
> > Installed under the name above, it loads and works:
> >
> > ISH loader: firmware loaded. size:522752
> > ISH loader: FW base version: 5.8.1.7782
> > ISH loader: FW project version: 1.0.7782.13373
> > hid-sensor-hub ... SENSOR HUB HID v2.00 Device [hid-ishtp 8087:0AC2]
> >
> > accel_3d (x2) and gyro_3d now appear, and screen rotation works in GNOM=
E.
> > Could Lenovo submit this firmware (or the proper release for this
> > model) to linux-firmware, as was done for the X1 Carbon Gen 14 and X1
> > 2-in-1 Gen 11?
> >
> > Thanks,
> > Rene Kaesler
>
>
>
> --
>
> Regards,
>
>       Vishnu Sankar



--=20

Regards,

      Vishnu Sankar
