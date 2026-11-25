Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E371A606A327
	for <linux-firmware@archiver.kernel.org>; Wed, 25 Nov 2026 09:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MWSy/PEt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y66rxiWH
Received: by smtp.kernel.org (Postfix)
	id AAE561F000C6; Wed, 25 Nov 2026 09:51:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795600317;
	b=raMnLLjFw4OQJrIyZZ1UOxYR4mJH4fl8eMp12QZJ44b9ngJn3XlPe1636J0uVuX+rHf6
	 bfSDNXDIYsj/MqHkFKLm/p4b/EQJTOX/hNj5odQIbBqEbuVBy3u+3G27es37vJzbJgWyY
	 aJf4cmMyvPuABt2Rnr5adRWwjP2BVtqmcbSuAchPSvNWhWuHGnuvxGOAIekuAlABX1qjE
	 QvfAQdD0F7feamrPCliJYQtMJrJrfbADMZmOXWJ2BqVYMBxMFfjN1TcDYY5u9JuMoiEi0
	 OGda8WR7X6qgZ/f8bw7Z9XUiId33isenz7sRtldB1nbHcNz+QmWvJDP1fLduI6Q7rAA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795600317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d4AYfG/Aytr5OxWkbLf4f3j02EAHpzRi++lNTnypSJE=;
	b=kU7yU91DojZ2JzeYgW/1a+41K5/ltRDjn3pcLnbYuxUZOBVmhMP9fftGpT3HNGt0kOYK
	 vFawZwWfJ8vEp6Q4drQrwZIGAo4ktQ2MtnAji1BbalSnrx5gnz1+uMgoXRUPUHhgUlFc3
	 lc3roUPiyWv0OqkWAFUOTxz3KE+/6JYzie6ScBXxYJpWticTch9RQ9mZO6D3KbKI0m3gz
	 bAnfaEYORfvhKFvH+95MV7ic+i2dbwWUprNiJRexm2j32zQ7UdkoZCd/DlGvi3nHvyICN
	 Yj4PckiWmddqb3WMzC4vDwvKvBR8LgVGQoIc2m0MDO5zsXGgLGm/NHfgwb7kN1K2O8A==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MWSy/PEt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y66rxiWH;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AEEA1F00A36
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:51:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MWSy/PEt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y66rxiWH
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5AEEA1F00A36
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AP9mllf3642767
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=d4AYfG/Aytr5OxWkbLf4f3j0
	2EAHpzRi++lNTnypSJE=; b=MWSy/PEtgcKiQr1OPUEp6gUqwiwZ+Jya7hYiwxxV
	Wy2LgTOprivgmhM3mgDQxlKTLQNMRfMRJH0ao0zRZmDJccklBc0Pj1uaNV3Hbwga
	bfPPZ4kDKIdTcINMVzV0P+WX/nKj1KH8+Nu3N4sM0eeBX8hDRxDTb8VHazf8A8q0
	2aLsaYWqHxPI7Q6vmwEN8Rh1qUepvxNEYrpziDyFxiv08bhhmQ46gsYIRfFhuXWn
	UZCDyfm4a61t0HJDT1SIB1U5GBNUBCNjTDgy/lw0t+VKY6vKjvGzpEk4jyLPi2TF
	gipwiZTGlUFmV8D8tG8IG3x8ZEg4GSxpmCXJD+WvZEdG7A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j5mc2a6ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 09:51:44 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so44548255ad.0
        for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 01:51:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795600303; cv=none;
        d=google.com; s=arc-20260327;
        b=Qjqgeyr+y6qJ3jmXIufJ4dVbkmEMGBjr8cRXN64vlgwhl0Jo772X92mizosNfZnUhS
         rtGDDmS4CUKZeZePuIP2q1hzcnsXeVvE8GkOcSauPMN2gUnrK87qMrKf3bwJemtuxwmG
         k6GsgiF+ZBXf8CJ5DpQ3irK4Q3Uw3yN9mJKq+gfQzGgfRXoXSPiJKbhjMnkd+XvogRaJ
         L+0O6xEW5CxBcciTTpqU2ZrsB+Y4LL/RLtHTHYsqgyAhbpO6x5mWYWBGfEnvb7uozyOU
         KmXGP2B9B15jlVJAYkxzXM0/UtLfGS5H9FaA0zMj6CafOmf7C8PpGwSq+RtZisXezL13
         H3aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=d4AYfG/Aytr5OxWkbLf4f3j02EAHpzRi++lNTnypSJE=;
        fh=mTuHEZJtwd36s0MeY5WPDZEtVWpvoyeasJZp8A2xdyk=;
        b=F/Y/uSL8+3eeDeCWqffng7SNlX6ZmDsZ9Jdi7N07lqpxXWIOCo5sV/BVpdyFNcXJyJ
         mRg2P72k/ySTRrQP8UqE2DFvkqFGosQis4S11IY0u9twfU6nqW+/Lbr43lmDAggQBfPL
         2M5bmBkCWgHdNGalARkbgZRausPnuekKS1V0HIFUuUFXN5HcQC1jonppNtnmhK/s7kTy
         3XTBhR1cPIM15+F4bjq6OPi9eGfPMZcBm2Xpbyukzl3h5OqJJ0TVktbAFFxllnnh38v5
         GAAWfKfk8kZAO9k8fbLSAze1b2E+2vPikENz6bTanZ7i1Szb/p6mgWIBTmyXylof5WAr
         aNZQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795600303; x=1796205103; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4AYfG/Aytr5OxWkbLf4f3j02EAHpzRi++lNTnypSJE=;
        b=Y66rxiWHWObRWn+F7welO9IIslYNNJAxn6n3fhTQUoTSI6y7BXIwPhdECsI1PRyQGz
         hLL9cPB/rRMPTXu6507vCnQLqVBsNAl97KmAJ/zaTLwe06R8N17ahrQovfpVP4+NdnCe
         VVpMmTeNlq0x0eDWsBUgkmi+ssPGubnj0/7r9ONLfZqSBvaQKf0ixw7VcR6HawVrpkn0
         EYNO5WOGXOp4++EOHNOIUsZgsghE8DgFV3ClklwRUD1/DWYoM81kN74bLAE1y9QZyaTX
         Kk3kJwCqgnNJ8xPqp1yuN3VV/a00fJ4QxjtR0u0wkgoF56W9lD9Dy2oeZqeQ2IgRA7UR
         mdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795600303; x=1796205103;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d4AYfG/Aytr5OxWkbLf4f3j02EAHpzRi++lNTnypSJE=;
        b=QQ5r+Br/JQueO7izMf85wAyzi6TX4QPV5wFDym3j9Frly/G80xx4HiOP4yDu70I/D5
         2eniGpMs5jsuhcyk5p14Br0mc6JIdUzND73oZOwjklr8ImWKNNYw+91o1cb6lPJ3Q9cG
         r0oYEgQiS7e5KVB301Bkv5dbqK3W8Xu5sx2rzL6f+sO1sLGeLvslssBzXgz35vBXeovp
         vdrv/9JOaSiknHHeaJbaYfyrUrPJEQa5ap1zQ+HvyWjsMz4GjSEpG7U6rZmN0CMezK51
         K1LAhOyjVJkjMKE6bKztykaM8l3wX26micl1zGMATxdQ9opD2WLjGnbPiueVA+yPy+w4
         S9CA==
