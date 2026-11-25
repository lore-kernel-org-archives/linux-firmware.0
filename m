Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65E3606A321
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 05:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ck/oL9lY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXkFxHJt
Received: by smtp.kernel.org (Postfix)
	id B0D351F000CA; Wed, 25 Nov 2026 05:17:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795583877;
	b=eVNIN/rSdkC40qjcWYIkSvJhqBIUx/A7aDL1PMiWqLhhQAQkjlJ8D9vLjzzcO+cgQlmD
	 ayrMqyqY/RyRqRSl2dCzTZYPlOsmqaqngNryTRcwUhpMB1N86OmJlBZ3W42aNDWKpnISD
	 TX4to8osnsFtJacgld0SX4pQinpwtZ2PfpaibJ/IH/wrCl3guwau1UWxCfXuONUmSOplJ
	 rDk2vP6GTJCQ25hoe6Y3HP8cor0+ywmmppGKPAAvCcDNe+T99ia3LhmT+ToPNdG1aAf56
	 cT1zyOvpY72pgTm3+CIFdxaUmcv9ZOu1nD5lzVFOPfbwHpxZ8t+rfr/spM+Kd3j7XsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795583877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oX4/RRnJv95PQvJH7DizlTKwUdKCt//aqn1pW4OVWnY=;
	b=U09xyNTxpqJ29Jaf58K0LNC/mLMAFQUoIl7fgo8nUMS70/aWsA2dT5S47kLhRm38F821
	 cwztN4DQcd2qDOb5OzqXmAUXdZ6X+LsKg2WWcPJZbs0uMquSuS/orf0rAg82sLPVOm0Ex
	 anNpZmyh3ICFpVJskbA2XupCe8NbijHkwnr9bTpCFZRIxnp0Hc5mD68iumrqXBHTZZIpI
	 v8lpDm7yUEAljgL3lq5D8eG1M0YSUBkWWzCKAsW33EvlaZEKsixSVd3CCPWs0e16aWrTq
	 snAtJDvTRH049OawnmB3rh8xJUkP/AI+FJDIPbVz/g04HO12/h/zj7ACmIICGMTfRSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ck/oL9lY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXkFxHJt;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 835441F000C4
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 05:17:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ck/oL9lY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXkFxHJt
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 835441F000C4
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AP2BVW12597383
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 05:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oX4/RRnJv95PQvJH7DizlTKw
	UdKCt//aqn1pW4OVWnY=; b=Ck/oL9lY4jCiQEVWP6V6Z6A0PW3bWHnLzl+pUssM
	Ww/boSQefACxjTaJK41vUthHfMaCuL+/9HSbJX79ctpW4s/1rYqNz2wy79OCm4+e
	K6dv+clwmzfWU5CtMU4ec4lEK+EPll7jLB0KmJK/C4A4I4fC8zuY/2zrFY6PoXDj
	kkZlGP8vCLF9I63It8GKkGLmcBVEQ3Ei/A/bKnLFDrbBPTkxKjWLOTjiyiTqoFuQ
	QqwXimWxQ0Pv3kVnlf2wwFWIabFC/HDWAUeRz6rtxyrWAVlmlhJE6KMoXiB29/n4
	BZ6l4yyPKHYfQmivHE1nQRDyv0XpvXwSiMYuP02goiXF0A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5gns9tp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 05:17:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so4702095a91.1
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 21:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795583874; x=1796188674; darn=kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oX4/RRnJv95PQvJH7DizlTKwUdKCt//aqn1pW4OVWnY=;
        b=gXkFxHJtwYrKk1oh1iJZkMSLrNPKyuAAhfAZcKhlTnMj5NaGbjpj4AYCVzCfMnSo3X
         UYhlsounzVsdfqDaE9iBRoWMc+L67d9+3Ke4/11AIA9WXQne9jsLESecMRroJjnmBLUv
         cu+BOrujDbtWGvCA2+nBVdQmVIObzNA4gm3wx18wR0r5ozkdZwKV7hkQDvoiejE//Six
         GjtLc69KJacjGgixgAi8mdmgQt3siGwwGU9SCpVfZSo5yjthR9npxm92OiUwTUlZVwst
         a5w/HGGnfkPCQuIDi1V0dm4xmqIaiwAR5+FnMkDxt1sYQ4MJgo4SceCoG/MMQaTZJDNd
         fGXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795583874; x=1796188674;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oX4/RRnJv95PQvJH7DizlTKwUdKCt//aqn1pW4OVWnY=;
        b=lIAACZLAvI+SghInHI+KjYmsfwBFXTM3mKhJdcBIB0Ip5BmThWeDiJh97flq9IqOe0
         YRW2NquPnBGx+iJSFN7xU9zfoLbzqxT2FJCRiO+JkXF0Y5wDDlVvzn9xEyLqKVe59kI9
         ofYROJbuwXhjUScPfikYnXZqVV6+HwEMh5KqcTftYWMhQ4VZhznUHmsSEW7eTAJq3j0f
         9flGhlcnRmLWEy0qWCuzhKsD1NgglI0Do8T0JTp3FwuNw1LSCLw0iRyXWe47dWCvKbX8
         Aw1QLjIA8XqdJeU5WiBeyQRufvquLnGR0ouMkJ23txY2NwU/s5eiiHlhZiVwRCBzM1mG
         egsA==
