Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E3A606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 24 Dec 2026 13:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSaAUauw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sleg76Tp
Received: by smtp.kernel.org (Postfix)
	id 500D11F000D9; Thu, 24 Dec 2026 13:18:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798118281;
	b=sqyhJH3eJL4xuv13HSNLsQrgR/RSQaO33vOCL2nzz1nIov5S2YVK4So6l5mxPLwBZpek
	 iUQv6f1cCdn5FDCOxTv1B/rrWBLFAMsw2seC9NhV+D0AunDoAL3eig3bRf21E0WlQtjgd
	 OnPkppErKFoPXy2xgS7rrOutBltIZh0lt1EusJ5cGvuIWt3622ajAHdIvNfYnrPJPA5bl
	 M9vz63FRxYJkNVvQ69Smk2PacPc7OQmJZyYff8WmaRbQb3vRV4mnKbVcwyJbx3/lvxWsW
	 BjwTTZ8ctDZNg9wJyQV7nvag0AkilVofnKKuUOjJKaSdoF5OfeVugy3I9KrBLd5MPxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798118281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PUlLNjiymKrk2i3L3Gd2av9rFa2iZkNLR9D5/eW34S0=;
	b=jQxt7W9McsD4wqUiYT1eHQJVm37agYFq5LPBc1W6ryb9xnjNBx+L1mkG71zv11I/sWBZ
	 cK2U5qNcT/NWxpNZSdQ5WK4uyjyYrPNziSRLf5FVbi9V2tddM+38EcsniB2VTx2/vIGQA
	 3GP5vGfIlfE0Fkcqh0ZFRVvjurbQs7zqCz4qtkjjcva/ks1iItBF1nj2niI9QA5z9V0M/
	 Qy3EkDCgowj9Q1NqyQjR6uHozb+Vun0RnRbiH46pCsKKZaIBhj8sbxsKfBOForD1vFEvn
	 qO9UWgtAWfG/lPzBAlu0Pe3qfoxLArNNpENXY6puQtuWgCf9jawI/YWmfqG3p9vOFKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSaAUauw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sleg76Tp;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEEF31F000DA
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 13:18:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSaAUauw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sleg76Tp
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AEEF31F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3gae2481367
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 13:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PUlLNjiymKrk2i3L3Gd2av9r
	Fa2iZkNLR9D5/eW34S0=; b=HSaAUauwCTPgtBHGvJKKrjFQCj3GKt965oTj0AdQ
	ZAQ7ZgM+a+ji7+3hG7COTaunv8Ln707rPcLL0Y3eFNuvxX+JFbD5IC6P8BitL541
	mJJm2yHBC80e6wc0qpwyK50tBfulIwXlapZBATPuuhzG9ZX9GRgtt9Pbai9uHKGe
	xSi+71JVBgP/Zio64rB/cMIMFrHR/tND3fnYTwuvs99S5y1fK62li+5+xxprM4VV
	0As1u0g377Q+Ja9Jffwvn2JltxpM5/XuVhWrirYMz1SkZiYnTn152ayaXZ+rGlf8
	cAqfhErCuqzSki15ist0WV4owrXnyzg4Tj3+BlXSgLb0Bg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpda6mq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 13:17:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75e01so401746485a.3
        for <linux-firmware@kernel.org>; Thu, 24 Dec 2026 05:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118279; x=1798723079; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PUlLNjiymKrk2i3L3Gd2av9rFa2iZkNLR9D5/eW34S0=;
        b=Sleg76Tpuw0pQDkkY4/LxIN6xgG7A0aXGVWiueVfYc09hxgETemSIqHaax/GGkmx+C
         ylTCPlTs1l2HEM9u23R6xuuWbjI4QIzl2qUDCaK5UCbRyaKbpIrJ+rR1JURH+ZkXK3We
         PfyApfMRPnLHGISMiufXQ6IzqN0s4oVlFBXi68siHidqGb1YEqV9ij/CU4srLIodqv+p
         4KGT0lGGKj8QYj10B2KAvTypJC/HYkH7YKVrmdcthF7pH5MoOngR/ssIUBiamu2b/A9L
         so5zaaTUH7qWfm1rRmK+kYOYTK8UjNIOLrWy+fU3ciFIWa3MPIAVq6S1mJJKYinhMC+Z
         8PJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118279; x=1798723079;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUlLNjiymKrk2i3L3Gd2av9rFa2iZkNLR9D5/eW34S0=;
        b=eyjptcdc0t9yL56h03xrbvESWaef3eW/VbBYuiHeBa6OU3A3nj9/SJri+c8UoE3dnB
         FuF3Wh6ec8Kim8b2Ze2p3vhp43cNtOuqWrzJa/V1w3FGzW1YMwX3T6rKnwb35iJG+YxM
         aT8NUQqBd5wBEOKXZNp16jlcFx+ilVl6Zv1vIg6ycEEPVFmHrM21wL+fl11qttUYWWFH
         OeG63E2oDpYwpvVMKnXHQ0Wnmftt2KNuZNn4wrBHecwtMyv1WPx/ZC9u5kfU4BhNwrKh
         m6VP1mIlQunnxQi/T2lDpiPPLvSvODrRSosHxjcYP2dQJP3ORdDVfI0bx6Ya4bPVdeWZ
         b/Gg==
X-Gm-Message-State: AB4q+uEfUEahBRZflFCSRpYF00eme30l8pjzvWx68MezkDU6emJRv+vc
	LG4Uve0YxGDNaLOOe3MqXUo+DqgS4My8DcKUWtXD3xkHSm0tDiHK/u4r4lN+TAMZjsZslxr+JH/
	A3cknQyY3necVgxSm6XXErMxvNN9mNpRu9Fr3Cxlgccmfdv0RCUT48CLnqOoVGvM=
