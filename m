Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045CD606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 24 Dec 2026 05:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kostrukov.com header.i=@kostrukov.com header.a=rsa-sha256 header.s=fm3 header.b=DXO8Mtwz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U9PRqz4l
Received: by smtp.kernel.org (Postfix)
	id EB0A21F000DA; Thu, 24 Dec 2026 05:24:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798089893;
	b=TUVNwMrevz84GIvk6JNivy61l9pENE9kU5hW8lAzgsdFLvK+w6ulhY2OT8DNJM3f9uAd
	 GcdCexgvH22l3pwbX747+9XLr1rnNry3SrZJqvPXx9K/2qjGUi+sXrt60XcyiBYcLYV/4
	 +Nf8cdyP5gjXS96x8E05SX9vzzugCuga1y7Uf4HWJUWVzP6sYDuat/TDosbzCl1ud5iig
	 YjrixkKciW6/lRJvSkcIllKCs9QzsKMvq7AYTr49c6HXrKPGsn3Vab3hyTyACeu1ejng4
	 WnyVy5YvFLypBB9wUo1yPzZH41fxvhSuXL6UXcrqIJXrXXbOTHaVewN/8pey0hM9EuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798089893;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type;
	bh=iDR6mlVxiJTfdulTR3LbTEA4Fn6MZreuCXliLJPS0Go=;
	b=IxAoZEd5lsxzmOvWLLH2haWDiDcdkpUnjAKLXro0B3jUyg5szVZ4pAjuQVlMH60U82aG
	 2d3EsWJYhRwh6k/b56JXV/0mUrf9dbyqiTqRxj8XF/b+uoVMVFzrm7ephy+uz/2AOERf4
	 RxVpTznA6PyOaSMqkLK/KthIb7OhaPk5J5hKYRMhj44B9reUooR2g3zcpW43Mes2WVGv/
	 Kptvd5LcHpzuyMLXJUdCq8lLujgZZYo0WcaKjLrnN1wqYLeF489j9+qFRRRAuJ6IrIUZm
	 53a8PiQylXpOMF3sX2YgUIWjPe8AmY3zai1nHbCcynEcKlTt8U7o+pwFJyhkOegZEPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=kostrukov.com header.i=@kostrukov.com header.a=rsa-sha256 header.s=fm3 header.b=DXO8Mtwz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U9PRqz4l;
	dmarc=none header.from=kostrukov.com;
	spf=pass smtp.mailfrom=kostrukov.com;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECEBC1F000D9
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 05:24:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kostrukov.com header.i=@kostrukov.com header.a=rsa-sha256 header.s=fm3 header.b=DXO8Mtwz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U9PRqz4l
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org ECEBC1F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=kostrukov.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=kostrukov.com
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 217451400242
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 00:24:52 -0500 (EST)
Received: from phl-imap-16 ([10.202.2.88])
  by phl-compute-11.internal (MEProxy); Thu, 24 Dec 2026 00:24:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kostrukov.com;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798089892; x=
	1798176292; bh=iDR6mlVxiJTfdulTR3LbTEA4Fn6MZreuCXliLJPS0Go=; b=D
	XO8Mtwzt6ioCcVi3dEPy5n1QyYN6orF6p65ZCuO7QRnHV9Y8mjC2koUKSL2/ZI6n
	gXJHZYYWhkwYTeElpXDPvJZrtg+MSeCJd4WMfwIVRFUWY4v4iNYKDa0dJngRw4z0
	lV/bAyRlHlWicmCdGLVcSvKcosJNCOR0tAj3e6YNy0igXxZvwGdXqojSjKAIyJUY
	jpHqN3xrhTB75uV+qfSSiRuOpFc8o3ZDdj3jjWvLxV2Wo+iFDNiAT4Hl6KiKNuto
	p6QZnDGuXAq6pJSqaSR+F8wMcCs5iyjr2nQmKJ5qZKhnuFxKQfDE2qaJw+cbOmlp
	BWy8Lqz6JZSiP7egIEFmA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798089892; x=1798176292; bh=iDR6mlVxiJTfdulTR3LbTEA4Fn6MZreuCXl
	iLJPS0Go=; b=U9PRqz4lD4ZjkrcqpDVnCx8rOrnPFmi44L8s0Rz+oRE25ltuEtZ
	vQFyWMpQYmgCZ0s6Zv1MMInHrhM5GwmaN+czZbZzADdI/z0E0WxT7LSEo4rs0aTW
	wfTWzG0tQMFoFuVRO7qcbcqkyy9VLxaDuFD/3xmwxGCEOLS9Ck0Br8PFcUNbLJzU
	sQMwUTcTnMGuSnEAs3p9gCF1LDnyTYKWPHfksjboSq4y9dLjVlcwL9+in41+H/c4
	p2HTt9y3k9PtgHajZvybVpQi6lC6XpUvyJC4ZG1+K3/OJDRNg5ZxlLAZAcDw+og8
	RciXBd1EJZ6sLzoFFH/7q1AtniGMyuX8azQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kostrukov.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798089892; d=kostrukov.com;
	mf=PHNlcmdleUBrb3N0cnVrb3YuY29tPg==;
	rt=PGxpbnV4LWZpcm13YXJlQGtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DxP2yQ/FdwwR+8wfiWtz43Js9+8mwZIXvbgJAjzzmnKo6U7
	XaWxkDce8g/YV6slHUxa+o5ROFhRyLkg5LOuKhphkrKJQBE1H7gEZGRoDI7JDCvI
	Wj/bId+NrtglSNdG25UhipETf+k51D94v8oZdGPOlfFj1yMqiKbMBtOpcAJwELpI
	vcgT1ZIUnneo2Pguw2esHFvvMBTeNorQNrwpRNlBnjgbSC/7BU1m/OHQY12WPiwX
	eKsPBK1KX9lo8tLi3sRPMUP50YxEvl+MavYbSc2OsaDrtzb96sL3oTvlGNiMDipH
	E5tguZrZIkC1gV3tHkpzO/r6u4QcbUWMxG0Brug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UbvVwSAXXT+2JyRNZzb0Id3oU6lAFCEqndnmNnftlk0=:VuJYrXYMgh8nh1stbmyQt+9LlJx5f5XVLvmYS01GJ34=;
