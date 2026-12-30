Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E83606A31F
	for <linux-firmware@archiver.kernel.org>; Wed, 30 Dec 2026 16:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gXoDFA7Y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NGKUhFE2
Received: by smtp.kernel.org (Postfix)
	id A17E91F00934; Wed, 30 Dec 2026 16:47:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798649269;
	b=l1yGM/q4Reh225zbfAs95y9liLX6wqIgAuqyWc+DVH5aFHUQmaCJsUmI8bJfJE5xKcND
	 db3rAPZ4X63c67BNuwwU5QeIiPk9avxeyNUWv96AltnxHhE8z4/ylmiih5JB+W04fbKT+
	 czpDH9ma30x+g+2oEUPn4fiiREIO4oGLMHDKWpWsenc9fv+2aNw6v+S0pZqNRD//FVaGJ
	 MLHvSv57fSNb44EC/4QP4aOVDJvywueN07TOh4tJCF4OL6RYe7dVEf7Bzd4uPmRMtBgFN
	 mff9M0iWDZPDYMDs9rUWOld45xNK9eLV1RGaOiwfua4MAEMbs9AbQvbj6tkPaIOXtxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798649269;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Message-Id:Subject:Content-Type;
	bh=zQIPKW0DX/qOusE2zYL0XTqnxt6X/EzK6p+ypRYBamQ=;
	b=ZeDTbrMuVGZf16DTRBUvT0Qb+JObiwxZiF+Zd75fQHCQ4asdc0K32M5v4jT02aRhGg37
	 kSi1I4wRiEIZ8WFS4s11Qk1bnrjDrqq7yVpNUQdhjIqoeGDUZBi/H0y+oXZiXi9y1HQQW
	 9Y6cTRWdTjD9llNx4PvcVugbeCaelk5E6Nl+bv4i3SmVOgwPBvp+78Pz4C3Lew4OKZ6zQ
	 hSbsPFFIQS+fkoVa0cB5yeavtICQaJVr3UqL96FWDKU36i+HAZ82Z380ozOiRrs6BKe5N
	 D1/p6H/JEYo0gjiL6YSePW/5kpnGAsg9hkn9hCj2vImTiof1ZNYj0zPfJcVcceyi9Sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gXoDFA7Y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NGKUhFE2;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4DB31F000C2
	for <linux-firmware@kernel.org>; Wed, 30 Dec 2026 16:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B4DB31F000C2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gXoDFA7Y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NGKUhFE2
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.stl.internal (Postfix) with ESMTP id DA08F1D001CD
	for <linux-firmware@kernel.org>; Wed, 30 Dec 2026 11:47:47 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-01.internal (MEProxy); Wed, 30 Dec 2026 11:47:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1798649267; x=1798735667; bh=zQIPKW0DX/qOusE2zYL0XTqnxt6X/EzK
	6p+ypRYBamQ=; b=gXoDFA7Y+UrwtOkxVgZjMKQkZgHDstmj6qQVTqiYlR/UsbSD
	Su9d+Vh5w4XhBehpym2k2CiebGquSmVyiyPaADt+d8BKauhBwtIi+1uV1jrZNxrG
	ODILssIRA4JcvIk7HK+1esbOP0jIOdcKhUQzvGOreUCa3Zy+IkUJ2ihVjk47K+8o
	8zY06fw/he7NDrOEmmuyq28R6M/17CW3pw4NoLz1xxdywaRKhfxHX/R0+7ytvaJ6
	faHVmkWX0Q5XvLoVUyBa3pWNK1woFGIccAue0GswfF9+VLj+83WT36ErdfI3jtc8
	VFR2LeGGSRONXhIEnJfnp9mSl/3uWruZ/8sagw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798649267; x=
	1798735667; bh=zQIPKW0DX/qOusE2zYL0XTqnxt6X/EzK6p+ypRYBamQ=; b=N
	GKUhFE2DNMGGa+3DAIqA5fLnUWzsEx4S+822122fWOKLTsNy2L6NHmIvHFGcKTjR
	JXOTEYomSABQJVQmZ9UIG56s9QIOQxnEuieIBVWs29UWVTF77Au3mLDQoKy87mNz
	B4ywo1RcdUXN3FOhx9EuoYJuKlYL0QId2VkxOZbo139nMUskK4yaed49jBsl/UdK
	eNJlAME789vGrP7z5qYNm0VV/A3yut9pC9dFAC5Qykyn49OgcxIrAZOk7eiv65AS
	tRyozEP4Ynmyj0RJJQ8NAZN2R+ug3GlwyMkYs9PEv7GvCe6AxnCXt24CZn34hddE
	1PsrFHsAhHJ7zi1cbY/nw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798649267; d=pobox.com;
	mf=PGRvbWVuaWtvQHBvYm94LmNvbT4=;
	rt=PGxpbnV4LWZpcm13YXJlQGtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IwSZ5nfTZhAX1W3HQBfwsF2vUswDCichwXK2Zf0kgzdcyZ3
	XHWsbOhJHmOwp+683cG800bjaYCcvsUlKGCFS1JD2PHGfJSuXPWx9A/QCkubJx+Y
	Cxku/K0oc0yoSTKUZOFaTCzsmX3wRkhmpqLGtfUBd1VlmaoIDyCWN1Dg6FruzZ7u
	icSzlmdD5WUbCQsNq/XQDgIJPdOsD0zm+y42SKkrjf4FVLsAmu3mdOq8SXXj52WJ
	/6POYCMNEgQ6m7WmK3qw7GwMrtvBQS6xiXCgW9+vZdQPlPkkItb3pGKy9NHGO9UN
	G7ZuWbR/omCKX4qPOKo8FDJQggcO++5Y0wjzrEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-type,date,feedback-id,from,message-id,mime-version,
	subject,to;
