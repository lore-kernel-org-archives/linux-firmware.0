Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2388E606A31D
	for <linux-firmware@archiver.kernel.org>; Thu, 17 Dec 2026 22:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puzh/ii0;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG9tHLuX
Received: by smtp.kernel.org (Postfix)
	id 1E8C31F000DA; Thu, 17 Dec 2026 22:08:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797545323;
	b=atRSvTDWUEOto2u6JAlqVtyqun/+hmddLb/Tlte90kAkdMEzh6IGFaODXEluyZSrdbZz
	 n1xGSEpY48pCefexZZoua/UhHSLA6wEdcoUEs5S5qDidRc0fQVOWiIBBdwVf+O2fj8Wpk
	 oob73qbFICRdAyvYaecnqCFVhtWnO5tH8jfXOo/VNydexH+pAwkmgkobika1yROveumVR
	 FYxrEx9vzhVoATTXoqQe3hDk7reqKRLAn7B5si4ZrAW0vDfiO0MV0MPYooF7Txd+5V/qK
	 Iyemzz1HeHAjwkt/22y5W6nsclqN7BCrfW8cwJLnMc8jckeK7dE/oCqTXppxSkWu/Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797545323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DvZQDPaa+MNmIQwOWILxQlQfyp8nWgS/y4bksWlxrYs=;
	b=PPgUSSC9wlukJqWCEG+7S1R66vOL3j7qTrMyUwjjtbE2PegecWyLPHOgmW8mgir78Q4z
	 ts4649NNecC59+L9Euyt+wkSYPyygG31Dkmp/AGpyLQ/kEF1mINl/r68tEcLvprsJsuiX
	 Qs+nHQie+bh4iDp//3W9FrdZzCvcIQqicQ6FE7ZnKYrNl67skJDAfpa8UxE75/mOwMVzw
	 BCfBSiwkevC2xMKXced6HJYf80JLnTKNrD5aRBJ3P2IHwaOTVDLlI/IgV+mITwfvX27Q5
	 1w0P0x3cKmTpLIf6M2wAnRNUL7gJgP40HOwIwjlu81wLFCIjqYXqlrfAbuetRvMzO7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Puzh/ii0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG9tHLuX;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7DF361F000D9
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:08:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puzh/ii0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG9tHLuX
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7DF361F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLobFh3804329
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:08:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DvZQDPaa+MNmIQwOWILxQlQf
	yp8nWgS/y4bksWlxrYs=; b=Puzh/ii0r2qlP2R7nynguTfqC/JBvkCax9iIx2OH
	CUYx378g98AZNznirppqZwEoC57Mbr+39NecLWS9kcxEHM3Fi+CYOF8K+WL/xaYK
	j6mEjETpTdrqmgSmqNKCx5Re0HTqgZUqXD2isXPPfYpZQ96iE3qokMFZRbTP4KjI
	k8UckUyLyw+55jP5fd3yDYHjWIsWG3yQuR6bs+0UJZavG+Du/J9Gxv9d1cT0c59e
	3opAXO47om08XjVMcrd+VwCZoSZ+0bk6lH9yUl+cHMHuuzEVT9gDrDzr3o9mF/pT
	auBVPK6HPtsuJ3mTwwJVDbuiuD3k14/uNLTNiWQIWwWUGg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hrm68-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 22:08:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so273427185a.1
        for <linux-firmware@kernel.org>; Thu, 17 Dec 2026 14:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545321; x=1798150121; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DvZQDPaa+MNmIQwOWILxQlQfyp8nWgS/y4bksWlxrYs=;
        b=IG9tHLuX8pIxT0YjOKL6lYb4mOYytmabZr0K9lS7XRCSM5my7XQPxt99oGnbFW6g4i
         KSCXhNIvMVRAxRrXH4v2nRxk/MyCWt8Yp5FIhkLseUKMaBJjQsaasBQwPesFmhzmyWzt
         ew9Wlkj66D3dWRBvqrIQLfXd51pEYpZ0KKQusCId3s4SFMxT8r0wTzNlBPCB4V73R051
         sHTn+AF5fn/vpJ/DXaUOetvFOshllO9DiZcpEMLDiGEmI7gagzCPExfTnU1xJQjJHkYc
         BzTIFhINGig5R6IrJGWPH1hoKOYEhM+9aQzO6dnKcoCp1/C5e+2oRam0aiG310NMKVng
         AI3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545321; x=1798150121;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DvZQDPaa+MNmIQwOWILxQlQfyp8nWgS/y4bksWlxrYs=;
        b=WXNwNacBHGwZFWVUJ9vM+jcK32LabRPhiWdwSjr5eisTVKt0CDnbFOQz90SRe6Ykug
         1+2N9EnUTpTPcu1tpwfrRPqS9o9cd7Sl9SgbbZ6LL5DDvRbTYSz3kZSULLPjk0r/hMdQ
         8RRsUGpc5mZconHuN5Gq5bds5GxcP14ZxltspAgDxEofczEoipZt4UTNQmAj/e8DrDAb
         dTJxHNMVGSOVMRXWB4ZD0x5icXzlHPSI43e0ThwHbxVNX/4QpbsCxTh4Uy9YNE5izANY
         n0FJ2Imp9/6OfLuA0N5ic4AI+HDgAebwbrChXc4zcPaGdf0u7CE30E1lpink86IcG7km
         2RaA==
