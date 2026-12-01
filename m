Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B194606A322
	for <linux-firmware@archiver.kernel.org>; Tue,  1 Dec 2026 19:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYBizQu5
Received: by smtp.kernel.org (Postfix)
	id 81D491F0089B; Tue,  1 Dec 2026 19:02:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796151761;
	b=mPLPH0KLYiDlvKLDx7f7nO/5GJ1wIymdPT4var+P47yWoMJCWbDEhvb1Er7Wr5cNj4ac
	 EeWoYytTDuEUWh99slWcjTEZrYqJ2h+yqiZzgE5NZDVc0/aAY1tn4tbV5Pp9OcszndTzS
	 EXQQwy0dCAUrZYSJAoUtCF5bj6uWu8Oey1Or+Hgf0xTQm25LSbCiMiaSJP80G4+s73liS
	 +v+VEbHrxkae7+IL2ZhLdYIEDQveqBe4NXpDr4k4DgYr9ZCNpndxjEItemfPqrjDzUtgV
	 CSNbUOsd0nLzDVJjorASGtlQRY9YmueZoe3Rc7S9JRHoB/MKuizX6cP8tCHOHQNXPCg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796151761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=gI8YPmm2Yhp6hl6wq7/A+uMDFqLkyDC7Rm4VXkg5O6M=;
	b=vsaAajz1iU0aYqBdGUVc7fG8jbTQVrptt9suK1RlGeraJoUKI0NYoohJOetwrcBKzYo0
	 el6IlJI6PdgNUZH6e0oiuyV9qTH4rWm/fS+Sc41IKQPtVV7qK9CODA63EwCB2kUbS8WM9
	 xUqSuq8Au3PEB8TL3qvta6s8FM/tr7Q3tyMV0wwcEpDWY58om8Zb87MM9D1Fvgn+SP8y4
	 Q46K9PajNWGoVmQLkGP1HmFZ0e/n7ke884N9m1hz6v30cOOykOFUdyOirRskwSncK58Lh
	 GsefDS4ryCPoSJw32wrtpsTtZQvHuT4rZuRhbylavLcYfX1ybNv4A/d49eh4z9uinSA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYBizQu5;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 582891F00925
	for <linux-firmware@kernel.org>; Tue,  1 Dec 2026 19:02:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYBizQu5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 582891F00925
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so18397218a12.1
        for <linux-firmware@kernel.org>; Tue, 01 Dec 2026 11:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151750; cv=none;
        d=google.com; s=arc-20260327;
        b=OAeBAsgc0crrWQhw03XG6nUMFHEu9Ywv3/ChfUdE0x42XIImq5tFadUwhD0VVM1Xet
         QNcpgLzWMH1qb7rEajO9rHqQqxXuHeg7X0FikARLAlPryeYSxOycKdEixE85cYw0TM9t
         92h7CpKw7p/nje+mUS6tbUk67SDXR/FqjeY/oxIoHGGn/ZHy8YiKIYjUq7kAL/aH0i/B
         GhSL6hBCVJWOS5/nK80SQO9C2VxWTlkXdgbaCKh5IbDt4SY/uawOIaa/qOtqE1iTTGJU
         jaVicwwDl/xBHxPEl16lsgMiYNoDWNJPMzX6fUirjuFOY0o2CO2AmCjvI3l7OY7s1WVs
         2G7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gI8YPmm2Yhp6hl6wq7/A+uMDFqLkyDC7Rm4VXkg5O6M=;
        fh=thzlYDAT27MWbzz3if4rQyeooyybPz7D/zeQezHlJZA=;
        b=CkL13pC2fXqPRCmLZ+mvfjVAK1yMIlSccnxej5Hn859kivjj9K68ETuNO/Yw8D9oUs
         mSEXsHl8Vr0r+Yi2dcBXF6L0X3zlGBAT2f0E8nHTpw1QTU12nOwp6obC/qQkXGsFYoUN
         e60FkqVHEOWv1CwQ4JDvuP0rpg58wefoUh5f2JRziqD5w5VOAM0+RUCth5K9MdZ9ZuQq
         umrCR0GY34tR0Cl/aljfZTWFwFwXrwmStqCkoP2o6/DN9kM1eXZWUS7oraxczZSA5dbh
         lYhV/nO4a6QBi+nExTzXJSwCoBPmzv6gYm251O4vk65Ioab57VH+ZyPgrqBAmA9VFGvQ
         sbTw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151750; x=1796756550; darn=kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gI8YPmm2Yhp6hl6wq7/A+uMDFqLkyDC7Rm4VXkg5O6M=;
        b=NYBizQu5ReUtovZf15KSyCvjcqc9H/cbGEwxoSS/j73UMDoNG5060jvZLPa7sOSIJG
         25cT/KibAwm88D4D1F9TRi0vzTJw4O6t0bL3Xs9T3OJxKIo1ZY5A6vAN7xyy9axEiwZe
         /xRuhSPVSMlxHqntDw7ylf5gINC0S6Y5rguWrnm8XOobLW4YdEDVCbCoIs5J+XrKUlPY
         9tSOl58/wiON5G6eVpBcJKPxnbtDpmMj18jMPjRMt0ql1jx7porJIDArQW7i52cQm4xY
         bMStzCuIar59Y8nIz+uJTQbl3gtSA8pjotZaOsX9+JODgq778HQBs5+ztnLLmhO8RbDa
         q9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151750; x=1796756550;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gI8YPmm2Yhp6hl6wq7/A+uMDFqLkyDC7Rm4VXkg5O6M=;
        b=tV+Ey/rLy1MURyINBENlPAQkMZ8bIbE3EJYVOxiVypMMJtOzoeQbxaKuSIiQjhseRB
         rwUdRbG6jnQ97CIe+LvrgLKbMZ+7aQu52SF3DhJVqzCl0318HIwRT0+k/VseJK3agf9q
         1a3bPThuzmqr4yjemToO1hwcd3Qt86STMXHVRHEJRQD4aoQb2IwacUH5mWqbtzwAZubH
         3UwUUSOOktQET3dCaMfH7apdIJSIBGKK3E3bZyivwwwoF/SqtW7yM/1mNrihkS12dryO
         3kMbQXRzFqFySodfq7fJhwSo8Arjr5qXP/osSaJt0BhradmXnJqBFBJiaDJqxOtY2DCm
         nQqg==