X-Gm-Message-State: APuU4Z/ETpVQHTNjNpJGwhNxv9hXdBT8o/UuD3p6xNPfXMg+55SGkdLE
	UPcYnkmBD7jEGa2K6wSdn31WCVAh5ozTID7wDendtdIx51AA57XzTnJslLXf0/+m9JmdDdY3CEL
	4W+UP5PocekAKEDdyHrI7pWYpY4sak+66cfOyV9S7zm9km9+ASILP0REFyy2c3zSXsNGV0IIqUe
	fYd3u7TDMKLJPc2blHGgUM0Q1/ixBwpiOwDhel+A==
X-Gm-Gg: AZFdTZetYEeBEOsmeWgde4PVGily5EdfSk4uMaUIv/AopCX21qqylzvf67SD2sbat0p
	5s0Y0YVsHqAt+RMNEFXzfYNCOad4Tlnlp07Yh5otd9paCYQ/3VGf8gVPEkbaZt7Q9NXuz7nw3dA
	7Jvf+HSgaU7U8nmLWvgMmmIBSy/SVxYwqOuggZzmz9TyHG0YyB7edHPGdm7VTRyFXg1x2NspU=
X-Received: by 2002:a17:903:291:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f03f1bef01mr176376575ad.50.1795600303472;
        Wed, 25 Nov 2026 01:51:43 -0800 (PST)
