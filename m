Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18745606A31F
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNumwtjo
Received: by smtp.kernel.org (Postfix)
	id 131D31F000DB; Thu, 31 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798694192;
	b=xK6mPkLnMi3Z6XaSA2BzGPftrylF3nlO0L7NZFVMWOD18QxOTP5WC71tskVdT5O2DsPL
	 rLGjUP51CVNtOynVMmBCXYM6TjH/2do99KmOqNSux2Tt3SSdkna8ZxxLs1PDXFuhtw31C
	 5/L+L7Iq+WVrCrMkGnSofbHU2fV04lS1RTCpqqJjuGsI8SIwWDy0AolpYt9DGlRD3TrF7
	 xy9GeaDnKohXdHxKaewkrCRVgGu+eX23wNvOMh2dt8eZqoi9g/5czp4WQhdKmrQpCDaoD
	 WhEGCqVWLMt0TePvvqtJrgU0cJ5VSL1cQNtTXAzIjopGAm4dUxBkbHUktrbZOb0O/LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798694192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Eb8IzHcZEVTvyUni1uU26wtSF+6kuF6VQnpQc5mTC/E=;
	b=pyD9YcVJiEAsW5sztl4KTwkcHdyF6GuG+Ur1lYC80F0qB4cl6ryNSVBvLPo13/vFVhGI
	 PrSLg6IzIWwzPLTyONchroiXWlZd1MwNRQWgMONGDkBi22AVGkwM7oLqKXmD1eb1eK/lH
	 zRZ42i9z4B9ETswVEDuauR4H1MN5jfcH8/Og/jL4/EutGAYoePR+fKM8mKJvoPNbvMB/r
	 bZJuwslbEfD95nWv80nIuieFPJfWiwEolPzAJtzw9LDTHCYg32F3rRkCXXAnzXNV1MZhF
	 4lSaoxofpliw2al92z6BsQCpw28EMRSoW/aEjjapge6PxXCmeI/vRr9pBC2peci4IeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNumwtjo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7608F1F000DA
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 05:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7608F1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNumwtjo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13234161eec.1
        for <linux-firmware@kernel.org>; Wed, 30 Dec 2026 21:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694190; x=1799298990; darn=kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Eb8IzHcZEVTvyUni1uU26wtSF+6kuF6VQnpQc5mTC/E=;
        b=JNumwtjoeabQoTKvN+IQnv4v7eb2f43t6R5qp8MrP5tYvafhevrWmSMJbfH52ljjv6
         tBO7BomndBHXUJKrsKPYPJLJIFwr9GnRMhfrxsFtXVqfeOjRM8CFnhVoIqSF2LfnTB5x
         VS9AjVzTT9jEgdqfRg60dKbKBrpDnFz/GwjvcBwJaPyviNWnn+FcTfOZ6DTsMWLEMCQZ
         a48Y/e8LTeS1hcuZblTQMK7hme937O56zBbKQhehFIu777ZsHPx4x7uSqCUSEgQ/fyEF
         rAldsIxhZsHOPA6jbkG6nBY8Xgg1uYlozFLrpBi3gaB3Ktf62Mhmak11hW43UKGEn0cO
         hSbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694190; x=1799298990;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eb8IzHcZEVTvyUni1uU26wtSF+6kuF6VQnpQc5mTC/E=;
        b=ekoyv6UA0HhomiiJpnBBZXJzjC62kZaau9/XMUDeZrsN4QX8iCvxbX4feoe/5SzAxK
         jYSGpyrK13M5mr21oSSlAV3AqB5iOOLrYv0Z5M2Tt4gEYr46mLapT7CK+UnATveKyqoc
         SwavmZ1AGVFJzS8X7Jj5R4k1rtFEKP5J7tiRTME983AXloaM52t/6HEVyi50zGC5aIRW
         S1WrPHcMGej89VztlZIZwSK95NeE5FPrIr5kBAwI2qimulEXlIWcGVuW04kZfjOsNhtG
         VgDjihlrGrxIACO0j+yHQoM+bnUtcBe3Ofo5JJUYtyagCp/6H4h3lOlyMRDxN+EHX5Rx
         QMEA==