X-Gm-Message-State: APuU4Z+M96z8BkX0DsZWKIwQXhlPlQjSfnettsQLaaJWywz0hhmQvpll
	ZUc2e9nGafYp4f9OgEUMPGH0ppJGaR0tLcIyMUNxtMibszVD3wQspUsI6EeBiWiYQgcXcMftlJk
	hVwIvY8PBxpZRst7dpmrm8OYodzVdedcDcdum
X-Gm-Gg: AZFdTZcRZpuzUj2bSsT+OiJ/Cj84ONIMVEI5hLdEYYbaHH63G1BJyFCUGOO0TSPkeRA
	U2S493LO6n3xKpbL7Q1iJpEbkBkFCXUFAyklPgwGcqAgoIRgWLcQ0GWkIeQenHAvfpeyUabU/gF
	m5gV9oAVQZJY/sa8gn0S7HJ2zeyRDMp2zyY4W/V/SCY1N1DjC9o2bh5EpS676sMfsOQAWi1GGmC
	pZUD1wGBMr5P6uLnTwDeLpuglm+J55L7uLuhHXg6i57BIemnCu0yGidakgwjBb/9A+1zGWqOfxJ
	xgZofL03DmBw1qZD5rNEky2DY/lQJ5pWSnI1TWxtp0B+1w4sfZ4n/21PXeKcjThjvLjuMm3F/Wp
	PspxShU/IkRpZQO4l2kbSpQo1wT5ZKkyekoRYFX7woTpD/oeLaUxl2TigXaCdwl6bW0Vw94A=
X-Received: by 2002:a05:6402:a592:10b0:6ba:668c:ad92 with SMTP id
 4fb4d7f45d1cf-6ba668cb3e0mr19467198a12.21.1796151749572; Tue, 01 Dec 2026
 11:02:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