X-Gm-Message-State: APuU4Z/E73G3XT/ODAgmzMXUA1bL5CB0J0XqacL51QK3pq+e64rX/vg+
	HK9/QWyE75yZzmLj9SVDFcdh/U7BH3aFB4DioFewkje0RK82l0VDeu584J9XlzBfQbB1HtPbxAg
	NX6cvM8/5+iAp7HjgcBpDo10beayZNN2OCfaSkJsOUMQBf0xaMdqLCgXhh8oPLGD5ro959i4=
X-Gm-Gg: AZFdTZd1e0s5q/OI5V1KfZ/S4kN8V3lPcvt+b/5mCsNXpWnWCbuljfHnQ0fwxU76Ftc
	E8jWSOf3KigrLt4EkxuKY59Uei9fNT166jjaagqicSJfIpgSJfI5S2aNrEXM7VkWcdtCcsDBELP
	MXqW5Clior6uJFv1OmVyG71pLGU0C9rS1K/Sw17VPMmzh506+20sJsZhVDhgVYDIuAHRtXQJYYz
	xZM7wh7qejOYCF+sPW3NIrvR20oIUekUv8YNHTCvbLgdbD1ld8VRKqq4BakfnW72PEEWsBO1XmP
	5jnEvl6yG+OKnWJCR2iqXd09hzJz1SUjiwmZJ11naO1qFGHDBubjZRuhp5vSMDPjvEwUE4TO5g1
	GZXvhn9CSzl2jZdSg3BxU093/lyM7Gd3aR44Bz/OOM1t0e45MgpPla7/daEh7OQJQpQHetfeOW7
	ZpyQ==
X-Received: by 2002:a17:90b:3b47:b0:3b1:83d4:5d33 with SMTP id 98e67ed59e1d1-3b41c99524bmr16220768a91.60.1795583873693;
        Tue, 24 Nov 2026 21:17:53 -0800 (PST)
X-Received: by 2002:a17:90b:3b47:b0:3b1:83d4:5d33 with SMTP id 98e67ed59e1d1-3b41c99524bmr16220748a91.60.1795583873105;
        Tue, 24 Nov 2026 21:17:53 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm28894098a91.15.2026.11.24.21.17.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 24 Nov 2026 21:17:52 -0800 (PST)
Content-Type: multipart/alternative;
 boundary="------------quPP6FDDuViY60z5JAabk5YW"
Message-ID: <4e02d152-6c8a-4c41-8b01-bd61bd6fc0d0@oss.qualcomm.com>
Date: Wed, 25 Nov 2026 10:47:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
 <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com>
 <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
 <CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com>
Content-Language: en-US
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
In-Reply-To: <CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com>
X-Proofpoint-GUID: gMmruPI6WW0PaYvZY9PV6tECc5XSskaG
X-Authority-Analysis: v=2.4 cv=G+SJgNk5 c=1 sm=1 tr=0 ts=6b066f82 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=r77TgQKjGQsHNAKrUKIA:9
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=lkCiBjLT4iIoEV5EKJgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=pGLkceISAAAA:8 a=raaqjnPfXdCcV8nIVHgA:9
 a=yAQ1mWwLkBS0ckjV:21 a=_W_S_7VecoQA:10 a=lqcHg5cX4UMA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI1MDAyMCBTYWx0ZWRfXzkrwlyveTliV
 TmaX5ZrqEzNTyB/bYt6LGYi5qvwVrbhhZXy5BLXJm0XER59ZbQK32SEKxAHOWO2LsBOhYDOBwnu
 gOoYVnkPj+5LpH9EGxEtArv3q0427sk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI1MDAyMCBTYWx0ZWRfX1RPDYI3p5hYf
 copFYHsKjj2oHeIAhkgx+FirU9MQUiVM4Pma2S5gs3eIQMKqd/KUYonM5ITsKuflsgmqOUMDfGw
 rFfxI09QyiTwgJG0+fTpNW30wn71ajjFaeLGvgF5G/yfR/YNv3qpQGSWOy5HHvIxGmNuOFSatdm
 asFCyPB6aGQFadVszNr7ezaK8i9XkFwX6SqB+vVRfBn0kZB3L3WoUBIUmU3jUMvOYeUzLAzF9Sm
 O5ELIUtPrGXSTKo+2zuE0E/VOsyWjThpC8uJlxhD2tX1SV96shesDLN1BUIFJvEsxb6TgOO6n20
 ErbcgZWkfOlDIVKtp9W+phnU1AE0LPkbcCti2WeFo6Kd6pg4R00duahzljtHgf/3DNYTGSoO3dF
 21iHM0h1UZq4zPdYwDjiYk42JBIjf1djVWBNboR5ClOp6KHNNSM8XG0JtW7WNZVbQ5B7BxXRA4t
 EsZJMFJ7H5txrL+deRA==