X-Forwarded-Encrypted: i=1; AL+hErHQVUTVOIG1lDctD66il0D8q+J7Ds8exJia5l+nTOr+8C62thZg2sxnHgBiyFBsjlFVEW9Fqu21pw1+wjD6bQ==@kernel.org
X-Gm-Message-State: AB4q+uECfWgw9KafOT5HQhfVzP+sJescEVuvqa6mPSUaBEwzl6t+RSEl
	/FyQjreKq9VuUxWBSvtgHmYXqNkMi/1JaO04IhqQSFeL+J1XlJAAuHrZGaT10TzE
X-Gm-Gg: AZFdTZeYQJaO5ikct3Nyp20WmUFUcLDq+JAl5OVyHJL2g3WgUj+rbJdIIwmnZFaB6o2
	+9zf6y2M7Chx3iMUtrnBNiH4GrWIFmnuHsAll0PZj1ZOOXu96nbapsc57FWchH6ofCqEKyPXiFj
	VZnlBM6IJHaU2t+VBkKLZqAVbw7NQSuyrfGcj4AlfQZPkhECviDDE4gvkcPjmIg5RbT/vo4l1XD
	/R51I7nwrkD5VYEWiMsz/oFg/yYfGEIemWUh7NsQTywjSwJFLD3Zre/BtW+QVPZtjAbULxNBCrL
	4YzC0DWBmEtcii4lMqq3H8wZ9kJn9Jb+7xDlIsAI39CIvj8eLwm8CVHZBhKBSXCfxd9w+VK1kms
	GZYFdwp5gkpQ1BxAMc/bGCn54VpKzweEQN7Txhkj9ire+jJhu0QQN3um3EesJSEe60pxad5NC96
	9T/X0OjUqvwISqgNrITBYxuf7tmObf/mj4+0Af3xjiQIUeOtGgJs91ZLwk1Bhl+gipFp51wkG9Z
	Rg3AG58BzU1MxzUopX/fLkkzS/UcJ+71Tm1oPDaKBXDH4Tt4O3tuVbY6F2lCkasCSgZODKZllvz
	LmWSJtZSfGoleVIum0GE/hOoY59oLsui7YXiOyN7QIUdHlBhTJ9JJxJnVdE=
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr42267162eec.18.1798694190238;
        Wed, 30 Dec 2026 21:16:30 -0800 (PST)
Received: from ?IPv6:2601:204:cd80:e00::2994? ([2601:204:cd80:e00::2994])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm104277723c88.1.2026.12.30.21.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:16:29 -0800 (PST)
Message-ID: <84f818178ac38a744dae8fe7a7e48798fb8a939a.camel@gmail.com>
Subject: Re: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM
 Panther Lake ISH firmware
From: Craig Chessher <cymirk874@gmail.com>
To: Sergey Kostrukov <sergey@kostrukov.com>, lxldev.contact@gmail.com, 
	linux-firmware@kernel.org
Cc: srinivas.pandruvada@linux.intel.com
Date: Wed, 30 Dec 2026 21:16:28 -0800
In-Reply-To: <2ea54ab4-8cdd-4cca-9f52-11601be52075@slotpi16m08>
References: 
	<CAN0v7AqCZQYZB=oz8kZiAtEeEynBXRQydwi4gb3jVQ9pGp1HGA@mail.gmail.com>
	 <2ea54ab4-8cdd-4cca-9f52-11601be52075@slotpi16m08>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I can provide additional validation of this ASUS Panther Lake ISH
firmware on another ASUS product: the ROG Zephyrus Duo GX651AR.

System information:
- Manufacturer: ASUS
- Product: ROG Zephyrus Duo GX651AR
- Board: GX651AR
- BIOS: GX651AR.310
- Intel ISH PCI ID: 8086:e345
- Fedora 45, kernel 7.3.10-300.fc45.x86_64

Firmware validation:

My system successfully loads the ASUS ISH firmware image discussed in
this thread.

Kernel log:
```
ISH loader: load firmware: intel/ish/ish_ptl.bin
ISH loader: firmware loaded. size:477696
ISH loader: FW base version: 5.8.1.7779
ISH loader: FW project version: 52.7779.18.13177
```

SHA256:
```
e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060
```

I also verified that the firmware embedded in my initramfs has the same
SHA256.