Date: Tue, 1 Dec 2026 16:02:18 -0300
X-Gm-Features: Aa3M54q0F6ZSMYnv_s-s5st-BGfHEuGAJQYM7--v1SFKPZFcEpuMNXotXXhn01k
Message-ID: <CAFGNeahvpgX+MfxezR5FGtTaFC_c63BEzqgS9uXm31-6mu8dXw@mail.gmail.com>
Subject: Intel Poulsbo MSVDX firmware inclusion
To: linux-firmware@kernel.org
Content-Type: multipart/mixed; boundary="000000000000ff3f5e0661972a02"
X-Spam-Status: No, score=1.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ff3f5e0661972a02
Content-Type: multipart/alternative; boundary="000000000000ff3f5d0661972a00"

--000000000000ff3f5d0661972a00
Content-Type: text/plain; charset="UTF-8"

Hi,
I'm working on reMESA, an open-source project to bring hardware
acceleration support to Intel Poulsbo (GMA500)
We're currently working on MSVDX video decoding support for the Linux
gma500 driver, and I'd like to get the original Intel firmware included in
linux-firmware.
Here are the firmware details:
Filename: msvdx_fw.bin
Original package: firmware-psb-0.30-alt1.noarch.rpm
Copyright: Intel Corporation (2008) and portions by Imagination
Technologies Ltd.
SHA-256: 61e799209466adbfbad9202611c3d496e6e253472118870b07f16807d4345c55
The original package includes a license allowing unmodified binary
redistribution. The firmware itself hasn't been modified.

We've successfully initialized the firmware on a Dell Inspiron Mini 12.
We're still working on getting H.264 decoding fully functional;
Would this firmware be acceptable for inclusion in linux-firmware? Given
the age of the hardware, I'm also wondering how to handle vendor
acknowledgment

I have attached the original copy

Thanks,
Gabriel

--000000000000ff3f5d0661972a00
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hi,<div dir=3D"auto">I&#39;m working on reMESA, an open-s=
ource project to bring hardware acceleration support to Intel Poulsbo (GMA5=
00)</div><div dir=3D"auto">We&#39;re currently working on MSVDX video decod=
ing support for the Linux gma500 driver, and I&#39;d like to get the origin=
al Intel firmware included in linux-firmware.</div><div dir=3D"auto">Here a=
re the firmware details:</div><div dir=3D"auto">Filename: msvdx_fw.bin</div=
><div dir=3D"auto">Original package: firmware-psb-0.30-alt1.noarch.rpm</div=
><div dir=3D"auto">Copyright: Intel Corporation (2008) and portions by Imag=
ination Technologies Ltd.</div><div dir=3D"auto">SHA-256: 61e799209466adbfb=
ad9202611c3d496e6e253472118870b07f16807d4345c55</div><div dir=3D"auto">The =
original package includes a license allowing unmodified binary redistributi=
on. The firmware itself hasn&#39;t been modified.</div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">We&#39;ve successfully initialized the firmware o=
n a Dell Inspiron Mini 12. We&#39;re still working on getting H.264 decodin=
g fully functional;</div><div dir=3D"auto">Would this firmware be acceptabl=
e for inclusion in linux-firmware? Given the age of the hardware, I&#39;m a=
lso wondering how to handle vendor acknowledgment</div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">I have attached the original copy</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Gabrie=
l</div></div>

--000000000000ff3f5d0661972a00--
--000000000000ff3f5e0661972a02
Content-Type: application/octet-stream; name=COPYING
Content-Disposition: attachment; filename=COPYING
Content-Transfer-Encoding: base64
Content-ID: <1a232fb541f63a1442d2>
X-Attachment-Id: 1a232fb541f63a1442d2

