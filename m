Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5198606A31A
	for <linux-firmware@archiver.kernel.org>; Sat, 12 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pybpnOnN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDW/h4Mr
Received: by smtp.kernel.org (Postfix)
	id DEDBD1F01564; Sat, 12 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086274;
	b=oW3dVXivtuUzBiAQsW/piPEKAVq3QiCuZ46h14SwipDWlR47P47L//xpcjd3okHOQrzx
	 Ng9vfD8zyuECXIh63FMd5UTD0SwhKYlkL/dB1ZOcB/hmvqPvs3yXHtcxldgW5n3/JI8fW
	 ayOSN2y3UY5OmV3S31pnWWksKBxco38ficH4RlxRCJ9dchBxRdulFV8x5CxPXfG4h7Det
	 Aw78MSZmMPHe/Yk4n7tKBKMR4ESVMkSUEP3Rt3cZBwj7EhnmznUUNZbfA1prHIWETpHmI
	 qpkhCc2HqKOgAzkCDNCbQ0VWS58rN/paQE1dyyXvHDzXyg4SCCuYwHp13pnWjUCkTSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=86cbOIMqSWQJhq5DFC6/dVatqOQmtSmE8i7/naHV/e0=;
	b=GyKOeec8mPnzj6Gz5zsmfRcfz+M/KGWO8CNJEmOmzx7YL/TqBRg/gqfS4o1f7N+0MyO9
	 jz1RgPnQkq9c/pfUYFdqtkut7Ui5T4tJGK/d5akw1E/0DFY9tUh1LzLms8ZMb+uYGDJo6
	 xGvB3Vzn21piczrMiYqVxT2LUR0M/5vOhbkj/lbMcvzrE0Y1ufe0PWiatde24dvfl06DP
	 KUGw6ZQEOJMsSqU4I0YpKyo2Cic3yduGupZTsnCGRmaWuosm/SNYAL+UnN4Wkif2Un+H9
	 DkrYnITrTYFjWVCO4m4h+hSaCma1fw/Zz28GNg/CUAdhthWZWd+Z6XD51Wx3UVbEO2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pybpnOnN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TDW/h4Mr";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DE691F01562
	for <linux-firmware@kernel.org>; Sat, 12 Dec 2026 14:37:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pybpnOnN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDW/h4Mr
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 1DE691F01562
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC596HQ2109946
	for <linux-firmware@kernel.org>; Sat, 12 Dec 2026 14:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=86cbOIMqSWQJhq5DFC6/dVat
	qOQmtSmE8i7/naHV/e0=; b=pybpnOnNUwOWhEjo77LSSnzpHh9iX8pcmdMafoN2
	nXnWZU5BqC0+4PWxB4Dl2fjcfIxTdC3dYPOJoOLKKqwt4zs+qbt8+M/NhGNzk1kh
	AMbL3Yuno8r2M9TSv9aYbRxnso8txSfUqdgazsYBMwKVQDKQhsNZtr2/8iYVu/T3
	ynhQYVHgUz4GcqC3gZwN4Kd2bdoJCeUtqcu4Pby6uzePuzHzEituITqx7CdbT+yK
	rd4Ztjvpd4idVh/cVfc9c+U4hfeFajl/YC90HkYRe/S5D69ea7b3nWHf/ZGAasUH
	dw93fOOtNn2O+V/Pwlr0/zpV5cNzty7FtFvqbAdl6GCOnQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj30vf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Sat, 12 Dec 2026 14:37:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b08031759so16540885a.3
        for <linux-firmware@kernel.org>; Sat, 12 Dec 2026 06:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797086272; x=1797691072; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=86cbOIMqSWQJhq5DFC6/dVatqOQmtSmE8i7/naHV/e0=;
        b=TDW/h4Mr22nH3Dtj9S6XgbUL3rug0Sy3sHr6zyqKfuIR1wkuQIDLgOwd8qQPkW7UFR
         x1FGA1FHE1T1erxbeHLUATLbw102vHqv+FLKpMX19Tn31hVf/kE4mv3m7nDdkJqNcLrc
         B05V/4a4Tr+okVeW+528Is6CFSWQminstULmHs50v2kLV9+9qs/Lf5T3YGnN+Whv0pxu
         ZWWwu0EFGWywQwb2NwXbVZG2HjbsvAhEBSsl5b+coURcqdk/oR+10Q1tHIaFnif2xEj1
         ItyqE7lBLvsXmmM5skPGjLtxIE/6iUkLAb/yNs1ja3bDGS332eAcC/5N6XxiHdDyeo82
         PWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086272; x=1797691072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86cbOIMqSWQJhq5DFC6/dVatqOQmtSmE8i7/naHV/e0=;
        b=kpdM3yoQS9gVTwi25LGuqM0gxfn6BKH+9M7OHKsRRad2HS9RY05fjRGcuomCbGu1sy
         jD1xoUVbmTUb0YB6m/60QXuaEKdWEq7GOwfzTtCL10B+PktbWOj/HNgzgI1NbMNgfbT8
         GcxuKE6NXe3wj8MDqdmDH8d0pHE9wJYL+WXNVU+5CDGVFC41tW8uYstl+oydgPewluCP
         diZjP6kpwL+MPcpIMjoT+I1DN1j76CwBARuy4au5PlXEyUy7TAVuhOuT+C4zySsFBDgv
         3reN99qo5h47mxQG4Bte60QvaD1claMNOgBONNz36tYhW14DzPnzVWPejT3MAbiFiEb1
         t+Xg==
