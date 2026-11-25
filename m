Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDD7606A31E
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 09:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQjYbqG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvKeBcKB
Received: by smtp.kernel.org (Postfix)
	id BEF621F000D1; Wed, 25 Nov 2026 09:50:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795600250;
	b=cALifKnkX2FJgYbHpH6w/GbBRAnJ5T2kMP1MJtNkfYjK3qAuzeAyUkQmXzp/Z/CYBt6O
	 284i5E+vwjszgnT5rxjIMrTPOV4ho2tn5cr3QjcTsIUYyKzhEPwrut7df+L/tfIZ12b9D
	 w8u+NfPrYZRSDIu6uL10coXXKgx6NHe/3+cRGXYsTl5vypXY+uxp2PenZ4wPqFvPgNcVd
	 OdGCotPCO+mYE7LZc/sZUcPTyyGIr/w+8ipMG8bjJ9ZIn8dDTfSKm1JObk6yh44v0yRAx
	 2IxyHU09+5b18UP4+97gCUcXwiBs+bPJ4nuo683VmGKqOVswdukngMvZqbUkuK3+Ozw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795600250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3auGGd3yNt2i1q+pS9Fh3tBDb3hZWQyT72B5FssiXE0=;
	b=DDYVCLOiXGICle9ugtuSVHEnFUSyeFU+gRtGLo+5W8zm0S7oerhByPRPeGFOuxVTif5v
	 OovVIQmkqaMsvk9QmX6ugpnNMxYBia1mA26sXLSa1OTxFwwzPNZhZjsM061GuhzTkJo+7
	 CEKkAP5Ym5wQ9H75f1bCPjg7m3lb09Tx5tDghIjFWEJpULzVx8VH5Ofbvp91GM2kN7SA3
	 mUz4+Gs4AIV2qf6GK/xdrYQw6TZxL4Ai9GDLGVXo8BrXg+xTSInNJRiNb70F4hioWLXZ4
	 4uK4qXCoIqaADB9hRWoSe/w2mvmIBjYUcC7xXzQFZaEwjwkEdrv3fALW4DN4ztGRsWQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQjYbqG1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvKeBcKB;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87C881F000D8
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:50:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQjYbqG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvKeBcKB
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 87C881F000D8
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AP9mtNp799528
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3auGGd3yNt2i1q+pS9Fh3tBD
	b3hZWQyT72B5FssiXE0=; b=BQjYbqG1NV7XkqKRZE8r0FyBleoyzgl/1E1I2CWU
	iHh8OvcMdraaFKGR3SwCYdek+OrbxNjHhBsUn+2Yn9DTAEXg9RYPAZ7BL9Wik8xA
	SRGwnbsk5L+jzzvbSOFzSVZ0+4lGMzOO+zQ2i5KfO2WqnFmi3nmu1Xr5yfcll84j
	TFNG/bPFFQLzykMywuO0FdlVQR/YOZPDkThRyjeGJnormK+jHup0rZAGocdH4WUN
	klApIOXcQ4DKG3PO3d9TWHeYvZRutIWQn3QPJ+h8cLSd3OvOCNlo4jMZCEjaRJMt
	OdlIdC6By9KeZCWY8V8oddpU0mjhDfT7ohVW/afSHwXk9A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5n6rt1pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:50:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so5560276a91.2
        for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:50:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795600237; cv=none;
        d=google.com; s=arc-20260327;
        b=TpCO8i5h/Vb+sL/aCDAmTIG1HuDO4DC1eoMqsrztF6D9jM7FK3VSLCX/vB42qw1kBC
         EXZ0B8Lv48vJB/p2Qhhg44cqhXH/4hIqXN/GNjTSw+7PvcNbgnAYho+1LZI2ZnezvFx4
         o4Y8Q2opMT9z6vQ2oQ1b/Yqf5tcAncTV7GK9o/e2r+oJTHfwb2G20yp/K0tsM5XGyNOV
         84Q/XsoA4HrfjoIv6CB4uwAsR7yCXPTlrCyd6DjAJdvz1hjsg2CTTt/Ofs/nakxXnQbB
         blpc0fl3VKE9V6uM5MnFWJxDZfd2hQw/S7Xm+nSavxCyuR81+Q6++2WMCeE16QGmFPx6
         7Gcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3auGGd3yNt2i1q+pS9Fh3tBDb3hZWQyT72B5FssiXE0=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=CFyen5v+UUS8G9Zfu/sbz2OqC3DI2YvPJpkZF93aLYZPYuVqUp6PuefaE7NMaBE7iS
         ZvxugyS+H3/CYLOYbnmZ76Z4+FW7nFtsdXCRPhsox/uR/2UyyAj0Qw1UlC5Ukzv0m5XH
         qbheD/BY1SuulK69T9ydWOfmYp89aK5koWHy+/vD2ZOkt3V6Tz0FSe8IF6d5i0sAo+k1
         uyKYfAdr3lg9O3gHD+fqRxyF/vSBpcrF2iP1eNH1RVQQ4CgfcN1XQtCQe0yGF66Gq44j
         B7L10DbP69TtTyQzugK1H/TrIci6iAgeooZHnacHcwPPLCzo45HGZU8JGwMkG6NkZ+4T
         nWpg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795600237; x=1796205037; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3auGGd3yNt2i1q+pS9Fh3tBDb3hZWQyT72B5FssiXE0=;
        b=hvKeBcKB6BSrGmlKxV6qva3dGi4glF63NHhOq8LiNzDNTf4JeUi4r9Zgb0UpFlSmoQ
         vAV7nTccOkiT6WRG32JsEtWXGIGhMmxizcwIrgQ5id9R51uI/h4bmC++7xPvidx9/zXU
         1+EpwsfsW9dmI56IWkb/TIV0oAHsKs3YLHn8nhXDe1/kfdw5xuYLviWrkptvYDFvZnaN
         s+J0tk8/53lR1cQwRTps5hY28GLJDLouTLw4BCc7dHh1z9WSCq9A3lcYFuM7T42AsD1x
         FbMMzEMFHbdEvr3JRrLV74ZDsK5iFnnYONbm5yYaOt0Lo/mg/q8KhuV6cEPEo3VEv2VP
         HFpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795600237; x=1796205037;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3auGGd3yNt2i1q+pS9Fh3tBDb3hZWQyT72B5FssiXE0=;
        b=gDFbPQOoTmrA58iEs6narQ9ue1oEZRxrQ2qX9qy53s3r8u5lnftHKVK46di9PMMO5N
         vq46wi3tkStUoxyLvYBm0GEIxb00W79Skdnuz9fvONw1MwoebUtHkj8GvMKUi3p816Kh
         JauZn7b7fcfvMI+jvRN/K2XKEno3QnrDP0EyRKLDCoOg/cn0wnGoZbQW1K/2mWLibKK2
         PEmZ2sMq8CYddvhhomDS533ecwpofGZ/XyVE3EFipRv04jEwj8/P+0+dl1m2741oC/uj
         tjFOmLdO0zOCCNv3ACAOqubXD2bf425cLIhqUHg3WLGhmNk1XlV/gdRG9KhGHCnZGShf
         96Mg==