X-Gm-Message-State: AB4q+uHfp5qccHS5Kuje7oI2BCcRJR7Jwc6tlYeiutuMpkgazrFBKlgT
	UrrSZH+50XNEFJRU71QpPhNXTWV1Vm9v8/KM5vhG1xWHmj7l6KLP0CcKlbqWK7//DQ/ISQb0nHn
	v1RoRr2HOMQyTcRhsWHFRtirQTqNOVqAsNWLoAH0acx0DR4La97g/AsA5rgWNIY0q4csLWY0=
X-Gm-Gg: AZFdTZdGx89S9Ds1BB5ydMYUjxmymEa0xwVBHhbBBuO8l79h6G1tY+4faaHIuP36kXk
	Nll710gD4BZjfkfJFmrp4p5cne9c+UJMkLGRgpYDDUlPVLkR3DLnGllQpyfnkvA7mzFEexfs7nR
	ZpMLOgkveNyf7YZCXPkdFqoQWhis4JZJSQ87NnGoTXLK0/5hcDfftRRCV/HpdNOy0yhyDu3PgdP
	HpLhh+uhYNRxfVOIJVzef+j9naBJqxcovnxyUHER0m/evjHSjW0v6S1fi3Sau7FURCpLnuZkCHk
	Hp0fMvHcGmMDTp3FevR+q0Fyv+zpOWik8FUBvW4Kt1DaxJ9pXJS/dMWCLGpBNIJ0Sle8iwaXGOd
	Lk5x4E2bZq0r/yqAcMwjOPy/4CmfNX9yO2oxk7j5N3MgQqf5Uv7FsVZOla8JvJFXm0xXBdnHWJN
	bPCoeSUKVF1Tjv50Th9mtMm1erCajH7+jT+wWx8Myhr1oXeoM3Vtoa7GIJu8cbbtC5jjSScDqq
X-Received: by 2002:a05:620a:370f:b0:94f:ad69:46f5 with SMTP id af79cd13be357-94fad6948f4mr441860885a.43.1797545320575;
        Thu, 17 Dec 2026 14:08:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:94f:ad69:46f5 with SMTP id af79cd13be357-94fad6948f4mr441855685a.43.1797545320076;
        Thu, 17 Dec 2026 14:08:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22a2sm2036308e87.21.2026.12.17.14.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:08:38 -0800 (PST)
Date: Fri, 18 Dec 2026 00:08:35 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Saddam Patan <saddam.patan@oss.qualcomm.com>
Cc: linux-firmware@kernel.org
Subject: Re: qcom: update ADSP firmware for qcs615 platform
Message-ID: <pik7ki2b46gxesn4r6tdovf352iucgt4ygwhbcjtcsly2jhpxe@nrszq7le4fym>
References: <4e477b4f-41e5-4769-b668-3e55215e694e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4e477b4f-41e5-4769-b668-3e55215e694e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b245d69 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=qC_FGOx9AAAA:8
 a=p0WdMEafAAAA:8 a=Z2t2lywH2fr62sp82H8A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: 7Bd_Pnj4nBmNnUknyiWWZYDGIC8h_1lM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX8dKkRVDOK8BR
 W7S3zFdKRgGScku0NQ64lxDqmaLVr8+5xOEELReNgvKcEhCkCA6gHEqbGg9y+XpSRTDBOgdBWgT
 HlE3O7V2H/DY/Xt9J7WDTlvT7ygrmQrWLeV5Bp3nhW+hT3j3JCEBhQ8Lp5Zsr+Gn6WDVAs5Z8g4
 lI303klYAdMBj8VptLGhpozDWNHidINdJ9bnsSVojc2FiqTEHIbYL5O1pFNdrSkU8n4Xy0o/3mT
 rsEKKnD2QCD3HDyapXHBKhRz1UKfLOuY8rLkzs58AGz4qaHFiJ8tEjtwtteHkw3VHCWbiKBkMCt
 bPg8DJ3yTWv4EbrW3Zf8mwe4lnDgIZzGCfaYXnoI7leLp0V0zJaX3ewAYLWd4AsLveGOQqurzKb
 U1ai2HGB0VlssWIgcNSNsa14tYtD8PbYS3LP8D3JijlmQSRAuLztTqRjKeoQbYitZsr+cQV8b75
 492ulmGpw44KHgfilMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX2MVb3Onkw9K+
 qHKPCXIPiQGGAowSVeNlfj4xaBtifnr2W12bNr4SZY82VLlb3V0ast3QREUVTteTvpsLImAFY/M
 A+XlcdxFsqdLGBbiVphvRgB3IOH6sdY=
X-Proofpoint-GUID: 7Bd_Pnj4nBmNnUknyiWWZYDGIC8h_1lM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170088
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:09:33PM +0530, Saddam Patan wrote:
> The following changes since commit 1dbd188c9fe73f17fb5666b0bcdfddd41379686d:
> 
>   Merge branch 'amlogic-s4-vdec' into 'main' (2026-12-17 02:32:17 +0000)
> 
> are available in the Git repository at:
> 
>   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git
> dsp-fw-talossensors
> 
> for you to fetch changes up to 3675be8e9f97734912f6467948338c878a840acf:
> 
>   qcom: update ADSP firmware for qcs615 platform (2026-12-17 15:02:39 +0530)

THanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1467

> 
> ----------------------------------------------------------------
> Saddam Patan (1):
>       qcom: update ADSP firmware for qcs615 platform
> 
>  WHENCE               |   2 +-
>  qcom/qcs615/adsp.mbn | Bin 8532108 -> 9277318 bytes
>  2 files changed, 1 insertion(+), 1 deletion(-)

-- 
With best wishes
Dmitry
