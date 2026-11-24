Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB64F606A323
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 16:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpdwtXXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0rnMxJ5
Received: by smtp.kernel.org (Postfix)
	id 4E8D31F000C4; Tue, 24 Nov 2026 16:05:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795536317;
	b=bCoF1baX5bvAenQQxYLR4wIxFsRZPJ4jcVX5jpx+B4UEyviH2gzr8JI5HSevYEiC9YsM
	 A6P4wsfY+8jnqAiG6H/z8mnCD+JpDS5Bf8zVg3sAnX4oIT2MkiSkNWF7QGKW4FB+A43cj
	 1W/TX6hjloOf3mhzfouvdrMQVYCzg1+mU+fb7dRV+Vf0hNVVe4aQvKiQel88rle31L+db
	 hNbyWxd4ZDbvO0OUDWUABduEmeh5zeD2r+T3ueDnyePwiJZzg6W103a5h+Qo9LiDZjcx9
	 t5ApqD2X3TKSOg1HZcdasOfvZB0UOqmyRA4VePWdPHXoLM3N60xuEOE+VgRc7CI1rJA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795536317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DIv1r7DyQnE6vUFPLK0+v1Zp3cuTMvYc0ZOntsP3xLo=;
	b=UnD71b1QFibPz4xGDej0iRXfdgex1JfAFejM1UPPNNMHHXOHKKZfrnNvRCoS+ci9g4qE
	 E0ubTobDXRE5vdFFUGSSLEaF3q/IPHBxGsb4gdoh83JMWUq1VNLYCkJqa/jKmmMK92vf6
	 +CWyGWmKuNFljAQen+6Z1YeempF+NC1I7FmRCuvQIlTBSi0S+1yKZdNtbMJdus36fSW9P
	 JKl5+Ni7CznAPq2Mw8VUuEsLYokwwBRgnvjbKLiFI2N0mpTrSGaApT9B213P2gbOz0Rd5
	 Jk6APzBT+ZcDaI+PdDyOqGdojUifHF6yX5uZRFTFBsMqSf74g5qUnw2ZtF5yPzSzsJQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpdwtXXA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0rnMxJ5;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D5861F000C0
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:04:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TpdwtXXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0rnMxJ5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 5D5861F000C0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOFL0Ug2569597
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:04:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DIv1r7DyQnE6vUFPLK0+v1Zp
	3cuTMvYc0ZOntsP3xLo=; b=TpdwtXXADXR+1qN9D46Ua7XOzMOu0DtquDmvVrcS
	Tp5ojMZmXDA2h6R0kyAa5NoHy5P/H/pNiav2PQ/To9Ws59YEsmU624HNjN9m/vNv
	z50wlkgnP3CEB6tpHYPay4pDEmCvkYfkGwEd6k47seiIBh/ESTp6NKZFxhmSKgqU
	f7U9bqOlhQaW7PQaUOnxW2FuqQHiRlCtsLFpCqlImgm4a/2adsRcFI8at1L/fZlV
	Xr4a+JpfFbxFmGB/uE1XrrAgsjgl8Hi4XzakXk1KmlpWRr0OKah3+YkGoMhesdvQ
	vmk9IDKVF0+017gsJ0QcJgCiUux9jYEt6F/JB+A5VAhTKQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j4w6sv8n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 16:04:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3acc98e3b3cso3565838a91.3
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 08:04:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795536296; cv=none;
        d=google.com; s=arc-20260327;
        b=kXmcdPkbihOYNDN7EprQNA7wxnABI01UmwifCKmwv2Im+nPZYp2Hem7FjlxGJ3hkR9
         eKCmaxC4O4qGNKg7mwLzFCF8O0dtFwFOJ2H6szbPQqA2LTGjLkBNzIePecv9LjCXpwuJ
         yLgupyB+EdgQdI0e95FTpqvN2oFfdjnwFMrnXriiaVdgRrOgl8rSz7pxPpKe5XmBz9dm
         CnzyanUbwBsxr2q0DHtZwa3Lfll5S8rU+bQR5ZqfsdVtVPJEEZamur6sLYz5gNhnan85
         WwRViflhO+wyFGBdv0VsgkdwdQULgA97h7TmMaHmFA7FaR1IQCnu6Xmda3B0Ppdo4XmU
         kC2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DIv1r7DyQnE6vUFPLK0+v1Zp3cuTMvYc0ZOntsP3xLo=;
        fh=OYX8kewlZCserAG1PKUFYaT9GnlMvPqi2HF0Q0O7u6c=;
        b=nqe83PjUABUrNXIj/Q8qlrmcduhP48zi1oGv+Oa1XUI1HCM2R1mzYo0+dw/d+QO+CP
         ixyOcoPCabxLrVZR8ehn3breELEyl7O7xNE7/aaUG73fnJBjZKCivSnUyAuZrA/wPWdj
         N05kWo3FNF7IL5tUi9Iv4HXNBotMhu7NFKfKErN39Ak8qgQs+O36CbSzNRn3tE20k7Cc
         pMJaHMSiJVBC3ujQt7HTKQhv3DmtTRo6h88JKY5i3RN+wSDN38lGfdd83Bd4/t78mLAu
         bMXwzOLn+R48L1OqDpDXZMwfnf1vcJME7CB2mAZ77FVEgONpLoMA6I9tje8dL/PAqDll
         2xJg==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795536296; x=1796141096; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DIv1r7DyQnE6vUFPLK0+v1Zp3cuTMvYc0ZOntsP3xLo=;
        b=R0rnMxJ5TErlJYdXRrEHHF9erGYEAhXDsZZ4SEsfllwZo+Xs+WFNVV7vtMujToOPD6
         Ja21VPOEpFX4mlnqG2aqD+S7fu9jDNhOfChLT3Eo6of1RBooTALCdlP96cSR3AhEfrpn
         z8h1VrMBJ31UtE72KZ4YIhxD9rWJgfDjlr1KbAtymoR8iS7fXrGhtb8DcjCLbLPVp7Cu
         WL1qwa8CCW7DFzMK0V9xMKunMpZ7m4eMkg/4wea4xtNkyUYKsxfCFfVODoheRbZQTwl4
         IEpRD8TNt9NMEPWfbE7zK5HT3x0kJtPqeqxEmkjA2cW57N5ssI24KECDmvMyvz66wWUh
         4yGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795536296; x=1796141096;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DIv1r7DyQnE6vUFPLK0+v1Zp3cuTMvYc0ZOntsP3xLo=;
        b=IQldk3LEk7k0Qusglm6cxXWZhIZJamkvLlAFLU6gwgwOqSxxAL1PZ9Y/Fek4OqLbvT
         wm71vmvIl0KdOYpg+Od3X/dWSHEspEXqS+vnUdwEUGxHarq5NY0fJomlhN9eWCYJ6eGX
         JmqFh4LNMc66RDXgfAraCl3810DJHjNdnBGBYJaqrAJ4bstvsytRcMtn9F1l2MTHKrDl
         hBTx4ulxkmFBKGWqgklpQWqe0PV3livfDuVrSsxp3Cy3Cq2QugcYmk4OPp+jx4+dDx0P
         VEf/QgMvCiG/Bz1B3E40Jo+tOvzHUy1GB5QnDdB7QLurZcJzlWmVACkW8DSQkoJ+Oq2V
         HJrg==
