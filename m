Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0C4606A335
	for <linux-firmware@archiver.kernel.org>; Tue, 29 Dec 2026 02:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heerink.com header.i=@heerink.com header.a=rsa-sha256 header.s=fm1 header.b=av3pLcwA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=poAtn+o/
Received: by smtp.kernel.org (Postfix)
	id A50E91F000DA; Tue, 29 Dec 2026 02:58:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798513128;
	b=WuIbvYW/JqiFUoIdVbT5va1yb3CF4FWcdjp6yCoH3YnldFI2EKvPjh4x82zJOxHKkkjd
	 9YGUf0V4N8ogOK3SLMNq5rOeubfn6Fu+UMWu9LpYhsOy8thPg5zdtEthW6fZAbypdQG55
	 lBxBbb/ZW1uvg8RjjCRulOm/gAwoABQaRZaBVofmRAKi+UGHxLy5/EGO/1HFZZYGDsf6c
	 Z9beKhT09QXQIIBFVPzRyAi6Ltw4TCjG2+IWYr3r3+cZC4RVmeaIdE7FTcf82alLw/kWZ
	 AcO+AG9fz5jcvmnxQRfl7FTgkeaL9N+YN73b8Ypg7h4DFbuWIv+lwT/t2eFaMxLJq7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798513128;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=;
	b=bZV917ve/iZrovbk6OptRF8T4ah5HvsTSmvIFwD3JAqKsrDodopmKFhvw3RvAW1BeOy2
	 lDtuA9yLTouGtJlyOO/lxhlqon3VLvZogRyFmYbEz5LcCCdpHzddEZ9JIfn9oSmLwZ6AQ
	 Kk27O+bN3w7w/Stk33crOIA+AGA8Nfw4Bbf/uKfqQRSi6qhbJWnqm+Io48BpQ7Sh/ilF4
	 k8qdh+ZuHrNmHblsbsWo4lQ+68Klqj5iFffUlvT8e0TSwyqRgy8HnHZ8y/nkVY/mt62na
	 9MsHEKSteOFSRmRIB4KdTTo5ftaAgjRxdrvZT6Tjj2qV7P+R9Lduc2dSs1Uyal0kZtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=heerink.com header.i=@heerink.com header.a=rsa-sha256 header.s=fm1 header.b=av3pLcwA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="poAtn+o/";
	dmarc=pass header.from=heerink.com;
	spf=pass smtp.mailfrom=heerink.com;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09CB71F000DB
	for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 02:58:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heerink.com header.i=@heerink.com header.a=rsa-sha256 header.s=fm1 header.b=av3pLcwA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=poAtn+o/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 09CB71F000DB
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=heerink.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=heerink.com
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D09467A009B
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 21:58:45 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-01.internal (MEProxy); Mon, 28 Dec 2026 21:58:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heerink.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798513124;
	 x=1798599524; bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=; b=
	av3pLcwAw0ZvsvCwcpyQdQWbh269bvp1TYYfGtauJ1OsBlQtYdYSh8lGGad1GDbA
	7OoF66MB4ZG1RCmp3QOcxDFyMhUYEUvXSOeMWQAP/hST555HPdWNeiRWHPLOWhqC
	E6Lc7BzNDqeAW6QNwT3Kn3qkgfiwWhA4n04KUMkNTMkpzVDJ1tur9iA+svpiwDDz
	qZKb6lfbgE4l7Jh3nque0Rbjtglr8oyqebShW8nObd6lBsreTE2Xf7C2ofmnwatH
	SsJbFm+4J9YZeTtBW9QtES/y2UweW2zbU85ZhVZBHSv+9usoQSGdmUmTt3M4MxOM
	AJUbIf40CxVoA68owgnfdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798513124; x=
	1798599524; bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=; b=p
	oAtn+o/JQwlPUpxI8D0eEJmlbCiqGtWGdxb0kOJw38jV5M2dSAif/sVaC5aBRrbU
	EYeDStjFCMA1h8zYSB0YHfWo2C5G0+tIQvnOm4gbIdiDKWYSqxcx4G1mKds/rt/y
	kHQWnQeGKeKXl1WhQuOb7tgjcb02+2583d0kLrtPQrqoJovCNGshouI0cKNDr24q
	6HEIYBGME3u78uiql4yCuWSCK8vtBnRYnIleQXN7jb/i/z+2udC7aHuzQDYD1o4s
	hKiSpyyS12HN3mTgXa3xYTEtT7BEtByuJkcaryi4gYgFhPjn68bZOpM56KvJ71F6
	PWVjk5tAEiyDX/T+J+IAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=heerink.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798513124; d=heerink.com;
	mf=PGJyYW1AaGVlcmluay5jb20+;
	rt=PGxpbnV4LWZpcm13YXJlQGtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SURiBdx4Q7cAGb1PDcwmUkVeV+0R3R7igMaYJ8tQi2/Ux+p
	LD+v6KnedQjvMnWH0AB1fAQ+HRvD3TAWIqvo1ckswt1h8btrhVUwfoAZUHh5tYW6
	NeYKyHrYdVuNOyHZTkrspsXssKlD6dZCTmmna0QRH5TR8KeLfZxy2HYFb8anNzgG
	rNh7xNAC46AyBafrJFL8aXbgjtlMN/SB18Skt4oe5wtHcPonX2xu1GSoZaonkHRq
	pZcR6AUq8YATI7auAD14ZLqepM/hCLeyGwk6Syof94jryliqQC/OgWxuYyfS0N8B
	A9BO45FPNxONIrNfoQiIaXw83zrBXxyjyR7tXuA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cJGsd/wiEh3CexbWBxJ1g+E/xdN481IoUrS0JiqAtxQ=:2qsbviRzRGmgVSUl2ss/Q3x/vk3vpCF5ofe8LeGZWBI=;