X-Gm-Message-State: APuU4Z9I5CS3rVma4hEfbIdaVi8NDGarLM8tztfvAriSfo/V1vcjFukk
	16kLvEjGURXSWTYGH32IoIh8jJHXsCcysjg2ELcJJLGoCYd07dfDkxydXOn6O8ix7LoKd7nJnfa
	JYbCx2QR7sGOZmzEc9s41dNu4aoVxPogjOI/3MpHwzjK8GTYZO6ENBYAxOxxq8Kgc4iUhz6PLnV
	JYLqhmgzNzbTPveh9T8VPA/adv2UBVZ4Gn/vS5Tw==
X-Gm-Gg: AZFdTZcwmmMRMAGnK3OXvtEq5R28ze/Z7KhUlse0Vs7+nhiO6d8fSc6ArTkm0atbQOL
	SLyIDbHNOVNB8mtqnUJh2C9VhB1JU84m1xyJYUU4Km9ktjkS5cK1fD1YifsJgLx9JEVcvhWApZ3
	yibrrlfoL6tSub7/wdBUYumDzhTVRCngpb+sYcmgR7Ed7k561qlwN2KvyI165s9sKpvbdKmZw=
X-Received: by 2002:a17:90a:c10e:b0:3b3:ae76:b880 with SMTP id 98e67ed59e1d1-3b41c9744f0mr16962391a91.53.1795600237154;
        Wed, 25 Nov 2026 01:50:37 -0800 (PST)
