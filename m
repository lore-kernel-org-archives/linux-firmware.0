Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E97606A31F
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JApeBA0S
Received: by smtp.kernel.org (Postfix)
	id 716A71F000CA; Thu, 31 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798733163;
	b=lxjetWNvpXoL4faJFtxOUzQBpJKEm1QvEwduz1Oo01t4HUMDOoL4sH+PQIddl3UwCJ/c
	 JbDKpW8TlvTMFk3p+cYGOCsqkcYDx2xxXuhmr0BMzSQJJompc6pQol2UpT99zm/0rGaig
	 tJerXkqS/M/7mxkUJ16hX/I5s4gQJ0Z3lA+1oSGp+AZ4azAj6HmK7eeSwSW38jxO9sKIy
	 SMQf57IcMXj7FT7LzusOQ10OVhUCt8rICTEKrkp+UNCbZo1t6MDvcGhjeiye5CG3771KC
	 8/ejGrtZktKWgGi3Kahn+tvyfV9uxvLMULmFJfo0OuexawhfDu69SJ/iHnkzTgOmp+g==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+09V5XXdhmBhsgxb1cuc5Ly1y8ipQ/j+AL/oPiOus5o=;
	b=Kc1aGmqhxfqm4M9Tud+G0dseV8xx7h75G6gLMlJKqVgYwb1YDKhbDJu/SvrjD5kTEcIP
	 B4bsfLAau4FwB804hCkivMTFfZQMrHDq12roRYovjdr6xKQLWyLC2LnEkddQMeMdha2p7
	 wzMhhZ2KKQl+ZlVGgC2rrlHCKdGn2eya8W2gY7J73GfvrPMsbRPc/I5KYxSUdjS6yPwQJ
	 srBRO5KskAjl2TX44WQ8w70Jg9PIQ0DNaisCdWBwPOGZMdup0wBTcLs2yLqM/qEAwOOHn
	 m17tq1jdDyzMJ2wcEC1r64yuI/SBqHOz4FKGXOzt2XMGTufAbzmv70M4dpFPN2s9pnQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JApeBA0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E3F21F000C4
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9E3F21F000C4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JApeBA0S
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566cf8359cso1259998766b.0
        for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 08:06:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798733161; cv=none;
        d=google.com; s=arc-20260327;
        b=SIwGB2ssgyIcRCzKAKkjSRu02u9LEzI88Vhu9ZG5a0MmwarG45T2y/t1AQlqfZlw4l
         0Xe48c9BzPV4mOWqkOcmUhy2mT47LW7EXQPOYV/gh4zlxOu+TgU4ozLLyymDxWQzWURT
         mB/Ktd1yB4bHGOo3n6/R2EYFYYnHcfeL0F7SJ7ZmjkTXHmrGz6b4zaa18zAv6HOXLQFe
         eGVKQHgj4/jhiG6KLT3uIB070+NdFejLQC5InhRYymBSZWqgl8LK9YL8rjSP5kvEJHCm
         gheidbCg7dxzEmwvN40MeDd8SmaSUnyrhUlRn7vgIpJWPhWi66YwdWQGxpLY/8XAApYq
         AJ3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=+09V5XXdhmBhsgxb1cuc5Ly1y8ipQ/j+AL/oPiOus5o=;
        fh=44QCSZgycMiMnoHIhCvUjFwxeKCAaWr/eN5FyxZ6RbM=;
        b=Ao1cMX2ngbvuaoW1h25unZmWTJo1e6ZBAR518OAASS2aBtYd6IEuTLVVpQa7AgAmQ+
         Tklxsm9L2FsM86e5SztUNOsZTroRIstbQb5caRNfjaiY8LyhjQRCfrztlwyyNHjbvBjc
         Qy5ePoVBQhZMIZAhGiljy6pVrX5TbuEs5uqrmWbyQHM4PA2VIzDDJoNoSIsQZBTNgfzu
         28lHTS157TV0AwI2LGtTOFg+Ar6CbH9DUjTpNqDJhIkQgQn+w3ATiQMPRAV4B5j4HT0B
         98pgaalGR1gUmE/f5FiYdR3crdaC4EouepP2b4V1K08EPyNNHA/9Zg0ThXAI+wHs+jwU
         HhYw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733161; x=1799337961; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+09V5XXdhmBhsgxb1cuc5Ly1y8ipQ/j+AL/oPiOus5o=;
        b=JApeBA0SkZMzEho0ie4Q5xH3iCtHZ04LMFQhcFCF/x6NwTAKaO3a12DBt0V77NrezZ
         iEbf+S0NqWluKBuz72scIbUBsCk3VfeeF4gSXNRSmHEl9CA5Bsmihd3QXnQvupfVXqe3
         pGbXUujWAV0RvIw6M5GCyQSEqMDrhEMrIn9izG894q2scG3DoUokCK+B3SKLUAzEeoxL
         W4EgBFMgP99EPvnb+BD5XLsig67RqwDU8Xo8H5eH0qaU4n2+KX7Hi8WXzAMpQgJI3o0m
         uyCHoN9BiePGI3N9cfJ/ZPGMdbVvGNQAyczUp3lUJmK8naxXj42iVKlEPk/SbNl/r8J1
         /evQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733161; x=1799337961;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+09V5XXdhmBhsgxb1cuc5Ly1y8ipQ/j+AL/oPiOus5o=;
        b=XgS7KdkoLMD1/i+fgM3ywR+E43DSbUHjhdNbd1oThjyGt4TAN0zXoY0d0oIXweO7ui
         JYkvZaiBpiUUX/fl29bADV+MS81xQ9sGvJynL5LYbntpONhWCSWBDkZMp7imD3yqHm/C
         BU5xvar4OtGmVAoLOLIA3uUlQLXUd70UIWEZJFKiyECLanNCWAqgU/TO4mZMs9ko4K1N
         bLGpJ81Je1ipuxsYm86o9n702QJrr7rZchkutDWHdai+pmxDK9Q7IZzA3BJxCckZ8kxH
         VVYNkQe0O+QKjGfJUs/qL89HXuteIZ/YbwFO/CBokJTsuTbxNKTbtg5A2WnwdPvmZvQa
         AhfA==