X-ME-Sender: <xms:o6wsa7HuCfYMResuWgX63g-5rYc8g1a_gyBLAG22t7qnXEwzTKZ_TQ>
    <xme:o6wsazJ7aBNEaDc0P8sIkg78wA41kITtSsN6Gp3EZeA4biMy_kbJvcuxurQ7087ID
    IF5klTXx670Os2u3TUyc0u_pzRng_Jw4dmd__AoJ_njwBx3FRmf_w>
X-ME-Proxy-Cause: dmFkZTFN1L2oZoWo9yD/n2aKIos5JDc+Hzzhz74QYSBpY0LDcStNs11P7xyzoXSBQd+ycj
    LND9WN0GVDi0E/IIDTK0uNNS2sHmOdEy/dhAFtwvXgvo6z++PRgZmlGJz2kAmhwrG0zzLa
    xO0CNduIZA/v8kPcnhtVrmZ6FDbItEAlIPU1IzzZgeSrwxBB4gsiy+YtSfTkyhysks7Qo4
    bUEmFlnGIWOIW6ZiF0i27we8b0YzaxRwdoBV5DWX1cwcHmz2QGtL/IOiHjw28vdcHONHsh
    7rwEqKpV0gFgAv054buuNwGqtItb97IRXAe2LZpibSZhp9/NGOCUzJj+o2Qj8OBXvsVbhB
    o/2yKVJXIiRbo2GRo4gikQcHJ81xLrwYhYeeEzmXFCwqDhqfQE46HHAU3JKd9kqCnhEW+o
    RtbWsedCrzwdkUe3W9svcfVFWgxk9hskcpV3ajPTo0Iq9wfnNK3NSBeoVRqjv+Aq1l+4ys
    bDbLfIO0l22gUw/uS5KLrOrPsJrozmfjH9zjhUFbjW5XPwD9wfZtPVFiWomeODwjTLUIDc
    blAwQ1Z+/N75+P5igN3xQ39xuIpLdcVNtpUyzQNRfDMyFC1i3hHHJvaHOU+YtDcBpL8DHi
    8IakSxXfFcTpzfb9gY/OjM/qvSmKumU3KKlDGUz8Iezzj6DtXNAEkhTVgHgQ