X-Gm-Message-State: APuU4Z9v7JnCi8xXXk5B89rPVfAfXgGqni2+wvjilQlm2c4EPVzLTp0t
	MQXUvVqwJqIeT2JFhxYF3Txca0+miB/sPUaXArnzelV8NfTP5GeUUdgHViWfu6QOqdR/bbyt87E
	OfqcvETDQnTVfsZtn1sQvefMihZXciYLS+tdDzWoehlpMLKQf9Sx0G455fqEv9DY=
X-Gm-Gg: AZFdTZfcPeHtwahYhV3dhPxXxk1Sz53whxuBK8CPY8e2pzxcRaZnMFs6eBs+xYh1W2p
	JlZzFb973/zfw8+/46Pf+vSsFj9bcCHcywfIQagzKLy3+EBN1GNAGZsoYt050S3PwDGRAOoyopS
	IlQ0tS4lHcteAwZe14wxaOSRax4LnfDhpntIti9ZWJaSjbCkwwuz7VyEiaaPdJ9bwbqhmhYcVvJ
	7RYVcg6LXDjMgkA5vlsVoUX/0lJWhu8RTcmOHvvnaEOtKhbtUZA5C7xtN8nOBeIRmCPAZjqgZAg
	cS46udXwEKPmwmo9FMX8eiWKUXqBffPV9CuMUoTQYu6rWcXbZINNHU3v0xc22TWEKzZyV1kDhpn
	ulmEvSHAFG+XfFul6mmk+rSmTmnF9VpSAMOWeFXKppilzeuQaBg/QyD7m8YagfOurXcE7nW7ipD
	t5RUA+sqXqazV0fr3S89OizTtTKssWDP+P3kxYxyp3naesKwwI7BZ7M8wC9s7JJw==
X-Received: by 2002:a05:620a:1a1d:b0:93c:5958:9de9 with SMTP id af79cd13be357-94b0027630fmr203197885a.33.1797086272159;
        Sat, 12 Dec 2026 06:37:52 -0800 (PST)
X-Received: by 2002:a05:620a:1a1d:b0:93c:5958:9de9 with SMTP id af79cd13be357-94b0027630fmr203195485a.33.1797086271763;
        Sat, 12 Dec 2026 06:37:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a33dsm129076e87.16.2026.12.12.06.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:37:50 -0800 (PST)
Date: Sat, 12 Dec 2026 16:37:48 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Subject: Re: qcom: update LPAICP firmware for shikra platform
Message-ID: <luhdgjri2karxad64rvcv3c3jkoqjh457depdek5vbuhtorgow@gqkgz7vvahr4>
References: <5a163b56-92c9-4eb1-9caf-45a7e705499c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5a163b56-92c9-4eb1-9caf-45a7e705499c@oss.qualcomm.com>
X-Proofpoint-GUID: nK7xQLLoa4dqhGQZq6jtwnfpfQsk4znh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OCBTYWx0ZWRfX/qpOV5Z96eXa
 nykJibMpbVDsxTZlB4y5ZEQsQWrqnOHpBuJvaEe+pGnAzXnH+jhtXRgM4eAC5QaBgxat3VHsYEf
 s7oqsfp0tkkKDU4fFNSlvQsgHVaeTOndC4xRczWDafbY21I/9tFQ/FPkHAhKzCcGELrFmnrgMtO
 KIICFh9RFck6i+gUpuMBu1ST+AT068OBNKSKv/o/5mFiqR6k5bl+6yl6HFtZCiU2jBaAvjKAlkn
 ECLpg2kg9+z76T2do5ffWHiFoSgi3XyXh7UIN51RsxNmK2nw9WFVx4r2Ze1c6flJFSyfCyxvdTB
 p807WnPSV9VzTG1lQjsaFKJ/Th0Fh7wWLbwo0NfqQpocmOr4EUHSHkieNZz/jnDEslxCmuB3yMX
 r0OCRyzCOYPICN18TADcePkeqxai4JP1dAXbDwxrT4geTgh6B6u+llSx7FqTv4eLVfLYFia/Kj4
 JEWwWZS2Aca8fUTUtyw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1d5c41 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=qC_FGOx9AAAA:8
 a=p0WdMEafAAAA:8 a=PTvdxg993cK6GedsPi0A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OCBTYWx0ZWRfXzegFnl7f2QRm
 uPLqqWEojO6yfu+BJVh8YXAx9bwWlEjtozcrBSpOrSotjSeaww8gGIfwLm6OynGC/0Q13MuuJ6V
 C8sHhuVl99Ks+5L6JuOJ80AOAXY4knA=
X-Proofpoint-ORIG-GUID: nK7xQLLoa4dqhGQZq6jtwnfpfQsk4znh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120058
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:47:12PM +0530, Saddam Patan wrote:
> The following changes since commit 212af7b54ef5a6030c3ca9573e601688fc4ba4a6:
> 
>   Merge branch 'main' into 'main' (2026-12-11 01:52:53 +0000)
> 
> are available in the Git repository at:
> 
>   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-shikralpaicp
> 
> for you to fetch changes up to 617bc906211c8bd2e4844c2c8a92643baf34fa47:
> 
>   qcom: update LPAICP firmware for shikra platform (2026-12-11 15:41:53
> +0530)

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1452

> 
> ----------------------------------------------------------------
> Saddam Patan (1):
>       qcom: update LPAICP firmware for shikra platform
> 
>  WHENCE                     |   2 +-
>  qcom/shikra/lpaicp.mbn     | Bin 1279149 -> 1309477 bytes
>  qcom/shikra/lpaicp_dtb.mbn | Bin 39984 -> 40448 bytes
>  3 files changed, 1 insertion(+), 1 deletion(-)

-- 
With best wishes
Dmitry