X-Gm-Message-State: APuU4Z+YYCbGNKgL6fp6z5G5yPovVJ+bugPXF9fSe+xxHY0YGoSQVM1/
	T2bFQfeZrSc1Jq8+6iSQPa5gmx2bQAc1vkGaqgJp2zUm8jYps2p44oJ13ThPfCwPO1td0jKkBJl
	G3Xzx/goNllsPH+xpsQ6TzAjKPoR3M1NLbw3qbcR2KSJ+0kk5auy0n0GGUZQzTsYU62v5rlK8IZ
	9kCr6U0MEcDVdi3UNVxey4IwEjwcP4pWNmcF/jYg==
X-Gm-Gg: AZFdTZcoRSw/2nKQRgK0YfZ8JwBmV6z3LJSBEsG0jw82VhfAKZWciJEYvnuFm75HEBO
	2DFg6mLu+xWI4m0qkQibrAEgQPSamP6qh3/bp8LIHFAetIyVSKUZgkeo0JPTV2/7Ic0VUdSAbzc
	2rrl2WJyZONiw7t4wxXX3/CuOuhRlRvQUwTvuuU4HdmbrhyOLByoWUOwg4kO+veUHnNwM7rh8=
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b41c95b0cdmr13442078a91.41.1795536296170;
        Tue, 24 Nov 2026 08:04:56 -0800 (PST)
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3b41c95b0cdmr13442035a91.41.1795536295605; Tue, 24 Nov 2026
 08:04:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <652160e3-f3e9-4d55-ac26-4281f20adbba@oss.qualcomm.com>