X-Forwarded-Encrypted: i=1; AL+hErEzAR6Vv93D+pqazejsuTGT47nlEqAvrElM7UICK6AjBz7DcqS2M9ZSddzkX1ccg/itTWWBInb5MnKekCrH5w==@kernel.org
X-Gm-Message-State: AB4q+uHVD9PI9FNiMzsJuna+/HKmRAxb9lQEcf/5SGoJu2Ey1+0NHRHz
	kH1dM0ewgq1ToAsTffXZ+84r5z2ISJSI9P+cADl/Ci/MOHH71HPFeBZ69pNsHd+XGAnqHPOusVJ
	b0YI5CzQVgjLpVw2iyqqPJXHdeFRmvxZpZxeZ
X-Gm-Gg: AZFdTZftG2c8/cREpkp9d1hznbGTthYcOYH1J0qYNOPEFJn+2vThQVjqb3rQsiZ/Km7
	hbIxayYM5Psr84KpNUMU3Knr8qn5MRhFrB/i9KXS8N2dUJGUKsIeziE0s1S+s605ty5FW4qa/2J
	EXxEAzDXMKKNBga7T71u1HBzYNtHAYAvMrD/9ebn8H8GNqZLuw7gH7DN2Wb02hge8wGTOWklUEC
	sxc4NZsLidx9ZPYngSF9DT4cvnxW4l1X7EhQ9j9U3GDcUsqa2ujGTNSG6CeEh8UySd7q9pQDN7r
	p06do9snQmdKix2eW8SiIVmYiQQX19U6FYNA94lJqvOnlxXRV2TKvbveg+UMxRz++hEJcTPbxHF
	1cO7m7aF2oP+NhQsuO4SnFkv7O7aoInaFiTHokgfGsETbvSR5crrGmA4=
