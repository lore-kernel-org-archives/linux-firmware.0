Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38077606A31E
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 16:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1JE8dTH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwkmJHff
Received: by smtp.kernel.org (Postfix)
	id AA64B1F000D2; Tue, 24 Nov 2026 16:01:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795536111;
	b=VUPE0xtDnRjP8egwI+rIQwMIYjryHKMECcr7hu6jnYDgehz7kmaucTGRxqUsIJhralZ0
	 k6Cd8wYk+O9AJKVR4fNBkNbQxgSuRNKQLTX/YO+9RXIBiy8hSMTg5UUl7zugDGphJQMNe
	 /dgsz8EtiAccTPuVTMKhKv2igVWXkgvqINQkbF0bjpm+rNLkjZZjBrANc4pQgSmSt+RBR
	 dDWOcNX66yQxaFX0gErYwhMMAEQFtPyKx4eshO+wO7mXWjTCCpg4z6Tns9WYWZKaKKyLi
	 GxTMYHg1cimCY9DHALxXKdHxpRLPF45uEjnJrzn+rv9ZMn6VptLxU5pnNUi7bI8YQaQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795536111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RvqMCaeECj935DoiWw7waHYWeSJ2SjVwMR+NRvNGbTo=;
	b=s4FVuyn3vajVDdGxERxIf1HPwTEDa7fiti2tDzPT8nfSCMkgxHW1Tgp598AV6oEx4GeI
	 oDO0/Gyp2xDm4KkuEcAHVKiWZgGO5fR8heB3ei/FZEvnPVTM4FVW1PogF3a/TREuJzwYS
	 dALDbadQ1BeNAFIdnTGFJxXJ62k9eJL1htPzHjqdcNAcVDbt0X3c2NV7UxeYx+g56VP65
	 BJtPhuDrg3+ltXpht2b+FzbrHdXY7aBMfsIl+bf5UVz+ZbgbsjX1+L+9xdMl/azhxVqEk
	 e8hKrSCf6N8ij3rAYmk9avR5Y038T+6G2RTpXVZEcL0RwFOcHsPMc5CJ3KFyzonzcpQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1JE8dTH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwkmJHff;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCCA21F000C0
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:01:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1JE8dTH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwkmJHff
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BCCA21F000C0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOFL9W71215357
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RvqMCaeECj935DoiWw7waHYW
	eSJ2SjVwMR+NRvNGbTo=; b=M1JE8dTHAEbdybf+/Y2xAXT/tZgVxG2tclg57L7Q
	eLw6ePh+9z5C3ni/rzbYb2mnm7FsDJ8Q+VDZkrG9+pavftYdZvmudBqhCQ9fYDag
	+4MvzUSVxLMM9kPUahBeisrnGDknEzlbtaajHmZyc/gy0LRkE/FlOHCg0tWX07Ym
	W5r5mqhMwhF0WbuZ7bxR+RlFUy+sBxl5BDjK9C6DUSUA7KwNNhJMKqu3Uhebpigl
	W7ChaWuYYmRO7OqQkCS9uQ51DVoTCfyIKtee0tHMpn22uIksaGtaWnP+IogLHqDh
	6BVZQTVU2fXYg6NCMurf1KJ1fyt5ONE/3LsilF7XZFDPeg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j54rpjn7e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:01:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efdd509c6bso58382955ad.0
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 08:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795536104; cv=none;
        d=google.com; s=arc-20260327;
        b=Ca4KYz9kOu4Yv7odaJNifTxT9G+QF6FDIm/Mur0gUOql7FjAwInIZXhhjTaRuAEb5E
         Xvbib66AoPtjtej464bXJKYO4Am/K79jjYZKKJp2isxvdUQYF0SrhvsJ0Mw/F4riP5RI
         fqdT8FUkj52xq34bmCRHiPvS5CFoAw5S8PFpkxzho7vTUN4dwU8OxoYld+GAombcno1m
         SRnRTkLXQJCyn8G0k7HrL8Z8wxQKL7mil6kB4mAr8qdoq1J0lA4r2UkCcGDYN1CDXQ7r
         DYRFpr1+yS0cT8maWQJCbiQVH9mYhCMpmTDPurVS1lsvSuFBuke27D0v1mh9IIsLxLWJ
         Uy0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RvqMCaeECj935DoiWw7waHYWeSJ2SjVwMR+NRvNGbTo=;
        fh=CJU95+zjq5dEhsXKq8LqiRmgJ9IEFcwaaEADBps3IUM=;
        b=AE606qITwNQF9Qq4KDFjsSbHuR/tTVt75yliCfG3JuoD6i06OJdW0EVWMYTOK0emFL
         72rDSwz1WP4fLG9IhiEQYvVdeyMXh5dCRuevSj1qi4J0kemxYeicwwqi0+9Cefp5pZ7w
         SrmaDWWzZ6hag46jvtfhUFrpvZZ1SkjLh2PunGc3+J07zCD0fl6b4Crs9m4S5OmmWhDM
         N7NdDoeXqKQxC41iWYOfdvyQBognjNaKa7rGRHpODxcCcr/kJ1CkqA3mIcg0pHlNPaY6
         vDMywNjitj7+vH+KEbrWOtMs6dPbHoTMGffOLvhkUENYB+4DaxkdmYge5F1WjggsvNZN
         RMEg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795536104; x=1796140904; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvqMCaeECj935DoiWw7waHYWeSJ2SjVwMR+NRvNGbTo=;
        b=RwkmJHffV3vB+c5GffFFzNLVgS+e+OAf58a5+Rdh07UinzywZVYZZm7AbC8wtpUit9
         D/CP4GaMA/K6HaoiNk2397R9PJc/Xkxy+7MpIOKzVRy6D79vcMuD5Lcbzce2OPTEKgjz
         z6wbQsbrhrvIbriKwhBCWS8S1+zu+G6dWvkyxk3EQMy1Qzt+pc96Xwt2SsJ5e3i/ul8S
         NyXKMfHFb4rctmHM9N/MWT5lQykF7bUWC1p7PMEula8eGbmtK9exo4QjxhXoVMs74aeX
         F5/Ti3jbI60Lew1ppKMEH4RXkq0a8yNwpxikOTgD/rU7ZUnzCLxQ4Yh4H3GznQnS9AW5
         yudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795536104; x=1796140904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RvqMCaeECj935DoiWw7waHYWeSJ2SjVwMR+NRvNGbTo=;
        b=BvUkDrmSur3OMWQV//IXcgiv2TB87JhQ6xvu9K8QED+29s9RP2DjNfc3CcLGLbew9e
         kQqUJM7eqIuu4wDQchpQ3QW4fXJuTtPeNLoui9MvwEpvydvEjliltEXGFMhHbAYob/QK
         jaSAdVTmOVI8vxJzIJ2R3w6Gr/rREL0CICfuf/OEsMvkwxqJ3JVa5LHabKXQaM/Zj3zS
         JFY3zrUyfqn9ySbl0t/Eqty18wg0s6b5r2wAs2riQyTJe3bPajBaJC4OH1hS1cra22Gy
         g0fZJFjTjQNxt4y5gG07y1kYmM5VBjQFdkUlD5n4UDRPYksu3e/LFylbwbMtUMjxQ39f
         P8Qw==
