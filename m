Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68F3606A329
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 06:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3/nj2ZE
Received: by smtp.kernel.org (Postfix)
	id 64AAA1F000CF; Wed, 25 Nov 2026 06:48:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795589316;
	b=nENeTIDW8GXgyX+ObOEwLdR9LVeHjMM9BUqE3VElf9m/toXCbCAUoP+Mm5TiAQe+11ww
	 7kWjah+F5ajbLN9xX6r4jNZgF9hYJlJ/g34b8Bc3NoIEIP+ZNiB3SgeUaL7tuv2j7/g5K
	 5v2CcoMbR4qa+r+9IEVkRMP5j8kCamHNq6fFntHqCnkA2rRi2kcY+a1VQDCHw7+KcCPun
	 FMSN0CEbiffJJo5CBTnczSEbxiEQepQWaQ3fmbtEN7QdUytMIswse7/7lJlaQM5jetl6j
	 7d//37NmRIV+jX2uCWy1mqSWB95hOytP2xkSGq4EB/lX/H1pyRQIoKnjy3LL3P7L32w==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795589316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KCyRqQCtiUm+Ybsy4KKGFLDWes9RYa2jPfdwdDwPZI4=;
	b=t0U+e2kclG9OR56XKI26umixpxyWyfc8zfpPPLG1YK+4uVEmGpOAHGciC6j7dfuv93jL
	 BOMR830XAlSWC0Sw3QQD8GPrfHXG23NrRzYO7yssodTV0c3QMy1eYzX6iDskvEnk+ScXZ
	 ev7oHSPJwkp2uxQa6HymgttDBcPXCB1+15/tVugawAHR0YtQCjRrvrSX4Fy1jgadfnDAJ
	 2dclQ6XsGJP3JMoTkC4Q6OMb6Xfhz+tKhw2B1TQOEXJZyndfFgK6/bgCtd+vTdwt+hghT
	 ZQYjmIDLoF6SpKlh7UwYR/5YjBPNpRiLOFLWYXgnfW31ecfXpWQ/0JggMmA+81geWjg==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t3/nj2ZE";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 752D91F000C0
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 06:48:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3/nj2ZE
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 752D91F000C0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso5357584e87.0
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 22:48:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795589312; cv=none;
        d=google.com; s=arc-20260327;
        b=KljPGeP2aoOnM74g10/SfTdUaTE4S+c2G3xKcBAI26ryzYM96MvZ/moIBYJowDjvoz
         9gOVG2oc3NAMCsOyoMAJViTIeH+7uiddtEo4lWRPzVCuG1GlALZ5V+kxhEYLkK+9AVy7
         /2Lrkxlim5hBhC8yFhD1nB+if+PkAeRYUzFSQT/L7MlFAWJHUOp6d90buZuHtLDdkBsg
         KozSFLtHBuG7Blg9Vv05npgDtGJAQxhUfLXOduQf4v0M7ksAJfQ1tRKsvgaORZ472n08
         i/qBOeG5tXIsGhAi77GVlqExsFHsB3aeis+ZqZNwTwAd4GRfjFmhw/EFBzH/K4NBUCu1
         nn2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KCyRqQCtiUm+Ybsy4KKGFLDWes9RYa2jPfdwdDwPZI4=;
        fh=Zl56LEGnDeXK2yF8vaPot4lNbewlAdKHNp02s6+y+RE=;
        b=sVSDfdzJHdGp3/oJsBE3F9YS3SOMijdfenbRe/f03GSw4ltlkD17HZuogStcj/WblK
         jsxrCW0sVSk267k4IpZktJWbnLuqQDyfCCf0q5+w25vIY/ecd/deL65O7O8Efb9gWf89
         5soJU+odlBXHG11GCk/12az1MtQdUkoP6OtZoWVD0WY1PsPLWpPtyoJvlA4y6BKe1Xo/
         C1t37mee5JCnAveXVO51q2Ua2OvHNdrQMZhxn16owODEYggNxfS/3iLLQySuQS8rbw65
         ldFNHS1KNVFqxseVUCDGyMwVe/V9G2YuIAufGgVy4416O/TpoWL2ZHEt3/VSkWPhjoAI
         7aHQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795589312; x=1796194112; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KCyRqQCtiUm+Ybsy4KKGFLDWes9RYa2jPfdwdDwPZI4=;
        b=t3/nj2ZEwu0Dv2Zj7acjzmvrsMK7QTyx6OCF1q3innSQlptUjFeRkQkCSPVMKG5XCf
         wH/8PL1+TY0zNADH+Cve72a4m/h9/CnQT6AjJGqmevQsjF2eXfhmWU5JUkS3TAPh2tL2
         DJUCxSTJLuv3uktWobuxfLkFWy1C8kqZFkW7o1m20ByV/cRo3FaYangNciH0MgBq0uNL
         EFAwcauBBVDqLzvJjIeze1lPYxQwaIeIWYdDRWHIAORHxZFp7j2J6s13rXSr+il0uezz
         x732gsQklyTaWyatUaptfUdlR8/Ejy3XVD1chhWoMx7CZQAnG4qnLy1m3iByzisAuzsA
         gTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795589312; x=1796194112;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KCyRqQCtiUm+Ybsy4KKGFLDWes9RYa2jPfdwdDwPZI4=;
        b=s91zrKrLHDX0gZu7hYYBpAOycLeHdXk468HD83fomHwwQKLO4aQ/tOrhpc25KMKMy6
         dhBWGQ0yXDcSrtrezawrok1YZEG5xD2KQS0fuSZNpeU9qirtc4MZRY7iSP/McdfLb2du
         xtpYznMDq1HppYylKMBXbFHmd8icgB1uZ7082dEv0moTKM8DJ379PnmUnHtQwyzJ/MKl
         E/YTBrgY0CInpgJyHPnJ2pPl5RJjrFKFgCP7Dy2knUoIIcKXt8F8wBSz9MFCI9weziXK
         Isrsw2nn6X8lNIKgh/38Ul+gqO7JjEgD/itle3DkiaNzLqCqQPbxzypuA3oYzRO+DdQG
         qjFQ==