X-Gm-Gg: AZFdTZfVBez41Zin/hjnBqHmDCyYmv0aoTpXsICsxnNJAvmlPqQSpodiPa7vqaZx2BR
	DiVoB3x9zffvtA9tJBUXOzhe6Q3yuTrclx1DBo9S1Izh4pxzJ3Iunmu7oxBXBba5E3iitlXm+iO
	XD0tWLotMHFFCJyStrcSe61A3N7SDFgaHVsmi2l6NYiO+JhICnrqOMzFeYL0rktfjzVUXrLtZEr
	I18ApSevHQ99v7mw2ioU4XDJNw/5GfExAe+8GJYO7MI0t9C8aup5Y0zIUUvAK49a0zsKyJq2KqX
	7B7UhHUI+A+peM3u91Pkk0le8Lo0Sttkj4O5YUc4ZTdNpgLYecJMqnGczFNDTJ81Z3UQFkKh9lL
	o9yh4d5ZP29a7dqHe+mSGecuUuZr1nr1zyE8asLLvhXmR3lGAdP8BSr/Z6pVZEK1T2NExYIp8Ik
	M+IPDxf6XgpNKHhpHqrpYTGriqULzhniDOFCmQQPwW88UANcIMDWbdodU8topppFUHN3gEdC8i
X-Received: by 2002:a05:620a:aa02:b0:94c:91de:9070 with SMTP id af79cd13be357-9562d93af9amr1292090885a.43.1798118278946;
        Thu, 24 Dec 2026 05:17:58 -0800 (PST)
X-Received: by 2002:a05:620a:aa02:b0:94c:91de:9070 with SMTP id af79cd13be357-9562d93af9amr1292085685a.43.1798118278453;
        Thu, 24 Dec 2026 05:17:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2557cf846sm17552741fa.23.2026.12.24.05.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:17:57 -0800 (PST)
Date: Thu, 24 Dec 2026 15:17:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, kssb@qti.qualcomm.com,
        sbhavana@qti.qualcomm.com
Subject: Re: qcom: add ADSP2 firmware for Nord platform
Message-ID: <woqmxikogzgwsnme2mapzbiawhjiqxtfuk5m7ncggoirgd3sgd@uoarjmyxxal6>
References: <569e419c-331e-49a6-8a22-02d041168c23@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <569e419c-331e-49a6-8a22-02d041168c23@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: Gpz8eT3yaJ5h0edGnHETipGI3-IvhkVz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfXyrRT/nNsZVOC
 n/ehKe43pEIgqQm6ratXiQ/5zXD0nEB3XYekcPEmDcZVqOsGi9rg+Y+hLkX/Ze5P8HeOnKFKPte
 XIf6tH+ajSznera0Ec1D/KxLpa/LWYhuDbRMcIRm3unLDUlzxAC0H2g83y72MVJYpwVcJ+I4ivV
 FPplyT1mlDOBQZ1Cyir1NmIE2P9LoD+1PAhu4bgB9gPlP5FA6KAxDqdqGaHujtmimZrF44r3Wy/
 mOJaFT9rUDf5qpLMPgasPFNy2qb9pWWVY3JHfRWmK8cuQZICVd2eqRYd/mR0JeDy4oTfm3IjVL7
 WGwWExtuqKUX16+GNklxSAwp6iF3pHi+TriwxIVKOqSPMvvZ5W1FzL3pxGuugWzbv66acEhNkCe
 IcZLuLTDAFGCa9vxJIBS30tx74WLOXIpC3CoP464dQn0c/gAw7SG/hAO9FDkMflZo1He2PoUL+N
 218TwDJJ8Sul7b/3cGw==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d1b87 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=qC_FGOx9AAAA:8
 a=p0WdMEafAAAA:8 a=aCN7Q2wijJIBHjAwTtoA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfXzr+ftq3Hu1uv
 39zNySHRLTnu2aCjrT6jdqVnSeVRYG+GsXbz4qTCcE5VQcNWjBQZ/yr5tJ8fgcc1pWnpQciojt4
 oSXRWxMv0pRAzZFOzwsSU38xSg6j6RU=
X-Proofpoint-GUID: Gpz8eT3yaJ5h0edGnHETipGI3-IvhkVz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240051
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:28:59AM +0530, Saddam Patan wrote:
> The following changes since commit b50f6f2c307df1b7338fae0122ba8fc37df819e7:
> 
>   Merge branch 'main' into 'main' (2026-12-22 09:34:56 +0000)
> 
> are available in the Git repository at:
> 
>   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-lf2new
> 
> for you to fetch changes up to 46a6e660239d9dcb85f808ec543f2e4e5f0ffeea:
> 
>   qcom: add ADSP2 firmware for Nord platform (2026-12-24 11:03:27 +0530)

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1479

> 
> ----------------------------------------------------------------
> Saddam Patan (1):
>       qcom: add ADSP2 firmware for Nord platform
> 
>  WHENCE                  |   2 ++
>  qcom/nord/adsp2.mbn     | Bin 0 -> 3376064 bytes
>  qcom/nord/adsp2_dtb.mbn | Bin 0 -> 40960 bytes
>  3 files changed, 2 insertions(+)
>  create mode 100644 qcom/nord/adsp2.mbn
>  create mode 100644 qcom/nord/adsp2_dtb.mbn

-- 
With best wishes
Dmitry