X-ME-Proxy: <xmx:o6wsa8Cq-nZzh1XY1n9nZBWcXPWsctlvXynbyPXPQ7jhKBCt7VeUUA>
    <xmx:o6wsa2S37a_Wbij7EnoLJVHWK60IHTT9WAO-sVX-2c940yx1BYQFkg>
    <xmx:o6wsayppjK1dFLsGrR1YPP_BGvuVdRENkqpA5rxSkWpq-0QCwT9PQg>
    <xmx:o6wsawwEjnQzXHWOTzEaWm0k0B5h6bO3omI4yIilHFXRljGBlVNqRA>
    <xmx:pKwsayxB8kPvW-ZCpHFA2mWeXSnur478vmzvP6Wuu0M_Nt0gEQvc18qU>
Feedback-ID: ic968426d:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7A01B2CC0083; Thu, 24 Dec 2026 00:24:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AORcOiEEtl3o
Date: Thu, 24 Dec 2026 12:24:30 +0700
From: "Sergey Kostrukov" <sergey@kostrukov.com>
To: lxldev.contact@gmail.com, linux-firmware@kernel.org
Cc: srinivas.pandruvada@linux.intel.com
Message-Id: <2ea54ab4-8cdd-4cca-9f52-11601be52075@slotpi16m08>
In-Reply-To: 
 <CAN0v7AqCZQYZB=oz8kZiAtEeEynBXRQydwi4gb3jVQ9pGp1HGA@mail.gmail.com>
References: 
 <CAN0v7AqCZQYZB=oz8kZiAtEeEynBXRQydwi4gb3jVQ9pGp1HGA@mail.gmail.com>
Subject: Re: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM Panther Lake ISH
 firmware
Content-Type: multipart/alternative;
 boundary=6ffb90a4956c7f6c3d387119a8f53bbf50dd86d1
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	SPF_HELO_PASS,SPF_PASS,TRACKER_ID autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6ffb90a4956c7f6c3d387119a8f53bbf50dd86d1
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Confirmed on another ASUS Zenbook S14 UX5406AA (Core Ultra 9 386H, BIOS =
309, Arch Linux 7.3.9-arch1-1).

With the same ASUS firmware image, the IIO als device appears and iio-se=
nsor-proxy reports changing lux readings.

Thanks,
Sergey

----- Original message -----
From: lxldev.contact@gmail.com
To: linux-firmware@kernel.org
Cc: srinivas.pandruvada@linux.intel.com
Subject: [Firmware request] ASUS Zenbook S14 UX5406AA: missing OEM Panth=
er Lake ISH firmware
Date: 2026-12-13T07:19:38-08:00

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
  intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_p=
tl.bin
  intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 failed 10

The error repeats three times.

I downloaded ASUS's Intel Integrated Sensor Solution Driver 5.8.62.0
from the official model-specific support page:
https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbook-s-14-ux540=
6/helpdesk_download?model2Name=3DUX5406AA

Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe
I verified its SHA256 against ASUS's published value, extracted the PE
resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded archive
without executing the Windows installer.

The extension INF selects the following PTL image:
IshHeciExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_5.8=
.1.7779_V0018.bin

Image SHA256:
e031f54f5a4fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060

I installed this image locally as:
/usr/lib/firmware/updates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin

After reboot:
  intel_ish_ipc 0000:00:12.0: ISH loader: load firmware:
intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin
  intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded. size:477696
  intel_ish_ipc 0000:00:12.0: ISH loader: FW base version: 5.8.1.7779
  intel_ish_ipc 0000:00:12.0: ISH loader: FW project version: 52.7779.18=
.13177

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


--6ffb90a4956c7f6c3d387119a8f53bbf50dd86d1
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><title></title></head><body><div>Confirmed on=
 another ASUS Zenbook S14 UX5406AA (Core Ultra 9 386H, BIOS 309, Arch Li=
nux 7.3.9-arch1-1).</div><div style=3D"font-family:verdana, sans-serif;"=
><br></div><div style=3D"font-family:verdana, sans-serif;">With the same=
 ASUS firmware image, the IIO als device appears and iio-sensor-proxy re=
ports changing lux readings.</div><div style=3D"font-family:verdana, san=
s-serif;"><br></div><div style=3D"font-family:verdana, sans-serif;">Than=
ks,</div><div style=3D"font-family:verdana, sans-serif;">Sergey</div><di=
v><br></div><div>----- Original message -----</div><div>From: lxldev.con=
tact@gmail.com</div><div>To: linux-firmware@kernel.org</div><div>Cc: sri=
nivas.pandruvada@linux.intel.com</div><div>Subject: [Firmware request] A=
SUS Zenbook S14 UX5406AA: missing OEM Panther Lake ISH firmware</div><di=
v>Date: 2026-12-13T07:19:38-08:00</div><div><br></div><div type=3D"cite"=
 id=3D"qt"><div>Hello,</div><div><br></div><div>I would like to report a=
 missing OEM-specific Intel ISH firmware image</div><div>for the ASUS Ze=