X-Gm-Message-State: APuU4Z8E5KV1n2gmKCwPVqkgPPhDTi9lzFPHhRF+ya7RgA4Ny25DZOX/
	uae5ru/9C0vxGdCEG17YyZLYg3Sd+LST4GASx+ePEvP6spVeBP4bXom+8mu6p01kThnK0AhT6Us
	UnlkCLiNNX0nKzdRaxMSKwgse7xb2zVQ=
X-Gm-Gg: AZFdTZcgnWkZNBxDCHV97LRnk4fX99+zn3ODLaeP4Yj7LSTvg4LOa1v2FdktWlnxZKl
	iyItSNPQ/q+t8TQGRa7Q4jPtkYYjCqpS+bacHG1ZaKNVROA6r5daTfI/Q014Ih9DaQrKzhQQpPP
	QHBxMIo38w4y1Regxy8u4VXZcPMhKR8Zs8zXIqnnAJxDANTHaho3+41eYlQkXJeoplkoRPzYVCb
	SKltLMJpFugxTG5HSczrsEBUJevm+8OVmCtRhBmE7qcp3HJ9YBZ6HYxUiKjtD1hvTwKm+yn0u6v
	E2PES4sK6K+wDYtYln8Gch9qNsGarTeg+G9aVG45NFqlkoKraF8BOdpmU0MAr/AoG6P8Ou/ha31
	Py59Cto+lE+2uLz09UVg0C7gwK91jfmO6TpcnZwKdZKNxvHCjmlOTKpZsq64/XNsLbMgndS+bR4
	TciPYbiIu9ATzX+pN7rue2ZpE+GupOiz3PlGw9mjUIAgR7JNA=
