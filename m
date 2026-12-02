Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F1606A31A
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 12:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUbbnJCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhXSGqUO
Received: by smtp.kernel.org (Postfix)
	id E0A291F00896; Wed,  2 Dec 2026 12:39:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796215189;
	b=wNenwrSZJ/41xyvtgFAwHXTogyjkiGEJC+dd73OtC8fx5PoyA6/iZ167rm+KwZ5rLetU
	 RKbMIGrYP5ep4ekGglaKfhbjKzCdQj/Y2naIqGWpNX2QhS0qT5Je+0nohvub+EbM3ZOVH
	 9oC8wybeTaFa8mvayhB26FnXNcXBCdJB4dK1XD0yO/w7WGelDKQYmEhIlLpf34gduyIAW
	 X2JwUD4ldgEX68vg4mRd2JU7rkpmKE2cjrF+oH8Grtkw94Uqee3TMicKVtrhTghqI2o0O
	 MOV4Z6K/6GLDhoJRxjuRuLSd+eIgJuTdg3NsqqfoGJ9sl5oomRtEucpHugGKmt0nvbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jHYU2ksXA7DGNIMoRaEDQpZIrZPoJeKQatTaRuSf2UI=;
	b=y5hUC/R/EyBS0aZDjuYl2+bYXetQUEsd0Ru4sTkHmq4Dqsjy+J1bFqTz1YuHOKLpOhDS
	 2j08/cyVR+yU/TJq/E89dfjQAaBExAOoZKm6DNFlk/nm6q/UcoxsQA24B60ACyLiJukFq
	 Ej1Fq+YyEObtbfnD1J8pigsSirN0CEhKvdnrhfj9NvW9bvalfnKcIh7mfGteJh3EQ0xsq
	 fVQU9rV+wANhgiBwwWQXn0Y4IWpbDmrNe566cUIXalgy0NHAHuEuThGLsQeFh1LgcPRrW
	 DU4EDQu3Uza4qXMvxmgZOCqyjLOra8xSSj6/73v87q/BY21EfFopDNKStpCFSmmOFVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUbbnJCa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhXSGqUO;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 264B61F000C1
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 12:39:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUbbnJCa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhXSGqUO
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 264B61F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAew7361321
	for <linux-firmware@kernel.org>; Wed, 2 Dec 2026 12:39:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jHYU2ksXA7DGNIMoRaEDQpZIrZPoJeKQatTaRuSf2UI=; b=gUbbnJCat2CmB1YH
	V/fdXraEGKk75KImkzDi5L5sOb8zv7YeyHTj5xxvAERhTB1DoENUAgzKiJgTSR3d
	xVA/2WuYcyzJpXWpp0lirJx77EBhODD8WUcwraLj4L4mxw9A6ZbyoqMRUKWiEbIj
	KTimSOSztLVdJ2DY3BeR1e+/XnBHvHWLAhjpIjkSsLii3yUKz6MDMwHZ3ueqxQxH
	tzv1plcujUgg3yyKPEf8MIOFyQvCiksUMHLCMZbYAaI4veKuDe/2ADEKTrKcvjV3
	LtT4AooMJKpwyffxGeNMdSDiinzqUibB66nyG3DuPqTNJkUjl/OLEITHsFYRQmIu
	qHtZqA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y03jx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 12:39:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2ee2d612733so97440665ad.0
        for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 04:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215185; x=1796819985; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jHYU2ksXA7DGNIMoRaEDQpZIrZPoJeKQatTaRuSf2UI=;
        b=LhXSGqUOkg3quYXUj1yhoasMZH3+xoexC3+C7chTa9Y5k5c0w+P56ZrhVpRBmfLYH3
         eatgP2i3W8oLzUEU0/HkOTAFr7gplT+SnLaZYxW2BR4JhFY1j108dvuqa3LOeB8usrHV
         Ti4ZwuC+fd2vPj5Km8H2Bdeh2fYsZd/0a3o5jtZ7JajeM2Iro6c+ED5nt/GWS6Wmnsys
         6wtTTM8cNVxPnb+P5h1pI5fAcQWxDT/oxEFXKnEs1Kd/RK3FAtCVbduVe+a0LvuIe2Yq
         csrRrKqtZWV1S6d5p5BCHoORS0RULEuum6MP7SMXZvtBa5LavwVAAGc8ljGlF9JcRJq8
         H98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215185; x=1796819985;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jHYU2ksXA7DGNIMoRaEDQpZIrZPoJeKQatTaRuSf2UI=;
        b=SqIJ/W30QqRfiMwbCV5ZW60/yg1hi690RoSnTqqk/wvJIIKBLF7uY6E7SV4WnXybT1
         +Ms76GQkX7CG3QUjFYVW1BDdpM1dz7irBMo5SV/hFdsSrVZ1OAwjzyruhD4OUzpF7lSz
         h8gfuabbKfCQSI4P1RQQVcIK+APJ+suDRehMniNCgPPXqnGU/39TjEln9hNFFun31956
         Hg8p5GtngAlmnUjTaAE/2eiWD87i2PxDCJ3zPyzqzsWoDIV2BSjAVlQNa27/GM7+z3UY
         xXodFvU2hpE4eMwlmlNm6vAfxqXWTXSQx64QM343Dm7aDpP6r5UuD+1jo/zV0fymYCod
         AOhQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Qn2SCl2jRNuhZGkzVKA3PHJVYMEpsLv2Z/glFslCmGEk3HNFv+qRtVt+u8UV2/LzvMzE30Yp4Gbtz0m+3A==@kernel.org