Message-Instance: m=1; h=sha256:qN6BdMyskzza7DACbqw82GdF+oP9NX1LHPduUCzvk14=:vx7V3s6oeNtuZq+ARsfj5orlmtLLY14Bn5Mk9pGuFD8=;
X-ME-Sender: <xms:sTU1a3dnrOr05RbgYbeNeHi4RNJJ79NNr1dxjKjTC8cmwIkGWmWBZw>
    <xme:sTU1a4DLnz9JMowjJxyYIGcxJVuju4DzY4WrtABviomrf4wocIrjFyz46c6-B0i_e
    1GPuQGsnk8A_C4k-I3Fn6erk0fBPKds5R43diSaOFgmHIoii_x-WAJO>
X-ME-Proxy-Cause: dmFkZTGFsVdoxOxTOrL6V0flsRb06KvCnFq/7IhCySSft6zmGrZnIqyJQeMJMyGXQi09HK
    s+/4sIuEuoh4emW7c/fsK3sqOB8CLyMB/GcSEqTTo3bZcONdIQWZbdGwxLZFtlmbuEsh/M
    MRsqsNoSS+MTMyu7g5d+eliwNQ2lBQxgza7mseZtWpjN9epF0n4wq5Ph7v08kNJfJj+YVd
    CS5tmSMMGnCKgDIPZV7TieDX2wjPywb3/9DSWwY27MLqwCSi2pThJazcibATn4Ad4WgQy7
    jXM5NKdrxemM6zj4yhZZEVLCGyVmf4md1pqeVcFR3AZ6Ej+1uJvZhkO7wLDUuyFk49b7H/
    OoKwLSV2BjkaFcjhOf57e76xLvmkEzujcjN1gJmKp/s+DX+Kg4C5OGHoKsZBdOlkuKi+JS
    3Kz3MQGxaG0wbKstvYOBfTKjzunXJtKIqOtKtItWUhdD5eMmNLUOjVO+SnPqY8MonAnyPt
    Iz3UMrxFVSaA7/V+REpk6Cu8z8R/vtpfHvUiWfZq+zkLYyMLuHziacvCCUUDVo8insugXf
    +OmkwyBVuvdy5MN7QVk8cMUDBPWgqgZ9h4Gubc6vylqR0z7k7LhperK4dyi24QMqdZiGKc
    DCEz9filROoXUFO2EgTtG/KIq6hymlLrdV34cMB2bZBpawx7Wo2yg3y9gYQA
X-ME-Proxy: <xmx:sTU1a3AKDR7SrlOVxGtwETiDLD9NNDmeDdHIPiLeNuAUDFUbufOkig>
    <xmx:sTU1a0cmzugKCCqSZuPSUxSqcszZtk7N7wQ70qVEA4clvIN-_8vryw>
    <xmx:sTU1a4OBwK03FlaXH6idd-PV9fetQeTHN9-P_qn4y0ywAZpRm64a-A>
    <xmx:sTU1a-5XjFZCExedwtUj2QocfecubUdpwboFfilg50VB64AUgymFZA>
    <xmx:szU1a6Clo_DLKlH-bDhbwgqghwDYz42GzX0sNgHFcLUfgE5UJqCuUvH1>
