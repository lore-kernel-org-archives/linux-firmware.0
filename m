Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E9D606A31E
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 01:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIrSQ7f1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdvHNYsm
Received: by smtp.kernel.org (Postfix)
	id A262B1F000CA; Wed, 25 Nov 2026 01:05:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795568711;
	b=YteF5Ypi5kTKEV4hLl1+b4CGi2reOE1v/uKBAtwrm51vCHqbhPm/FjfHj/BbBRQTGTBz
	 2W5kJe9iza1m0dA66vLjP9QpQITDLNLva3kWuUeZYaRGEbmc/RIb/C1k942t6QNJKoG2a
	 UiROrrbb3m1wFYwhoqZLxUrCAoja+0d3hLOHz5DmVTad9G8NJq3Kj5NtH2ebpAfE0ksWD
	 4VS/IqFS/UDDBGz5F3SNktwSbntDoJ1EAacEPYzNbDhjtxSvEzC0t2tAljwANHvRH02K8
	 H+rsa6qovXWOJuYmG03uvxOLwYTB5gj9GaN4zsixcsSYukRWK9aafUks6uOWL1CsB9w==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795568711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PhwYaLGdbPxPaPtJ20I4MmSOwCiXxqEqC72UDBldbmo=;
	b=j59B/HdJ3uSE9agXLIQAj1Wj6JjUoLUsbxnIgcljtqWPgM821jPgBZJGTCsyaC2SvGvG
	 e7FJUEdOI7ESlZRlT2Xh8k7N+ZsiUeSTxHsnmAu1/PZFl1sF1EiAwgn+36AyOS737g23b
	 L0/zf2Zlz9Mp5m+attZmpoGDw6k50260wfYQafaVRV6aTlwl5ZwpPcbp5Qn54dTJfvCFw
	 GRHxpnl6GP6e1e8Z+ZYRebqal58fTao4B4eG8zQOMstTCvVyJipo18P+gaW+kt4kZnDFs
	 ve605w2Y0VxkNKClpKlGypbsy9Zgn/nzhSKMSPtNTTPPdl4nPdG4kuNWjRsiXffjlww==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIrSQ7f1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdvHNYsm;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CE291F000D0
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gIrSQ7f1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BdvHNYsm
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0CE291F000D0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOMasfr2287992
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PhwYaLGdbPxPaPtJ20I4MmSO
	wCiXxqEqC72UDBldbmo=; b=gIrSQ7f1comfjJHw+339R3NAZwmGa6BqCA0NvERM
	PdVo8fbpIOpFBSZfVcHl/slksVGhiEfBn9zxgP4RobYoK1Tn+NG8FlXrFz2jml1p
	eiih14sUn46iIl4Mc4Gde0GXxN8yaeeW7n/I01wssJxFa7B131rU8y7jlYsYu7v6
	Xsk1s5XmbGHpeTQG7JowfLJDDy53L48gBsylyi6Rz8wfFt/FB6KD4zKh+nzsciFB
	7PSW4FoXDgqdlc4mNvGHd9RI9ko2mzRQL9LmGnO2cvac7XHb0PglSp+tpWBd7ddB
	yCy2iBA2utLA88I3KMlAnfQO5mcZkS1ivjDyHDMxh9lQvA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5egs9pe1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:05:06 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso951591a12.1
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 17:05:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795568705; cv=none;
        d=google.com; s=arc-20260327;
        b=jicNFIQbb1/wL8aLdVFRtIqdoGVNDsgHSXLZMPe+6jOoSF6PHCqwboyqsVttWRc9LA
         BnUJxEZGY1oh2yNZIGFWf4W+TSYsDsF9Fe++3B59+cyB1FOzBIrsemtgih++EJAzZy3R
         pl6EKmCDJE/sySOhXc6aVOClXQjSyYCmu1ACuvChMAHNCn9Sh2wAm4GllGigC2ULMFDq
         TFR1fYD4UEB/CQ46RyiVxj0jVA3sRub8caka5l4wziuV8Rt5WTBSGw4m/BB0ICjAmQFv
         1RAxG/zeiPJ62TJV2OO90i/nxxCc1NjM7Wt4c/jFn+DMpZTcFC4i9Ay+jarxbr0jK0LA
         lI1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PhwYaLGdbPxPaPtJ20I4MmSOwCiXxqEqC72UDBldbmo=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=QhWkjSPpAhS9Nn5YanMzyr+TlZ9yyK2gHNd/+JF82ej593jxxMwz8krALE9qWgSMSi
         OTil+l/VpKUSWbAfTdpeImndpvYD6hZVUmWVLztE1pYXOAWcEHpHdH2+5yEdvB4XRMgk
         8/B/+ew1zW2K9jAA0e4HgcdijPJy8wiSUOy0UIoAQFuSpKELnqbmA5u/uyq4rcUBUNqT
         Yu3FbLL1UfoS5xTLjUlEw1Css9Bz6PzrXcOP2T4774hDi073hmwL7dP7FFAt8FITWX+l
         xHyNAkOAhh6I8yWsANuugqkr61gXp/F63o/4U3gD22PmgGrxTaqnfozOOQeLJ0NMgG7K
         +AgA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795568705; x=1796173505; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhwYaLGdbPxPaPtJ20I4MmSOwCiXxqEqC72UDBldbmo=;
        b=BdvHNYsmSKJ4Zdd21X1x1wG7C9rl+npZexQkTI6DTK2NpItItiajAOX+5G6CE/E4TN
         8Qcpr6LyZCQLIffu2kME+FLm9x8czDXHcJDNiTp2Hy4Va0ATMgDARXx/5inR3NBevEDa
         EsFpBuPesI7JFJD35MrBRwn6DJUAAAQCUTuYa+VE0xVEMMUjuyc/ie0QfmdUXZUp6tZl
         GPPVM5r+/OEDqS2PAR0Ztrhq7tI76R+E2nEn6vDlL5tQ2N1nk3prpw49gt3URjS3fwEg
         9MI96cAcesHMwIpaZvnM8FiIkQ2lC5k9CAsrvLfX0apgW0ZSHTiGhdkLy07BNaLOLnlI
         dvTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795568705; x=1796173505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PhwYaLGdbPxPaPtJ20I4MmSOwCiXxqEqC72UDBldbmo=;
        b=BD6yfK+CIZkVGGOQkEoVONfzrg6hebDGBC4n46zKfpf9IM1eR93rTi/lqUlGIrD1KI
         ZPz5b/iCnKRv5d567zxrLx0kohMsuEDZLN8Z/yyakENjwSpzEixCWrdF3VC+2YNm2z7c
         U7LXbP2R4ZR2H11KtRPHZGceOxE3LUiuP0wl69R9/gi79CavK0CKYwq7Ata0mnn1Uhwe
         hxbK9e4eHtnNCiYCedpoxT7ORXSw+E1Iy4ChB+Z2RilETG+T7p1gNXmpiWLhtboR5TWQ
         ArYyCCP23lXulwoyP5C1IevoAXiN+y1w5fqZD+Qn4Ww6OhC1O1D2MbHFK2CbCovqp03F
         NESw==