X-Received: by 2002:a17:907:3f9f:b0:c59:9ae2:bd7 with SMTP id
 a640c23a62f3a-c59ea80eda2mr1976236866b.28.1798733160466; Thu, 31 Dec 2026
 08:06:00 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 11:05:59 -0500
In-Reply-To: <84f818178ac38a744dae8fe7a7e48798fb8a939a.camel@gmail.com>
References: <CAN0v7AqCZQYZB=oz8kZiAtEeEynBXRQydwi4gb3jVQ9pGp1HGA@mail.gmail.com>
	 <2ea54ab4-8cdd-4cca-9f52-11601be52075@slotpi16m08> <84f818178ac38a744dae8fe7a7e48798fb8a939a.camel@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Eser KUBALI <lxldev.contact@gmail.com>
Date: Thu, 31 Dec 2026 11:05:59 -0500
X-Gm-Features: Aa3M54qA3I8dS6nAuQa6ygPwACZWPc29jGjqJTyenZ6Pj1Xk4PWoOpaHT3dDmqY
Message-ID: <CAN0v7ArEJTEG3B2zNSGKT+kbUhA_DFg6z9cPssMDYZXwvZgPwQ@mail.gmail.com>
Subject: Re: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM Panther
 Lake ISH firmware
To: cymirk874@gmail.com
Cc: sergey@kostrukov.com, linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="000000000000134bcb0663f033d0"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000134bcb0663f033d0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Craig,

Thank you for the additional validation on the ROG Zephyrus Duo GX651AR.
Confirming the same image hash and the accelerometer, ambient light and
hinge sensors on a different ASUS Panther Lake product makes the case for
an authorized upstream submission much stronger.

Best regards,
Eser KUBALI

On Wed, Dec 30, 2026 at 9:16 PM Craig Chessher <cymirk874@gmail.com> wrote:

> I can provide additional validation of this ASUS Panther Lake ISH
> firmware on another ASUS product: the ROG Zephyrus Duo GX651AR.
>
> System information:
> - Manufacturer: ASUS
> - Product: ROG Zephyrus Duo GX651AR
> - Board: GX651AR
> - BIOS: GX651AR.310
> - Intel ISH PCI ID: 8086:e345
> - Fedora 45, kernel 7.3.10-300.fc45.x86_64
>
> Firmware validation:
>
> My system successfully loads the ASUS ISH firmware image discussed in
> this thread.
>
> Kernel log:
> ```
> ISH loader: load firmware: intel/ish/ish_ptl.bin
> ISH loader: firmware loaded. size:477696
> ISH loader: FW base version: 5.8.1.7779
> ISH loader: FW project version: 52.7779.18.13177
> ```
>
> SHA256:
> ```
> e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060
> ```
>
> I also verified that the firmware embedded in my initramfs has the same
> SHA256.
>
> The local firmware file is not owned by a Fedora RPM. I have not
> independently established its original installation provenance, but its
> contents match the ASUS image identified in this discussion.
>
> Sensor validation:
>
> With this firmware loaded, my GX651AR exposes the following IIO
> devices:
> - accel_3d
> - als
> - hinge
>
> The hinge device exposes three labeled channels:
> - hinge
> - screen
> - keyboard
>
> The hinge support uses the hid_sensor_custom and
> hid_sensor_custom_intel_hinge kernel modules.
>
> DMI information:
> ```
> sys_vendor: ASUS
> product_family: ROG Zephyrus Duo
> product_name: ROG Zephyrus Duo GX651AR
> product_sku: (empty)
> ```
>
> This provides additional validation of the ASUS ISH firmware on a
> different Panther Lake product family.
>
> Would ASUS and/or Intel be able to arrange an authorized upstream
> submission of this firmware and confirm support for the GX651AR?
>
> I am not attaching or redistributing the firmware binary because I have
> not verified redistribution authorization.
>
>
> On Thu, 2026-12-24 at 12:24 +0700, Sergey Kostrukov wrote:
> > Confirmed on another ASUS Zenbook S14 UX5406AA (Core Ultra 9 386H,
> > BIOS 309, Arch Linux 7.3.9-arch1-1).
> >
> > With the same ASUS firmware image, the IIO als device appears and
> > iio-sensor-proxy reports changing lux readings.
> >
> > Thanks,
> > Sergey
> >
> > ----- Original message -----
> > From: lxldev.contact@gmail.com
> > To: linux-firmware@kernel.org
> > Cc: srinivas.pandruvada@linux.intel.com
> > Subject: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM
> > Panther Lake ISH firmware
> > Date: 2026-12-13T07:19:38-08:00
> >
> > Hello,
> >
> > I would like to report a missing OEM-specific Intel ISH firmware
> > image
> > for the ASUS Zenbook S14 UX5406AA and request an authorized upstream
> > submission.
> >
> > System:
> >   ASUS Zenbook S14 UX5406AA, Intel Core Ultra 9 386H (Panther Lake)
> >   BIOS UX5406AA.310
> >   Arch Linux, kernel 7.3.8-arch1-1
> >   linux-firmware-intel 20261124-1
> >   Intel ISH PCI ID 8086:e345, address 0000:00:12.0
> >   DMI sys_vendor: ASUS
> >   DMI product_name: Zenbook S14 UX5406AA
> >   DMI board_name: UX5406AA
> >
> > Before:
> >   intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
> > intel/ish/ish_ptl.bin
> >   intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
> >
> > The error repeats three times.
> >
> > I downloaded ASUS's Intel Integrated Sensor Solution Driver 5.8.62.0
> > from the official model-specific support page:
> >
> https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbook-s-14-ux5406=
/helpdesk_download?model2Name=3DUX5406AA
> >
> > Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe
> > I verified its SHA256 against ASUS's published value, extracted the
> > PE
> > resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded
> > archive
> > without executing the Windows installer.
> >
> > The extension INF selects the following PTL image:
> > IshHeciExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_
> > 5.8.1.7779_V0018.bin
> >
> > Image SHA256:
> > e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060
> >
> > I installed this image locally as:
> > /usr/lib/firmware/updates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
> >
> > After reboot:
> >   intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
> > intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
> >   intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded.
> > size:477696
> >   intel_ish_ipc 0000:00:12.0: ISH loader: FW base version: 5.8.1.7779
> >   intel_ish_ipc 0000:00:12.0: ISH loader: FW project version:
> > 52.7779.18.13177
> >
> > The ISH HID sensor hub enumerated and its ambient light sensor (als)
> > appeared under /sys/bus/iio/devices. iio-sensor-proxy 3.9
> > successfully
> > reported changing light readings (approximately 12.6=E2=80=9314.1 lux).
> >
> > Would Intel and/or ASUS be able to arrange an authorized submission
> > of
> > this image with the appropriate redistribution license and
> > model-specific firmware name?
> >
> > I am not attaching or redistributing the firmware binary, since I
> > have
> > not verified redistribution authorization. This is a request/report,
> > not a firmware patch. I have not tested other models or an unmodified
> > upstream mainline kernel.
> >
> > This report was prepared with AI assistance; the device logs and
> > local
> > test results are from my actual hardware.
> >
> > Best regards,
> > Eser Kubali
> >