X-ME-Sender: <xms:4SEzawGcxTMaUophU8t-ShIEYqdW-Q9hFeYlPNm-ommuq4S6jCZekw>
    <xme:4SEza0Imxx8GpZV_aVafu7GIyAFmpucxu7sXp1Zujou-qX97pkyosEnucjaIAlMkh
    34uBWafof2EQjARLGyKdAw6KutGlG1UKclE6v2DpsJpv_G98XI>
X-ME-Proxy-Cause: dmFkZTFP+o9o+dWz6uALJyxEcV/DzMi3mcXCvwYYdrj0bZaJlHsz87H9EFXjqqdPh7FcCK
    S3tUNwBHFTJsq79vohRbc1b2tvxJRod5PtT6N8RUPiwRuailXDTBJr2gHZ0rEUO7/ToRwc
    G1nQLDaRjJtW0+YpUNjL/bitzlsrlMAxfpSZoK/nI1VYmJiEt5oIx4Rhj3EyI14ETpecgM
    zas9AXKipEbcXMwY1eSBhTZL+sijm8jcWWCtwZi6s8dcv0NcgxAt3DUsWO9CROQx7RqxNP
    DHv3FlwNwqFVxrlxcDJYjVbJ5RIFr3xBvfxefCTWH7TDcjoizW7GKX/kl+x2VH6k5TGUZh
    I/2tDQ9/S72vZU30UbtMsxGRdAMbCSYtnw0F0tvhzgEoP3lhwTHDJJKZe70lNN3J4psxHo
    slR65PWuoZSRD0BRtdj3Atyvj3nM2wgb/V023SSlRRK+fPPxt5FFVWcz/091cl2g2qXnVL
    KWKallVGp3U4DYdsX34VryCZXTAB7ea7AVn2wkYVV97ewKbLTSB+JCqigll1TOxwT3E43B
    49Thttl+kAFF1PEdL1+6PrhRkImvQikVhDzk6/85SSu3uQ1NLa4EwMG+RS8wLINCfh8JsE
    q0Id3NsCAjRQWQwcmjNSXQHpYVcHC30mtj4In61pZxwBEh9uE+kjgDv9+tng
X-ME-Proxy: <xmx:4iEzaydlLNQmLHfSOilBhpKvsevmqGdCVKrGIyiD1lZrrRnjgAMh3w>
    <xmx:4iEza86Ja9oI_SHH2nknYuqMvVW0FNvUp_f4bD4mBkmZGFnBwA5P-Q>
    <xmx:4iEzaxuVNZNzrvFEVSiac1ieV5DMWMBmh47h6VHTb0gCex9aIgWBmQ>
    <xmx:4iEza0ge-AL5oJ1F-QIi_bgl4snPqlqpoIZCfWWrjTnxByYISTQ4wA>
    <xmx:5CEzazl9U2xBG93TTKC_XmnRO8oMeApq47ithpsUY97MPXB9UY_UlOpG>
Feedback-ID: i498840e3:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3FED632A009C; Mon, 28 Dec 2026 21:58:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ALuNYRE-BPxk
Date: Tue, 29 Dec 2026 09:58:06 +0700
From: "Bram Heerink" <bram@heerink.com>
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Baochen Qiang" <baochen.qiang@oss.qualcomm.com>
Message-Id: <c9da28c7-51b3-4ae8-94e6-4ca8aab41fdc@app.fastmail.com>
In-Reply-To: 
 <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
References: 
 <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026, pietro.terrizzi@suse.com wrote:
> Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
> linux-firmware-atheros from 20261124 to 20261224.

Same here on another model, with the same card:

  Machine:   Lenovo ThinkPad T14 Gen 5 AMD (21MC003FTH)
  BIOS:      R2LET43W (1.24 )
  Wi-Fi:     QCNFA765 / WCN6855 hw2.1 [17cb:1103] (rev 01),
             subsystem 17aa:9309, ath11k_pci
  Distro:    NixOS 26.11 (linux-firmware 20261224)

Same MHI timeout after about 20 seconds, on every boot, also after a cold
boot. The amss.bin hashes match yours exactly (.45: 3557a7dd..., .41:
e12b23dd...).

Swapping only ath11k/WCN6855/hw2.0/amss.bin back to 3.6510.41, with the
rest of linux-firmware 20261224 and kernel 7.4.0 unchanged, restores
Wi-Fi:

  fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

So on this machine too it is the firmware, not the kernel (7.3.7 and
7.4.0 both work with .41).

Happy to test a candidate firmware as well.

Thanks,
Bram Heerink