X-Received: by 2002:a17:903:291:b0:2e6:136e:f264 with SMTP id
 d9443c01a7336-2f03f1bef01mr176376385ad.50.1795600302976; Wed, 25 Nov 2026
 01:51:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9e1ae31b-73c5-43c6-b7c9-d242c050eef8@oss.qualcomm.com>
 <CAO9ioeVeKpaGWPX=BHk0-HhnKqQc_Cd+Pnd9oWnpxHggOAcksw@mail.gmail.com>
 <763d6b64-9f92-4247-8557-5cac348868e4@oss.qualcomm.com> <CAO9ioeVST7_UPf3A9u9iEufr9Z-Mp0LbWuV0fGVqd0D35ufp=w@mail.gmail.com>
 <CAO9ioeXkZcL_wYr2AGW7YEWUgZi4-pjeEKu7Ht2YMnRjXKUtpg@mail.gmail.com> <4e02d152-6c8a-4c41-8b01-bd61bd6fc0d0@oss.qualcomm.com>
In-Reply-To: <4e02d152-6c8a-4c41-8b01-bd61bd6fc0d0@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 25 Nov 2026 11:51:31 +0200
X-Gm-Features: Aa3M54pxFdGSkcJ2VxFqVweEIJkP_Jlu9MoTbDJ59VtBzqMhOg7IBBCzVA8ed5U
Message-ID: <CAO9ioeVy9JiKvbgWZcogwNCqQh=REmXmQi7F6ngjBFHZ17jynQ@mail.gmail.com>
Subject: Re: qcom: update ADSP1 firmware for nord platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=aPJlOr9m c=1 sm=1 tr=0 ts=6b06afb0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=dtvKDvVpM3T9DlHERHkA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 8JL2MCnjMGFKhteFlo9WCoa7g5BBTsEo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI1MDAzOCBTYWx0ZWRfX76bNaFZjZz6A
 Wa6FK18w0hTIQYGbSKc7NvGrm36dCd1U/9lc51+d2ngubF8LWoXB8SnbvyWw+Y/xwIvU1aKcgk1
 p7BZ5CMAmxsNwk6wDVYtM7QUJ2tUsAepL7GG9p0oouj7KBH78ORhU5pAt3uGefBN25RAxFb8fs2
 5Sp03PvkApUohs+ZDNljKM4rw+yttdVne/PFKbaS3rO9EEXb7aa6JwAA3JyMn6hFKJ2XUMW2FZ7
 fEN/M+GbyfHSANLLP9eeD7jMzjpdUhOB5fvXQigsniCLiqypZ53b/Y5NiqikCMxV7vgpjqheEYO
 7gd7X6r9SOjZPaEe4VJm0jUoyhjH47vfdNkMZzeymCGEdE9PcXdHxi7rBbOdqzn8TEA48ph8wv6
 ixjvOCqCCunucROWlWotcYS05pSLFOvo8+swPxDfq7LMogK+aSkKejoMHCX1nhzZiPK99sQC0ca
 rXTZy0cX+4rQTEs6mlA==
X-Proofpoint-ORIG-GUID: 8JL2MCnjMGFKhteFlo9WCoa7g5BBTsEo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI1MDAzOCBTYWx0ZWRfX2Vn1Iafzk96O
 whx+bIPx5ywKjbLb2H5FFs35hpZZlT6c7guLrQje13KatmMW6Yg+nHe3ojaSVn4O8Lo3xo6Mgly
 mLHvDks8LSus3Wv2zOVf5x8pqwJlRkg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-25_03,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 phishscore=0 lowpriorityscore=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611250038
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 07:17, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
> I will update this in commit message and send  a new pull request.
>

MR, thank you. And please, no more HTML emails _ever_. They kill
quotation levels. Please fix your GMail setup.

-- 
With best wishes
Dmitry