TGljZW5zZToKCkNvcHlyaWdodCAoYykgMjAwOCwgSW50ZWwgQ29ycG9yYXRpb24uIApQb3J0aW9u
cyAoYyksIEltYWdpbmF0aW9uIFRlY2hub2xvZ2llcywgTHRkLiAKQWxsIHJpZ2h0cyByZXNlcnZl
ZC4KCioqKioqKioqKioqKioqKioqKioqKioqClJlZGlzdHJpYnV0aW9uIGFuZCBVc2UKKioqKioq
KioqKioqKioqKioqKioqKiogIAoKUmVkaXN0cmlidXRpb24gYW5kIHVzZSBpbiBiaW5hcnkgZm9y
bSwgd2l0aG91dCBtb2RpZmljYXRpb24sIG9mIHRoZQpzb2Z0d2FyZSBjb2RlIHByb3ZpZGVkIHdp
dGggdGhpcyBsaWNlbnNlICiTU29mdHdhcmU/LCBhcmUgcGVybWl0dGVkCnByb3ZpZGVkIHRoYXQg
dGhlIGZvbGxvd2luZyBjb25kaXRpb25zIGFyZSBtZXQ6CgoqIFJlZGlzdHJpYnV0aW9ucyBtdXN0
IHJlcHJvZHVjZSB0aGUgYWJvdmUgY29weXJpZ2h0IG5vdGljZSBhbmQgdGhpcwpsaWNlbnNlIGlu
IHRoZSBkb2N1bWVudGF0aW9uIGFuZC9vciBvdGhlciBtYXRlcmlhbHMgcHJvdmlkZWQgd2l0aCB0
aGUKU29mdHdhcmUuCgoqIE5laXRoZXIgdGhlIG5hbWUgb2YgSW50ZWwgQ29ycG9yYXRpb24gbm9y
IHRoZSBuYW1lIG9mIEltYWdpbmF0aW9uClRlY2hub2xvZ2llcywgTHRkIG1heSBiZSB1c2VkIHRv
IGVuZG9yc2Ugb3IgcHJvbW90ZSBwcm9kdWN0cyBkZXJpdmVkCmZyb20gdGhlIFNvZnR3YXJlIHdp
dGhvdXQgc3BlY2lmaWMgcHJpb3Igd3JpdHRlbiBwZXJtaXNzaW9uLgoKKiBUaGUgU29mdHdhcmUg
Y2FuIG9ubHkgYmUgdXNlZCBpbiBjb25uZWN0aW9uIHdpdGggdGhlIEludGVsIGhhcmR3YXJlCmRl
c2lnbmVkIHRvIHVzZSB0aGUgU29mdHdhcmUgYXMgb3V0bGluZWQgaW4gdGhlIGRvY3VtZW50YXRp
b24uIE5vCm90aGVyIHVzZSBpcyBhdXRob3JpemVkLgoKKiBObyByZXZlcnNlIGVuZ2luZWVyaW5n
LCBkZWNvbXBpbGF0aW9uLCBvciBkaXNhc3NlbWJseSBvZiB0aGUKU29mdHdhcmUgaXMgcGVybWl0
dGVkLgoKKiBUaGUgU29mdHdhcmUgbWF5IG5vdCBiZSBkaXN0cmlidXRlZCB1bmRlciB0ZXJtcyBk
aWZmZXJlbnQgdGhhbiB0aGlzCmxpY2Vuc2UuCgoqKioqKioqKioqKioqKioqKioqKioqKgpMaW1p
dGVkIFBhdGVudCBMaWNlbnNlCioqKioqKioqKioqKioqKioqKioqKioqICAKCkludGVsIENvcnBv
cmF0aW9uIGdyYW50cyBhIHdvcmxkLXdpZGUsIHJveWFsdHktZnJlZSwgbm9uLWV4Y2x1c2l2ZQps
aWNlbnNlIHVuZGVyIHBhdGVudHMgaXQgbm93IG9yIGhlcmVhZnRlciBvd25zIG9yIGNvbnRyb2xz
IHRvIG1ha2UsCmhhdmUgbWFkZSwgdXNlLCBpbXBvcnQsIG9mZmVyIHRvIHNlbGwgYW5kIHNlbGwg
KJNVdGlsaXplPyB0aGUKU29mdHdhcmUsIGJ1dCBzb2xlbHkgdG8gdGhlIGV4dGVudCB0aGF0IGFu
eSBzdWNoIHBhdGVudCBpcyBuZWNlc3NhcnkKdG8gVXRpbGl6ZSB0aGUgU29mdHdhcmUgYWxvbmUu
ICBUaGUgcGF0ZW50IGxpY2Vuc2Ugc2hhbGwgbm90IGFwcGx5IHRvCmFueSBjb21iaW5hdGlvbnMg
d2hpY2ggaW5jbHVkZSB0aGUgU29mdHdhcmUuICBObyBoYXJkd2FyZSBwZXIgc2UgaXMKbGljZW5z
ZWQgaGVyZXVuZGVyLgoKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKT3du
ZXJzaGlwIG9mIFNvZnR3YXJlIGFuZCBDb3B5cmlnaHRzCioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqCgpUaXRsZSB0byBhbGwgY29waWVzIG9mIHRoZSBTb2Z0d2FyZSByZW1h
aW5zIHdpdGggdGhlIGNvcHlyaWdodApob2xkZXJzLiBUaGUgU29mdHdhcmUgaXMgY29weXJpZ2h0
ZWQgYW5kIHByb3RlY3RlZCBieSB0aGUgbGF3cyBvZiB0aGUKVW5pdGVkIFN0YXRlcyBhbmQgb3Ro
ZXIgY291bnRyaWVzLCBhbmQgaW50ZXJuYXRpb25hbCB0cmVhdHkKcHJvdmlzaW9ucy4KCioqKioq
KioqKioqCkRJU0NMQUlNRVIKKioqKioqKioqKiogIAoKVEhJUyBTT0ZUV0FSRSBJUyBQUk9WSURF
RCBCWSBUSEUgQ09QWVJJR0hUIEhPTERFUlMgQU5EIENPTlRSSUJVVE9SUwoiQVMgSVMiIEFORCBB
TlkgRVhQUkVTUyBPUiBJTVBMSUVEIFdBUlJBTlRJRVMsIElOQ0xVRElORywgQlVUIE5PVApMSU1J
VEVEIFRPLCBUSEUgSU1QTElFRCBXQVJSQU5USUVTIE9GIE1FUkNIQU5UQUJJTElUWSBBTkQgRklU
TkVTUyBGT1IKQSBQQVJUSUNVTEFSIFBVUlBPU0UgQVJFIERJU0NMQUlNRUQuIElOIE5PIEVWRU5U
IFNIQUxMIFRIRSBDT1BZUklHSFQKT1dORVJTIE9SIENPTlRSSUJVVE9SUyBCRSBMSUFCTEUgRk9S
IEFOWSBESVJFQ1QsIElORElSRUNULCBJTkNJREVOVEFMLApTUEVDSUFMLCBFWEVNUExBUlksIE9S
IENPTlNFUVVFTlRJQUwgREFNQUdFUyAoSU5DTFVESU5HLCBCVVQgTk9UCkxJTUlURUQgVE8sIFBS
T0NVUkVNRU5UIE9GIFNVQlNUSVRVVEUgR09PRFMgT1IgU0VSVklDRVM7IExPU1MgT0YgVVNFLApE
QVRBLCBPUiBQUk9GSVRTOyBPUiBCVVNJTkVTUyBJTlRFUlJVUFRJT04pIEhPV0VWRVIgQ0FVU0VE
IEFORCBPTiBBTlkKVEhFT1JZIE9GIExJQUJJTElUWSwgV0hFVEhFUiBJTiBDT05UUkFDVCwgU1RS
SUNUIExJQUJJTElUWSwgT1IgVE9SVAooSU5DTFVESU5HIE5FR0xJR0VOQ0UgT1IgT1RIRVJXSVNF
KSBBUklTSU5HIElOIEFOWSBXQVkgT1VUIE9GIFRIRSBVU0UKT0YgVEhJUyBTT0ZUV0FSRSwgRVZF
TiBJRiBBRFZJU0VEIE9GIFRIRSBQT1NTSUJJTElUWSBPRiBTVUNIIERBTUFHRS4KKioqCg==
--000000000000ff3f5e0661972a02--