X-Proofpoint-ORIG-GUID: gMmruPI6WW0PaYvZY9PV6tECc5XSskaG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-25_01,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611250020
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------quPP6FDDuViY60z5JAabk5YW
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 11/25/2026 6:35 AM, Dmitry Baryshkov wrote:
> On Wed, 25 Nov 2026 at 03:04, Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
>> On Tue, 24 Nov 2026 at 19:27, Saddam Patan
>> <saddam.patan@oss.qualcomm.com> wrote:
>>>
>>> On 11/24/2026 9:28 PM, Dmitry Baryshkov wrote:
>>>
>>> On Tue, 24 Nov 2026 at 14:43, Saddam Patan
>>> <saddam.patan@oss.qualcomm.com> wrote:
>>>
>>> The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
>>>
>>>     Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
>>> +0000)
>>>
>>> are available in the Git repository at:
>>>
>>>     https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
>>> dsp-fw-nordadsp132crm
>>>
>>> for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:
>>>
>>>     qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)
>>>
>>> ----------------------------------------------------------------
>>> Saddam Patan (1):
>>>         qcom: update ADSP1 firmware for nord platform
>>>
>>>    qcom/nord/adsp1.mbn     | Bin 3470272 -> 3486656 bytes
>>>    qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
>>>
>>> Missing WHENCE file update.
>>>
>>> WHENCE file has already been updated as part of the adsp.mbn commit
>> But why?
> Also, if it was already updated, it should have been mentioned in the
> commit message.
WHENCE is common to both |adsp.mbn| and |adsp1.mbn| and has already been 
updated
with the build used for |adsp1.mbn when adsp.mbn pushed|.
Therefore, no further WHENCE update is needed.

I will update this in commit message and send  a new pull request.


--------------quPP6FDDuViY60z5JAabk5YW
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 11/25/2026 6:35 AM, Dmitry Baryshkov
      wrote:<br>
    </div>
    <blockquote type="cite"
cite="mid:CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com">
      <pre wrap="" class="moz-quote-pre">On Wed, 25 Nov 2026 at 03:04, Dmitry Baryshkov
<a class="moz-txt-link-rfc2396E" href="mailto:dmitry.baryshkov@oss.qualcomm.com">&lt;dmitry.baryshkov@oss.qualcomm.com&gt;</a> wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">
On Tue, 24 Nov 2026 at 19:27, Saddam Patan
<a class="moz-txt-link-rfc2396E" href="mailto:saddam.patan@oss.qualcomm.com">&lt;saddam.patan@oss.qualcomm.com&gt;</a> wrote:
</pre>
        <blockquote type="cite">
          <pre wrap="" class="moz-quote-pre">

On 11/24/2026 9:28 PM, Dmitry Baryshkov wrote:

On Tue, 24 Nov 2026 at 14:43, Saddam Patan
<a class="moz-txt-link-rfc2396E" href="mailto:saddam.patan@oss.qualcomm.com">&lt;saddam.patan@oss.qualcomm.com&gt;</a> wrote:

The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:

   Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
+0000)

are available in the Git repository at:

   <a class="moz-txt-link-freetext" href="https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git">https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git</a>
dsp-fw-nordadsp132crm

for you to fetch changes up to ff57e126410d68ec1ec107f3fc14dc361184973c:

   qcom: update ADSP1 firmware for nord platform (2026-11-24 18:08:26 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP1 firmware for nord platform

  qcom/nord/adsp1.mbn     | Bin 3470272 -&gt; 3486656 bytes
  qcom/nord/adsp1_dtb.mbn | Bin 73728 -&gt; 73728 bytes

Missing WHENCE file update.

WHENCE file has already been updated as part of the adsp.mbn commit
</pre>
        </blockquote>
        <pre wrap="" class="moz-quote-pre">
But why?
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
Also, if it was already updated, it should have been mentioned in the
commit message.
</pre>
    </blockquote>
    <style>a {
    text-decoration: none;
    color: #464feb;
}tr th, tr td {
    border: 1px solid #e6e6e6;
}tr th {
    background-color: #f5f5f5;
}</style>
    <div
style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">WHENCE
      is common to both <code>adsp.mbn</code> and <code>adsp1.mbn</code>
      and has already been updated</div>
    <div
style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">with
      the build used for <code>adsp1.mbn when adsp.mbn pushed</code>. </div>
    <div
style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">Therefore,
      no further WHENCE update is needed.<br>
      <br>
      I will update this in commit message and send  a new pull request.</div>
    <br>
    <br>
    <blockquote type="cite"
cite="mid:CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com">
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------quPP6FDDuViY60z5JAabk5YW--