X-Gm-Message-State: APuU4Z+PAsJWC9d9qMNca1s4htQbEte/f1IXgKzoKX2SyG+2r6v2cUMc
	Yu2voIJ3QuHe+t6+db/YnBsm4sSyhRDCRKZ6L7q5NuZ089//rRkUqla8zDiV/X2ClPerLaAvDK1
	ZqdSfDK0md/BYXAO8xfQwxg5/vVnWIyz0WlhvcRDgOw37BqE35ZUQ3unDFezu1nN5qO+9sa4jyu
	vPmcEIBQdPsO+V028KfJmUuLCsGsrG45KVgdb9xg==
X-Gm-Gg: AZFdTZd4J7KF8p3GekE+7m77sE1oXcqIonqfeoNfZjm80sLQ3IsqGD7zsedts3rBUoJ
	Q3CMWiUmTaql1lEfdSZZmoQYzHthHmmzW0JfrFZFVm2gaWkMThfoCMCt3dl1gCAQIF7jBE4Cxi5
	dTLLjxKc9FLS5J0NrSMcOsRj6s1G/3P7Wm17OEGOXy7G3PIvpLPeq9uZmR95avSThLqJk8TlQ=
X-Received: by 2002:a17:902:d2cf:b0:2f0:25ea:8fb3 with SMTP id d9443c01a7336-2f03efb1073mr164130135ad.1.1795536103731;
        Tue, 24 Nov 2026 08:01:43 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2f0:25ea:8fb3 with SMTP id
 d9443c01a7336-2f03efb1073mr164129845ad.1.1795536103194; Tue, 24 Nov 2026
 08:01:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <32f214cf-fbba-45f5-af69-9b8a72853b13@oss.qualcomm.com>