nbook S14 UX5406AA and request an authorized upstream</div><div>submissi=
on.</div><div><br></div><div>System:</div><div>&nbsp; ASUS Zenbook S14 U=
X5406AA, Intel Core Ultra 9 386H (Panther Lake)</div><div>&nbsp; BIOS UX=
5406AA.310</div><div>&nbsp; Arch Linux, kernel 7.3.8-arch1-1</div><div>&=
nbsp; linux-firmware-intel 20261124-1</div><div>&nbsp; Intel ISH PCI ID =
8086:e345, address 0000:00:12.0</div><div>&nbsp; DMI sys_vendor: ASUS</d=
iv><div>&nbsp; DMI product_name: Zenbook S14 UX5406AA</div><div>&nbsp; D=
MI board_name: UX5406AA</div><div><br></div><div>Before:</div><div>&nbsp=
; intel_ish_ipc 0000:00:12.0: ISH loader: load firmware: intel/ish/ish_p=
tl.bin</div><div>&nbsp; intel_ish_ipc 0000:00:12.0: ISH loader: cmd 2 fa=
iled 10</div><div><br></div><div>The error repeats three times.</div><di=
v><br></div><div>I downloaded ASUS's Intel Integrated Sensor Solution Dr=
iver 5.8.62.0</div><div>from the official model-specific support page:</=
div><div>https://www.asus.com/us/laptops/for-home/zenbook/asus-zenbook-s=
-14-ux5406/helpdesk_download?model2Name=3DUX5406AA</div><div><br></div><=
div>Package: SensorHub_DCH_Intel_Z_V5.8.62.0_48536.exe</div><div>I verif=
ied its SHA256 against ASUS's published value, extracted the PE</div><di=
v>resource .rsrc/ZIP/103 using 7-Zip, and extracted the embedded archive=
</div><div>without executing the Windows installer.</div><div><br></div>=
<div>The extension INF selects the following PTL image:</div><div>IshHec=
iExtensionTemplate/x64/FWImage/0004/AsusSign_ishS_SI_CommonPTL_5.8.1.777=
9_V0018.bin</div><div><br></div><div>Image SHA256:</div><div>e031f54f5a4=
fbdc51dc9beb3937f52fdc5d2ba00f005313cf73a8cfe0f9b2060</div><div><br></di=
v><div>I installed this image locally as:</div><div>/usr/lib/firmware/up=
dates/intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin</div><div><br></div><div>A=
fter reboot:</div><div>&nbsp; intel_ish_ipc 0000:00:12.0: ISH loader: lo=
ad firmware:</div><div>intel/ish/ish_ptl_59b8d9f2_2437a9ce.bin</div><div=
>&nbsp; intel_ish_ipc 0000:00:12.0: ISH loader: firmware loaded. size:47=
7696</div><div>&nbsp; intel_ish_ipc 0000:00:12.0: ISH loader: FW base ve=
rsion: 5.8.1.7779</div><div>&nbsp; intel_ish_ipc 0000:00:12.0: ISH loade=
r: FW project version: 52.7779.18.13177</div><div><br></div><div>The ISH=
 HID sensor hub enumerated and its ambient light sensor (als)</div><div>=
appeared under /sys/bus/iio/devices. iio-sensor-proxy 3.9 successfully</=
div><div>reported changing light readings (approximately 12.6=E2=80=9314=
.1 lux).</div><div><br></div><div>Would Intel and/or ASUS be able to arr=
ange an authorized submission of</div><div>this image with the appropria=
te redistribution license and</div><div>model-specific firmware name?</d=
iv><div><br></div><div>I am not attaching or redistributing the firmware=
 binary, since I have</div><div>not verified redistribution authorizatio=
n. This is a request/report,</div><div>not a firmware patch. I have not =
tested other models or an unmodified</div><div>upstream mainline kernel.=
</div><div><br></div><div>This report was prepared with AI assistance; t=
he device logs and local</div><div>test results are from my actual hardw=
are.</div><div><br></div><div>Best regards,</div><div>Eser Kubali</div><=
div><br></div><div><br></div></div></body></html>
--6ffb90a4956c7f6c3d387119a8f53bbf50dd86d1--