X-Received: by 2002:a17:90a:c10e:b0:3b3:ae76:b880 with SMTP id
 98e67ed59e1d1-3b41c9744f0mr16962369a91.53.1795600236529; Wed, 25 Nov 2026
 01:50:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
 <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com> <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
 <CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com> <4e02d152-6c8a-4c41-8b01-bd61bd6fc0d0@oss.qualcomm.com>
In-Reply-To: <4e02d152-6c8a-4c41-8b01-bd61bd6fc0d0@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 25 Nov 2026 11:50:25 +0200
X-Gm-Features: Aa3M54rePu5etsbtGpdRHq2neshV9PWjFLUsJzV5O-6HAPDsoP9DTV4sTvAEZTQ
Message-ID: <CAO9ioeXLfiLsA5NDv7cYKNhBeWUY5q0nMZ8GmF1nZWgcf+zZbw@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI1MDAzOCBTYWx0ZWRfX1Lef+qfD3adC
 UKFraDet2Zt57qOLSKTHbgNE8ox1AMiC8taq76krTlHE+9ioCH+ndkk1jBcURsW/SwdyfP75rdG
 hPzd9282RDPsRn0IIv52LEz0N364NHsJvhf8pnHIIL+3DAPyfrLyS9KtwmfoUwA24X3C8MhAVI2
 iId/qO8WUeEzaWklyTxGSdIJP7ProR7Cj4L7e1HN2qVj/7LZiq23/kCT09w1C4rtP8yMTUZeYKX
 Mf8WBBeDAXIMCCXpgQo68PUX9WgXjLgzbP3z+NdjlZt1iNhhAR9YsKhHX4p+1uBhKsGcWBm5/gF
 ll+XFczJLFlv6XpDEBe+NK2frCJb1CyuQYLNyTb6i/cHms+H3unBxm+eWco/RCCpaYNppPe2GiY
 h1PVAKuY0rTpVCBS/Ve6ldyf8zEDQdJKLxZeQYOV0IGs5Q+6GdGWWliXn+9tP5+rwJjo7IC3HYf
 HrAyIGlGJVsVNCPl1IQ==
X-Authority-Analysis: v=2.4 cv=Voa2kO2n c=1 sm=1 tr=0 ts=6b06af6d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8
 a=OYgcQZ-UKwdPLQHJTxQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-GUID: DtlktpayM4Z-2ZIlV6c6t1wZf-fsdnAn
X-Proofpoint-ORIG-GUID: DtlktpayM4Z-2ZIlV6c6t1wZf-fsdnAn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI1MDAzOCBTYWx0ZWRfX0BMk65f847uG
 YVACPpLX8cDrkxn80M5xfqYR2pHyBpXl0qtfo/FP5mW0FUGD+xxLcmBEDzfhMrLhes2cb4v11xX
 N9OL1n7fL12zUV1mQHd/Zgwpat1eIVI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-25_03,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611250038
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 07:17, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
>
> On 11/25/2026 6:35 AM, Dmitry Baryshkov wrote:
>
> On Wed, 25 Nov 2026 at 03:04, Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, 24 Nov 2026 at 19:27, Saddam Patan
> <saddam.patan@oss.qualcomm.com> wrote:
>
> On 11/24/2026 9:28 PM, Dmitry Baryshkov wrote:
>
> On Tue, 24 Nov 2026 at 14:43, Saddam Patan
> <saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
>
>    Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
> +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-nordadsp132crm
>
> for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:
>
>    qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)
>
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP1 firmware for nord platform
>
>   qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
>   qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
>
> Missing WHENCE file update.
>
> WHENCE file has already been updated as part of the adsp.mbn commit
>
> But why?
>
> Also, if it was already updated, it should have been mentioned in the
> commit message.
>
> WHENCE is common to both adsp.mbn and adsp1.mbn and has already been updated

This is not true. It doesn't _have_ to be like that.

> with the build used for adsp1.mbn when adsp.mbn pushed.
> Therefore, no further WHENCE update is needed.

Instead it should be something like:
While updating adsp.mbn commit abcdef ("FOo Bar baz") incorrectly kept
the same version specified for both adsp.mbn and adsp1.mbn, so there
is no need to update adsp1.mbn version now. In future WHENCE will
track versions correctly.

>
> I will update this in commit message and send  a new pull request.
>
>


-- 
With best wishes
Dmitry