The local firmware file is not owned by a Fedora RPM. I have not
independently established its original installation provenance, but its
contents match the ASUS image identified in this discussion.

Sensor validation:

With this firmware loaded, my GX651AR exposes the following IIO
devices:
- accel_3d
- als
- hinge

The hinge device exposes three labeled channels:
- hinge
- screen
- keyboard

The hinge support uses the hid_sensor_custom and
hid_sensor_custom_intel_hinge kernel modules.

DMI information:
```
sys_vendor: ASUS
product_family: ROG Zephyrus Duo
product_name: ROG Zephyrus Duo GX651AR
product_sku: (empty)
```

This provides additional validation of the ASUS ISH firmware on a
different Panther Lake product family.

Would ASUS and/or Intel be able to arrange an authorized upstream
submission of this firmware and confirm support for the GX651AR?

I am not attaching or redistributing the firmware binary because I have
not verified redistribution authorization.


On Thu, 2026-12-24 at 12:24 +0700, Sergey Kostrukov wrote:
> Confirmed on another ASUS Zenbook S14 UX5406AA (Core Ultra 9 386H,
> BIOS 309, Arch Linux 7.3.9-arch1-1).
>=20
> With the same ASUS firmware image, the IIO als device appears and
> iio-sensor-proxy reports changing lux readings.
>=20
> Thanks,
> Sergey
>=20
> ----- Original message -----
> From: lxldev.contact@gmail.com
> To: linux-firmware@kernel.org
> Cc: srinivas.pandruvada@linux.intel.com
> Subject: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM
> Panther Lake ISH firmware
> Date: 2026-12-13T07:19:38-08:00
>=20
> Hello,
>=20
> I would like to report a missing OEM-specific Intel ISH firmware
> image
> for the ASUS Zenbook S14 UX5406AA and request an authorized upstream
> submission.
>=20
> System:
> =C2=A0 ASUS Zenbook S14 UX5406AA, Intel Core Ultra 9 386H (Panther Lake)
> =C2=A0 BIOS UX5406AA.310
> =C2=A0 Arch Linux, kernel 7.3.8-arch1-1
> =C2=A0 linux-firmware-intel 20261124-1
> =C2=A0 Intel ISH PCI ID 8086:e345, address 0000:00:12.0
> =C2=A0 DMI sys_vendor: ASUS
> =C2=A0 DMI product_name: Zenbook S14 UX5406AA
> =C2=A0 DMI board_name: UX5406AA
>=20
> Before:
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
> intel/ish/ish_ptl.bin
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10
>=20
> The error repeats three times.
>=20
> I downloaded ASUS's Intel Integrated Sensor Solution Driver 5.8.62.0
> from the official model-specific support page:
> https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbook-s-14-ux5406=
/helpdesk_download?model2Name=3DUX5406AA
>=20
> Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe
> I verified its SHA256 against ASUS's published value, extracted the
> PE
> resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded
> archive
> without executing the Windows installer.
>=20
> The extension INF selects the following PTL image:
> IshHeciExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_
> 5.8.1.7779_V0018.bin
>=20
> Image SHA256:
> e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060
>=20
> I installed this image locally as:
> /usr/lib/firmware/updates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
>=20
> After reboot:
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
> intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded.
> size:477696
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: FW base version: 5.8.1.777=
9
> =C2=A0 intel_ish_ipc 0000:00:12.0: ISH loader: FW project version:
> 52.7779.18.13177
>=20
> The ISH HID sensor hub enumerated and its ambient light sensor (als)
> appeared under /sys/bus/iio/devices. iio-sensor-proxy 3.9
> successfully
> reported changing light readings (approximately 12.6=E2=80=9314.1 lux).
>=20
> Would Intel and/or ASUS be able to arrange an authorized submission
> of
> this image with the appropriate redistribution license and
> model-specific firmware name?
>=20
> I am not attaching or redistributing the firmware binary, since I
> have
> not verified redistribution authorization. This is a request/report,
> not a firmware patch. I have not tested other models or an unmodified
> upstream mainline kernel.
>=20
> This report was prepared with AI assistance; the device logs and
> local
> test results are from my actual hardware.
>=20
> Best regards,
> Eser Kubali
>=20