In-Reply-To: <652160e3-f3e9-4d55-ac26-4281f20adbba@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 18:04:44 +0200
X-Gm-Features: Aa3M54pOChghNEtM6lEHIE3as8vSx6JXDWMUdPQPXVS4OmrXTOfgQ_ivQ-zEy2I
Message-ID: <CAO9ioeU-iUhyuqDLaaOBDbkWFRqbxFCOi8Wd6psOAnkWQAm1ww@mail.gmail.com>
Subject: Re: qcom: update ADSP firmware for sm8750 platform
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org, Venkata Kota <venkata.kota@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: 8PpkNfe-NH_yCTGfhw-W1Xl9WR6hpFN-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX++PZM7CkkIbK
 6mlI166NlUCayf+N/kbtjc5CQMqfilveyJ0xt8L7BLU5mcy9KS6QFwWEtQ7ONF5AblMSwZOmYSJ
 AdzNlNxvsQArPS/MiK04nzvmPjC19RM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA2MiBTYWx0ZWRfX7FxbhaRDIbLK
 HQpsF5QXctErERTenwwn51L/TQQO1IvuYANcE6x2kcgBexfJAUjGhAJWTOTvqAza6Jq6nftjPN+
 AufQaG5JrzL1kTF7mndPamobUXMoCLNWkupiPbOHMBTF2e48+IyoA6VfjrVkjEXsnywE1VvfMGM
 pzCzCv51Jomr2l2cC0blSfyjdkg6vuSqRZyAoOwOjCFkXMR0zdVfZOpY83JunjjJCOuSe1j1avg
 kjH0WqdfLJBcoxsQCvPpWE4IDXJ2ZsZYyWSOn6PiwWh+Ak2TQRWXQSu/dFoZBxDhmeHPKx28Ac8
 NaZzM20/8frVWvtZ6DNpWSA2WQ1SicoYtEBMw3BpXhqHnDRBORomdH1oMxezNZC+vIope4fVrF4
 z10Oa9W1+2Hr2Sq8JcNBCrM3P8SuVlJ6/4w0iBdHSl2ViEg+UWo35ZoxBmBPwy9aUKJP3HFlfDa
 9hj9wZeJjepDuH7trKA==
X-Proofpoint-ORIG-GUID: 8PpkNfe-NH_yCTGfhw-W1Xl9WR6hpFN-
X-Authority-Analysis: v=2.4 cv=V8DoQuni c=1 sm=1 tr=0 ts=6b05b5a8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=qC_FGOx9AAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8
 a=A-gRfYa2Y9te7RZ1CbUA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_04,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611240062
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 at 13:24, Saddam Patan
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
> dsp-fw-pakalaadsp81
>
> for you to fetch changes up to 761a3f9dca43649038de9ab9749a7395fac67266:

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1397

>
>    qcom: update ADSP firmware for sm8750 platform (2026-11-24 16:37:58
> +0530)
>
> ----------------------------------------------------------------
> Saddam Patan (1):
>        qcom: update ADSP firmware for sm8750 platform
>
>   WHENCE                   |   2 +-
>   qcom/sm8750/adsp.mbn     | Bin 17680824 -> 17676632 bytes
>   qcom/sm8750/adsp_dtb.mbn | Bin 167736 -> 167736 bytes
>   3 files changed, 1 insertion(+), 1 deletion(-)
>


-- 
With best wishes
Dmitry