Feedback-ID: i2b0648fe:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 15289F8009C; Wed, 30 Dec 2026 11:47:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 17:47:18 +0100
From: "Domeniko Gentner" <domeniko@pobox.com>
To: linux-firmware@kernel.org
Message-Id: <e1571299-b571-4d13-a007-9ae5e1585470@app.fastmail.com>
Subject: intel/ish: test report for HP OmniBook Ultra Flip 14-fh0xxx (GitLab MR 746)
Content-Type: multipart/alternative;
 boundary=680874792d83cd250c17996be7d71b0f4aa0c08c
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--680874792d83cd250c17996be7d71b0f4aa0c08c
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello, 

I don't have a GitLab account, so I am sending this test report for 
merge request 746 by email: 
https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/746 

Machine: HP OmniBook Ultra Flip Laptop 14-fh0xxx (Lunar Lake) 
Board 8CDE, BIOS W75 01.05.00, kernel 7.3.9-1-MANJARO, 
linux-firmware 20261124 

The generic intel/ish/ish_lnlm.bin fails on this machine: 

 ISH loader: load firmware: intel/ish/ish_lnlm.bin 
 ISH loader: cmd 2 failed 10 

No ISH sensors appear, so auto-rotation does not work. 

The already packaged HP/ish/ish_lnlm_12128606_f9751b71.bin works when 
installed as intel/ish/ish_lnlm_12128606_cf5da58b.bin: 

 ISH loader: firmware loaded. size:862720 
 ISH loader: FW base version: 5.8.0.7720 
 ISH loader: FW project version: 2.0.0.12637 

The accelerometer, gyroscope, magnetometer and hinge sensor all appear, 
and iio-sensor-proxy reports the screen orientation. 

I have not tested the 5.8.0.7729 image from the merge request. If that 
image is what blocks merging, would a link from cf5da58b to the existing 
HP file be an acceptable alternative? 

Thank you 
Domeniko
--680874792d83cd250c17996be7d71b0f4aa0c08c
Content-Type: text/html
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><title></title></head><body><div><span class=3D=
"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D=
"background-color:rgb(255, 255, 255);"></span>Hello,<span class=3D"highl=
ight" style=3D"background-color:rgb(255, 255, 255);"></span> </span></di=
v><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D=
"highlight" style=3D"background-color:rgb(255, 255, 255);"><br></span> <=
/span></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><sp=
an class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></=
span>I don't have a GitLab account, so I am sending this test report for=
</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D=
"highlight" style=3D"background-color:rgb(255, 255, 255);"></span> </spa=
n></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span c=
lass=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></span=
>merge request 746 by email:</span><span class=3D"color" style=3D"color:=
rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(2=
55, 255, 255);"></span> </span></div><div><span class=3D"color" style=3D=
"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-colo=
r:rgb(255, 255, 255);"></span><a href=3D"https://gitlab.com/kernel-firmw=
are/linux-firmware/-/merge_requests/746">https://gitlab.com/kernel-firmw=
are/linux-firmware/-/merge_requests/746</a></span><span class=3D"color" =
style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"backgro=
und-color:rgb(255, 255, 255);"></span> </span></div><div><span class=3D"=
color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"=
background-color:rgb(255, 255, 255);"><br></span> </span></div><div><spa=
n class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight=
" style=3D"background-color:rgb(255, 255, 255);"></span>Machine: HP Omni=
Book Ultra Flip Laptop 14-fh0xxx (Lunar Lake)</span><span class=3D"color=
" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"backg=
round-color:rgb(255, 255, 255);"></span> </span></div><div><span class=3D=
"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D=
"background-color:rgb(255, 255, 255);"></span>Board 8CDE, BIOS W75 01.05=
.00, kernel 7.3.9-1-MANJARO,</span><span class=3D"color" style=3D"color:=
rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(2=
55, 255, 255);"></span> </span></div><div><span class=3D"color" style=3D=
"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-colo=
r:rgb(255, 255, 255);"></span>linux-firmware 20261124</span><span class=3D=
"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D=
"background-color:rgb(255, 255, 255);"></span> </span></div><div><span c=
lass=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" s=
tyle=3D"background-color:rgb(255, 255, 255);"><br></span> </span></div><=
div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"h=
ighlight" style=3D"background-color:rgb(255, 255, 255);"></span>The gene=
ric intel/ish/ish_lnlm.bin fails on this machine:</span><span class=3D"c=
olor" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"b=
ackground-color:rgb(255, 255, 255);"></span> </span></div><div><span cla=
ss=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" sty=
le=3D"background-color:rgb(255, 255, 255);"><br></span> </span></div><di=
v><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"hig=
hlight" style=3D"background-color:rgb(255, 255, 255);"></span> &nbsp;ISH=
 loader: load firmware: intel/ish/ish_lnlm.bin</span><span class=3D"colo=
r" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"back=
ground-color:rgb(255, 255, 255);"></span> </span></div><div><span class=3D=
"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D=
"background-color:rgb(255, 255, 255);"></span> &nbsp;ISH loader: cmd 2 f=
ailed 10</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span=
 class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></sp=
an> </span></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);=
"><span class=3D"highlight" style=3D"background-color:rgb(255, 255, 255)=
;"><br></span> </span></div><div><span class=3D"color" style=3D"color:rg=
b(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255=
, 255, 255);"></span>No ISH sensors appear, so auto-rotation does not wo=
rk.</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span clas=
s=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></span> <=
/span></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><sp=
an class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"><b=
r></span> </span></div><div><span class=3D"color" style=3D"color:rgb(0, =
0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255, 255=
, 255);"></span>The already packaged HP/ish/ish_lnlm_12128606_f9751b71.b=
in works when</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);">=
<span class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"=
></span> </span></div><div><span class=3D"color" style=3D"color:rgb(0, 0=
, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255, 255,=
 255);"></span>installed as intel/ish/ish_lnlm_12128606_cf5da58b.bin:</s=
pan><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"h=
ighlight" style=3D"background-color:rgb(255, 255, 255);"></span> </span>=
</div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span cla=
ss=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"><br></sp=
an> </span></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);=
"><span class=3D"highlight" style=3D"background-color:rgb(255, 255, 255)=
;"></span> &nbsp;ISH loader: firmware loaded. size:862720</span><span cl=
ass=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" st=
yle=3D"background-color:rgb(255, 255, 255);"></span> </span></div><div><=
span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highli=
ght" style=3D"background-color:rgb(255, 255, 255);"></span> &nbsp;ISH lo=
ader: FW base version: 5.8.0.7720</span><span class=3D"color" style=3D"c=
olor:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:=
rgb(255, 255, 255);"></span> </span></div><div><span class=3D"color" sty=
le=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background=
-color:rgb(255, 255, 255);"></span> &nbsp;ISH loader: FW project version=
: 2.0.0.12637</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);">=
<span class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"=
></span> </span></div><div><span class=3D"color" style=3D"color:rgb(0, 0=
, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255, 255,=
 255);"><br></span> </span></div><div><span class=3D"color" style=3D"col=
or:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rg=
b(255, 255, 255);"></span>The accelerometer, gyroscope, magnetometer and=
 hinge sensor all appear,</span><span class=3D"color" style=3D"color:rgb=
(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255,=
 255, 255);"></span> </span></div><div><span class=3D"color" style=3D"co=
lor:rgb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:r=
gb(255, 255, 255);"></span>and iio-sensor-proxy reports the screen orien=
tation.</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span =
class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></spa=
n> </span></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"=
><span class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);=
"><br></span> </span></div><div><span class=3D"color" style=3D"color:rgb=
(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255,=
 255, 255);"></span>I have not tested the 5.8.0.7729 image from the merg=
e request. If that</span><span class=3D"color" style=3D"color:rgb(0, 0, =
0);"><span class=3D"highlight" style=3D"background-color:rgb(255, 255, 2=
55);"></span> </span></div><div><span class=3D"color" style=3D"color:rgb=
(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255,=
 255, 255);"></span>image is what blocks merging, would a link from cf5d=
a58b to the existing</span><span class=3D"color" style=3D"color:rgb(0, 0=
, 0);"><span class=3D"highlight" style=3D"background-color:rgb(255, 255,=
 255);"></span> </span></div><div><span class=3D"color" style=3D"color:r=
gb(0, 0, 0);"><span class=3D"highlight" style=3D"background-color:rgb(25=
5, 255, 255);"></span>HP file be an acceptable alternative?</span><span =
class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"highlight" =
style=3D"background-color:rgb(255, 255, 255);"></span> </span></div><div=
><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span class=3D"high=
light" style=3D"background-color:rgb(255, 255, 255);"><br></span> </span=
></div><div><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><span cl=
ass=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></span>=
Thank you</span><span class=3D"color" style=3D"color:rgb(0, 0, 0);"><spa=
n class=3D"highlight" style=3D"background-color:rgb(255, 255, 255);"></s=
pan> </span></div><div>Domeniko</div></body></html>
--680874792d83cd250c17996be7d71b0f4aa0c08c--