--000000000000134bcb0663f033d0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi Craig,<br><br>Thank you for the additional validation =
on the ROG Zephyrus Duo GX651AR. Confirming the same image hash and the acc=
elerometer, ambient light and hinge sensors on a different ASUS Panther Lak=
e product makes the case for an authorized upstream submission much stronge=
r.<br><br>Best regards,<br>Eser KUBALI</div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 30,=
 2026 at 9:16 PM Craig Chessher &lt;<a href=3D"mailto:cymirk874@gmail.com">=
cymirk874@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">I can provide additional validation of this ASUS Panther=
 Lake ISH<br>
firmware on another ASUS product: the ROG Zephyrus Duo GX651AR.<br>
<br>
System information:<br>
- Manufacturer: ASUS<br>
- Product: ROG Zephyrus Duo GX651AR<br>
- Board: GX651AR<br>
- BIOS: GX651AR.310<br>
- Intel ISH PCI ID: 8086:e345<br>
- Fedora 45, kernel 7.3.10-300.fc45.x86_64<br>
<br>
Firmware validation:<br>
<br>
My system successfully loads the ASUS ISH firmware image discussed in<br>
this thread.<br>
<br>
Kernel log:<br>
```<br>
ISH loader: load firmware: intel/ish/ish_ptl.bin<br>
ISH loader: firmware loaded. size:477696<br>
ISH loader: FW base version: 5.8.1.7779<br>
ISH loader: FW project version: 52.7779.18.13177<br>
```<br>
<br>
SHA256:<br>
```<br>
e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060<br>
```<br>
<br>
I also verified that the firmware embedded in my initramfs has the same<br>
SHA256.<br>
<br>
The local firmware file is not owned by a Fedora RPM. I have not<br>
independently established its original installation provenance, but its<br>
contents match the ASUS image identified in this discussion.<br>
<br>
Sensor validation:<br>
<br>
With this firmware loaded, my GX651AR exposes the following IIO<br>
devices:<br>
- accel_3d<br>
- als<br>
- hinge<br>
<br>
The hinge device exposes three labeled channels:<br>
- hinge<br>
- screen<br>
- keyboard<br>
<br>
The hinge support uses the hid_sensor_custom and<br>
hid_sensor_custom_intel_hinge kernel modules.<br>
<br>
DMI information:<br>
```<br>
sys_vendor: ASUS<br>
product_family: ROG Zephyrus Duo<br>
product_name: ROG Zephyrus Duo GX651AR<br>
product_sku: (empty)<br>
```<br>
<br>
This provides additional validation of the ASUS ISH firmware on a<br>
different Panther Lake product family.<br>
<br>
Would ASUS and/or Intel be able to arrange an authorized upstream<br>
submission of this firmware and confirm support for the GX651AR?<br>
<br>
I am not attaching or redistributing the firmware binary because I have<br>
not verified redistribution authorization.<br>
<br>
<br>
On Thu, 2026-12-24 at 12:24 +0700, Sergey Kostrukov wrote:<br>
&gt; Confirmed on another ASUS Zenbook S14 UX5406AA (Core Ultra 9 386H,<br>
&gt; BIOS 309, Arch Linux 7.3.9-arch1-1).<br>
&gt; <br>
&gt; With the same ASUS firmware image, the IIO als device appears and<br>
&gt; iio-sensor-proxy reports changing lux readings.<br>
&gt; <br>
&gt; Thanks,<br>
&gt; Sergey<br>
&gt; <br>
&gt; ----- Original message -----<br>
&gt; From: <a href=3D"mailto:lxldev.contact@gmail.com">lxldev.contact@gmail=
.com</a><br>
&gt; To: <a href=3D"mailto:linux-firmware@kernel.org">linux-firmware@kernel=
.org</a><br>
&gt; Cc: <a href=3D"mailto:srinivas.pandruvada@linux.intel.com">srinivas.pa=
ndruvada@linux.intel.com</a><br>
&gt; Subject: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM<br>
&gt; Panther Lake ISH firmware<br>
&gt; Date: 2026-12-13T07:19:38-08:00<br>
&gt; <br>
&gt; Hello,<br>
&gt; <br>
&gt; I would like to report a missing OEM-specific Intel ISH firmware<br>
&gt; image<br>
&gt; for the ASUS Zenbook S14 UX5406AA and request an authorized upstream<b=
r>
&gt; submission.<br>
&gt; <br>
&gt; System:<br>
&gt; =C2=A0 ASUS Zenbook S14 UX5406AA, Intel Core Ultra 9 386H (Panther Lak=
e)<br>
&gt; =C2=A0 BIOS UX5406AA.310<br>
&gt; =C2=A0 Arch Linux, kernel 7.3.8-arch1-1<br>
&gt; =C2=A0 linux-firmware-intel 20261124-1<br>
&gt; =C2=A0 Intel ISH PCI ID 8086:e345, address 0000:00:12.0<br>
&gt; =C2=A0 DMI sys_vendor: ASUS<br>
&gt; =C2=A0 DMI product_name: Zenbook S14 UX5406AA<br>
&gt; =C2=A0 DMI board_name: UX5406AA<br>
&gt; <br>
&gt; Before:<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:<br>
&gt; intel/ish/ish_ptl.bin<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10<br>
&gt; <br>
&gt; The error repeats three times.<br>
&gt; <br>
&gt; I downloaded ASUS&#39;s Intel Integrated Sensor Solution Driver 5.8.62=
.0<br>
&gt; from the official model-specific support page:<br>
&gt; <a href=3D"https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbo=
ok-s-14-ux5406/helpdesk_download?model2Name=3DUX5406AA">https://www.asus.co=
m/us/laptops/for-home/zenbook/asus-zenbook-s-14-ux5406/helpdesk_download?mo=
del2Name=3DUX5406AA</a><br>
&gt; <br>
&gt; Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe<br>
&gt; I verified its SHA256 against ASUS&#39;s published value, extracted th=
e<br>
&gt; PE<br>
&gt; resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded<br>
&gt; archive<br>
&gt; without executing the Windows installer.<br>
&gt; <br>
&gt; The extension INF selects the following PTL image:<br>
&gt; IshHeciExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_<=
br>
&gt; 5.8.1.7779_V0018.bin<br>
&gt; <br>
&gt; Image SHA256:<br>
&gt; e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060<br>
&gt; <br>
&gt; I installed this image locally as:<br>
&gt; /usr/lib/firmware/updates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin<br>
&gt; <br>
&gt; After reboot:<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:<br>
&gt; intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded.<br>
&gt; size:477696<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: FW base version: 5.8.1.=
7779<br>
&gt; =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: FW project version:<br>
&gt; 52.7779.18.13177<br>
&gt; <br>
&gt; The ISH HID sensor hub enumerated and its ambient light sensor (als)<b=
r>
&gt; appeared under /sys/bus/iio/devices. iio-sensor-proxy 3.9<br>
&gt; successfully<br>
&gt; reported changing light readings (approximately 12.6=E2=80=9314.1 lux)=
.<br>
&gt; <br>
&gt; Would Intel and/or ASUS be able to arrange an authorized submission<br=
>
&gt; of<br>
&gt; this image with the appropriate redistribution license and<br>
&gt; model-specific firmware name?<br>
&gt; <br>
&gt; I am not attaching or redistributing the firmware binary, since I<br>
&gt; have<br>
&gt; not verified redistribution authorization. This is a request/report,<b=
r>
&gt; not a firmware patch. I have not tested other models or an unmodified<=
br>
&gt; upstream mainline kernel.<br>
&gt; <br>
&gt; This report was prepared with AI assistance; the device logs and<br>
&gt; local<br>
&gt; test results are from my actual hardware.<br>
&gt; <br>
&gt; Best regards,<br>
&gt; Eser Kubali<br>
&gt;</blockquote></div>

--000000000000134bcb0663f033d0--