X-Received: by 2002:a05:6512:3b21:b0:5c1:4c4b:6b2d with SMTP id
 2adb3069b0e04-5c1bc8f0665mr5260492e87.58.1795589311262; Tue, 24 Nov 2026
 22:48:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAJZ8yu0udm=+cdOdxBpReit3LQSAndoT_sgAz2uzd0EMKqd=nA@mail.gmail.com>
In-Reply-To: <CAJZ8yu0udm=+cdOdxBpReit3LQSAndoT_sgAz2uzd0EMKqd=nA@mail.gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Wed, 25 Nov 2026 15:47:52 +0900
X-Gm-Features: Aa3M54oDTiwqT0ic5c17YOZxOc3HMFG57Cx7dgDLk1H8Znbxbqch5PeDSbbKgDc
Message-ID: <CABxCQKvHzf4FpystQVpUQLDKijih60YJLkwEw9Z2iSvrVb8Zyw@mail.gmail.com>
Subject: Re: Request: Lenovo ISH firmware for ThinkPad T14s 2-in-1 Gen 2 (21YY)
To: Rene Kaesler <rene@kaesler.dev>
Cc: linux-firmware@kernel.org, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	Ryan Jayme <rjayme2@lenovo.com>, Vishnu Sankar <vsankar@lenovo.com>, cchen50@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rene,

Thanks for the detailed analysis and for validating the firmware on
the T14s 2-in-1 Gen 2.

I=E2=80=99ll look into this on our side. We=E2=80=99ll complete the necessa=
ry
validation/testing and, once that is done, work on releasing the
appropriate firmware to linux-firmware.

Thanks again for reporting this and for providing the test results.

Regards,
Vishnu

On Tue, Nov 24, 2026 at 3:33=E2=80=AFPM Rene Kaesler <rene@kaesler.dev> wro=
te:
>
> Hi Vishnu,
>
> The ThinkPad T14s 2-in-1 Gen 2 (machine type 21YY, Panther Lake) has
> no matching ISH firmware in linux-firmware. The kernel falls back to
> the generic intel/ish/ish_ptl.bin, which fails to load, so the
> accelerometers and gyro are missing and auto-rotate and tablet mode
> don't work.
>
> Kernel log with linux-firmware 20261019 (Fedora 45, kernel 7.3.4):
>
> intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_ptl.=
bin
> intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
>
> Expected file name:
>
> intel/ish/ish_ptl_53c4ffad_81cd9dbd.bin
>
> sys_vendor  =3D LENOVO
> (crc32 53c4ffad)
> product_sku =3D LENOVO_MT_21YY_BU_Think_FM_ThinkPad T14s 2-in-1 Gen 2
> (crc32 81cd9dbd)
> BIOS        =3D N4UET24W (1.07)
> ISH PCI ID  =3D 8086:e345, subsystem 17aa:235a
>
> As a test, I extracted the OEM image from Lenovo's Windows package for
> 21YY (n4uss10w.exe, "Intel Integrated Sensor Solution", 2026-04-15):
>
> IshHeciExtensionTemplate/FwImage/0004/ishS_SI_7782_sign.bin
> sha256 9df21980357dd84f269587a9de278bf2172bdc3e21914953007443a930b14c2b
>
> Installed under the name above, it loads and works:
>
> ISH loader: firmware loaded. size:522752
> ISH loader: FW base version: 5.8.1.7782
> ISH loader: FW project version: 1.0.7782.13373
> hid-sensor-hub ... SENSOR HUB HID v2.00 Device [hid-ishtp 8087:0AC2]
>
> accel_3d (x2) and gyro_3d now appear, and screen rotation works in GNOME.
> Could Lenovo submit this firmware (or the proper release for this
> model) to linux-firmware, as was done for the X1 Carbon Gen 14 and X1
> 2-in-1 Gen 11?
>
> Thanks,
> Rene Kaesler



--=20

Regards,

      Vishnu Sankar