X-Gm-Message-State: APuU4Z9ubkB8hRYshGv4UgjuQ7OKXyK3DOviAG5XrRtMO3qptLeKbsO0
	y7xJzKhM0zaIiZSsH0Hq2PRBGup8xerTJOjhmx+w5jkIUJXQm2zISdFfy3cMI29pM2aXY10189/
	gpzzWVUnI891wTvuWLdnU51lY15WRpBM2bT45tBqBxJXy4lcwb5rgcJeKxCjFVhc=
X-Gm-Gg: AZFdTZdvmrReOj4i7nw+95Edp/+UB/9zL0ZcRaLJGysDkFR7bofYesngSGFamVO/mlh
	m3stP4KIAgCkhh7H8Tf8ze9tdKiklwMRMUjDqS+8aimlgoP+s44xUiV6YHVPh1SlhJ9OFitPUxX
	lXIaQ38VXvV4LrLnUTBunBnbiy4Wyn6abJfegoeID4HG87Mv63TL2OXdBqyz5yQeMVpmdQ8tfZg
	qFILw0V1M9vvroxyB7RFaB9p2NPL1Cc8Z15Uw0F26wroDHtNworzQN8NxoXf2qO6UQpJSTX4vKq
	tN5eTtYvp0BEazkN0FpIR6ZHo/NmLIIpQuLD79t1BKueTOMEJHJv+0yBmlqUznS7Kn1eMdz8TYC
	cH7i5fowcBAfRjIJNHYmJTaPwCys2q4hIU4xd+JOyvinximfOkcuKW1g+thCsoRmKZkeI0H+wf5
	4=
X-Received: by 2002:a17:903:22c6:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f03f1cd98amr315310415ad.24.1796215184835;
        Wed, 02 Dec 2026 04:39:44 -0800 (PST)
X-Received: by 2002:a17:903:22c6:b0:2e8:3f72:4c24 with SMTP id d9443c01a7336-2f03f1cd98amr315310235ad.24.1796215184360;
        Wed, 02 Dec 2026 04:39:44 -0800 (PST)
Received: from [10.219.56.77] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f06c02a92esm182686255ad.40.2026.12.02.04.39.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:39:44 -0800 (PST)
Message-ID: <3fe340bb-c57c-4d9b-9356-0ee42321092f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:09:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: qcom: update ADSP firmware for hawi platform
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: Venkata Kota <venkata.kota@oss.qualcomm.com>
References: <4905dbee-23e4-488e-807a-2d22e0835eca@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4905dbee-23e4-488e-807a-2d22e0835eca@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: dE6N-rz2m-xo65oPmEtEMfcnUlJ2ErWF
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b101191 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qC_FGOx9AAAA:8 a=j2rhL3RViVw7dIALYBsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX0pq2fDHI/kiL
 cuFQ8bASNymyS6BTbtjdtX/rTKIx24NRIPlakv/F0IpjSyyG8zbsT8Vj11HO7G8Wn0JPKmomuWr
 jVZsEPEMlo7NviWkjdjTzSKyfCPNXYRUqPGCHOdwr3J2aKyXe0ORowpbVjerhaadKu6fvdtxBwf
 QOIIe8VgGdsAXD9cc0duk1dNVJD3wBsa4RJLzAZ3VKhFB9BRtq7dyoI6pmwlMW3dTSqKw+wSKu3
 urmY9YXxPMoJFVWMyp47IEhLGqkRZ67mmUQIEy6syAxZD0HxAcVZ107FSuqoytDHlfXxL0xbpxu
 rWF32BF8f9Nt1IeT3efcPvA3uvT/74/SAuQm3zS6EMfXV/W5BNnFPiikWSlDCwFcJmZk+jivdXc
 lu9UG+FzVCva/5nnECvwGkCR6NEGMMF5FX4Rmd3xdRcO1HP3SVUpT39G7uHtukr+ND2PWsaM5NF
 TwaZJAjfrhnjXmrZ7DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+zVN/rmG1TJc
 jcS4suUfm3Zd0NPmATs6AvCQW/UiqqmVuDkw43XTNvLbMWfjfS0GBp77TsSXcf32PVuTCP01ZC+
 AQYq111yNo5jr0nldBDhsyWaTif94Ao=
X-Proofpoint-GUID: dE6N-rz2m-xo65oPmEtEMfcnUlJ2ErWF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020050
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 4:37 PM, Saddam Patan wrote:
> The following changes since commit 
> db6340534242a84ac2e946faafecf6fa8e7fc31b:
> 
>    Merge branch 'robot/pr-23-1796139907' into 'main' (2026-12-01 
> 20:48:10 +0000)
> 
> are available in the Git repository at:
> 
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git dsp- 
> fw-hawidsp
> 
> for you to fetch changes up to 50bf6837f5b23f43b92a3149324b820ef70cdeb7:
> 
>    qcom: update ADSP firmware for hawi platform (2026-12-02 16:32:23 +0530)
> 
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP firmware for hawi platform
> 
>   WHENCE                 |   4 ++--
>   qcom/hawi/adsp.mbn     | Bin 17086728 -> 17090872 bytes
>   qcom/hawi/adsp_dtb.mbn | Bin 180040 -> 188232 bytes
>   qcom/hawi/cdsp.mbn     | Bin 5329528 -> 5390968 bytes
>   qcom/hawi/cdsp_dtb.mbn | Bin 73544 -> 73544 bytes
>   5 files changed, 2 insertions(+), 2 deletions(-)

Please ignore this pull request and update new pull request with commit 
updated.