X-Gm-Message-State: APuU4Z+nYYrgmriLOhS7kqKoPmbkSWvmVnEt6yKjSJjAIfxBq0GvEjj9
	8fCL8cvNYljRvH02AqPYhLn6M0TUATBqbFcp6fjokwJT20Ex9iINyRkvjXWwIDPErj+Zg13ZRWR
	NhXkuXaGqMtH7subTSu3Ti/xriLV/7IDGd0z086Z7reRJq1FROdslyWZ3Q372S/+qqnjtDa3hph
	PyTKL8/zzZziWij3PmKIz3YS+evkwPclj7DGu6xA==
X-Gm-Gg: AZFdTZewXZhQ9McJF7AIZa/lSPTIK/hQAKJCtLYYX3P7yBhbzml5TI680bp3V734577
	kDYEkNPj/T9D1vHbamNojb5jV5t3d710fc+f4lkUPOvqDEOr3tYEGIG2evM7I/7/cDfkz6OnxOg
	RrWBHlN5iSB3r3ahLsmFU+uts1Uc758I6Q+fFtqg62q21ULpnckj9ZgcUhWdmpt5egUh6k5ec=
X-Received: by 2002:a17:90b:3d90:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b41cb42c13mr13583380a91.61.1795568705389;
        Tue, 24 Nov 2026 17:05:05 -0800 (PST)
X-Received: by 2002:a17:90b:3d90:b0:3ab:b39f:41b9 with SMTP id
 98e67ed59e1d1-3b41cb42c13mr13583362a91.61.1795568704817; Tue, 24 Nov 2026
 17:05:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com> <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com>
In-Reply-To: <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 25 Nov 2026 03:04:52 +0200
X-Gm-Features: Aa3M54qMvLs5cBnDRswAZgdOpuXnBh9sUQwUHBORmFGvIRmonz9pJSF-D5cNP2M
Message-ID: <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI1MDAwMyBTYWx0ZWRfX3HW8Z0s070qI
 DfMO1GsCOlPY3SYHvd+DPdGsFV/FwW32GRha9trt8SvXd8SjF/gnXhixLKANteBDx3l/zs8t0ym
 5qGIsFdaVM8Y3EA8JpNFJgLJMzRmd+uZ0LT9DZCyOnpzMR5+RkAI0B7K1KznuXZDhdlY4ZpUKss
 +W8TJraQzJJUNjy2ph/RIKOoKo2V2H//hDBG8ql8PhgJRHGIOdNWqSf+CRPxs8QnC8OjCkaVkdA
 7QyiTGl2gy2C0TOG7nfH+klZwuXhK6alGRO3MtuA0oVD7BJUo7zbKJopFAhOO+PieQiieRozTWr
 /fLPDL38q7KoWBYXlj6vvyifjLyq45ikvSsd3RK0DNrIqBIaRFeYRQkDVdofRNTjNiDIVw9TY5/
 WCExWa9ftU9RzYLv4TEdmx0ZqJXFQkjyEDScevvd6zhhIP4d7MhpqHvlCgJXomLgdflItlgcu3c
 6DebdVx8H/KBxfXtICg==
X-Proofpoint-GUID: TM-l42nDLrVEhrmd-Ibzgl-3sgfkQCIh
X-Proofpoint-ORIG-GUID: TM-l42nDLrVEhrmd-Ibzgl-3sgfkQCIh
X-Authority-Analysis: v=2.4 cv=Zt54uN7G c=1 sm=1 tr=0 ts=6b063442 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8
 a=A-gRfYa2Y9te7RZ1CbUA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI1MDAwMyBTYWx0ZWRfXxDkcorAdSaMK
 RtC3Ymdfv9FLa0RtJ29E2vV26BZuQtrZLIz3YqjSAxu5OuHAcpIwEWJWHF57hdTyAXXcsL3Y61T
 N9mvYSRxsSk1n8svqMXHlGZOSloHZrY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_06,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 adultscore=0
 suspectscore=0 spamscore=0 phishscore=0 impostorscore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611250003
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 at 19:27, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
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

But why?

P.S. please don't use HTML emails.

-- 
With best wishes
Dmitry