In-Reply-To: <32f214cf-fbba-45f5-af69-9b8a72853b13@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 18:01:30 +0200
X-Gm-Features: Aa3M54ohhDNTnhyqZb7DBDQatIaqOUGYBzKbc8908MnoOJPzKYdPwBv7z_3sCak
Message-ID: <CAO9ioeV6DbAh2RZ9gHNcChdQ5wVnxiP8hAYFYCU-cLNrLMB5jA@mail.gmail.com>
Subject: Re: qcom: update ADSP, CDSP firmware for eliza platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, kssb@qti.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX2OTfAz6mYaQM
 ZvQs59vBVVBrRSBtt/s7WbKazYcRk6UG+8z5Mj9ufAewiiX8wJJqBEdEOlhQRBKqGXkq2HdDgHX
 nG3dY6svE7rp3mhdUjKSmviCdsVdTWwm9pddTaGAkhXFAwvfooqP6pARIpyHAGkXoUJh0JzZsjf
 gGKiCX/0omNU3grbnehOUF6BEyIgOCjWufsNVlNmsOthEYT90bntEPAzpSiOjyO7tlWD8P8zGo8
 RkSKfFwp4chwdguztRFcp158xH3h//PHgkwMDjpGm8eWzVvCD9Yxllt9OKqXReIRhVz9hRJmM51
 K69qjYTDZln3YLVHRovZxPXx+wO7Ck79RuqJ+5zo57XwdXq7Wv5kKPIOfLkjTrd3xROHamLiStt
 02XzVcaYT8bTPWuFPU29KwbhdSS4wjxKEEnklVYoemsX5djx9kuw2j6uzWMOihZxczG78cGBBny
 pfeMOIus5kGg0lD3aEg==
X-Proofpoint-GUID: uQgiGGDQzufc6NNsDlU8muwK5WcBhdcD
X-Authority-Analysis: v=2.4 cv=MvbHeGae c=1 sm=1 tr=0 ts=6b05b4e8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=qC_FGOx9AAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=A-gRfYa2Y9te7RZ1CbUA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX35s5825aTdd+
 HpmMlab4y350uUd5WjvQ4gGIfNBIOf1MV1NET4/5T/hhc+fvWa13evWpcDSb9ABoffC2Ixge2di
 8oZtqk9eey4CRYJLejwbgAtxMfupkls=
X-Proofpoint-ORIG-GUID: uQgiGGDQzufc6NNsDlU8muwK5WcBhdcD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 clxscore=1015 impostorscore=0 suspectscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240062
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 at 14:08, Saddam Patan
<saddam.patan@oss.qualcomm.com> wrote:
>
> The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:
>
>    Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10
> +0000)
>
> are available in the Git repository at:
>
>    https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-elizaadsp81

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1395


>
> for you to fetch changes up to af79a85d017e31336050187dd1d13e2feabd46bb:
>
>    qcom: update ADSP, CDSP firmware for eliza platform (2026-11-24
> 17:33:34 +0530)
>
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP, CDSP firmware for eliza platform
>
>   WHENCE                  |   4 ++--
>   qcom/eliza/adsp.mbn     | Bin 15640632 -> 15644728 bytes
>   qcom/eliza/adsp_dtb.mbn | Bin 151352 -> 151352 bytes
>   qcom/eliza/cdsp.mbn     | Bin 3645864 -> 3645864 bytes
>   qcom/eliza/cdsp_dtb.mbn | Bin 44856 -> 44856 bytes
>   5 files changed, 2 insertions(+), 2 deletions(-)
>


-- 
With best wishes
Dmitry
