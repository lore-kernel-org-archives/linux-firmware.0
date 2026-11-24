Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B66606A31E
	for <linux-firmware@archiver.kernel.org>; Tue, 24 Nov 2026 11:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0t+dhkh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SaA7JTIK
Received: by smtp.kernel.org (Postfix)
	id 53CF31F000D1; Tue, 24 Nov 2026 11:24:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795519456;
	b=nxrcCnJWk9TpDUSVy3T33hXkvVHsa6L6OgpbEwum06pwqqXT2olwGYzp1dKGMPQHWl2E
	 Lz/gXUuVetGt6ade35lqmmFJ+AZOxdn2uP8W/SdCq+53qVC3PPP50JiEZljnA8J14O/M9
	 L/YJDp9VZg6Sa3V+IGaUhxu8GDj09kdJsg/0++ObnG61zNNJyYCw3roBJddhVeCeZPvnd
	 NBviETHa6/n+o/0Y2f5lYSADgIUV9wQXHmlg1zqBZaNyGxsR0j+zpAu3hTCpA0e+UwnqW
	 9mEdxrjGe0HISAS7WcJplmqpPPxwNILjGfqBDhJ1gmNTn0ZdaOom0c3mdEtx7/i2BcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795519456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AFOflKGeQ49wqWRlZOJCsVXoKfOvCE4mQd8i2tufKw4=;
	b=uxWFKHXtzkquD76+YDzvcoF64QKcx+80/U66sgBDyp8uX5EQz+r8nyqtDGAkW1qc6pMr
	 VWjecqVQW9U2yU+glmqTRL7zfmcLAc/zv/4/URjgId1UyIjtqhDwW/QJCUswb9GVgwXDh
	 0Z+FzbfWDwal7nCgRWGLcX8A8wBl0kW8Ke/Vhy/xlwlQkUJbH2Mz//oVk8en+BIaKhxYb
	 A2RY7wxzd4EfrJiTrRWKk/Au+NqGMGG191rqxSK4/rbcENMzbJswOmopWNNdd+n7YkToP
	 coZ+TG7qEQZRBVkzN5TRPoSGDH1jXm2qoxUlKY6AylmHUwNU9ezIcQMhrm1zJMg/SMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0t+dhkh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SaA7JTIK;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4CE21F000D0
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 11:24:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K0t+dhkh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SaA7JTIK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A4CE21F000D0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AOAujkg601626
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 11:24:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AFOflKGeQ49wqWRlZOJCsV
	XoKfOvCE4mQd8i2tufKw4=; b=K0t+dhkhv/7TXa8Kmev1jOFxrbmkJvB+OsWJJg
	9gbuBNNjsCBu6LbXTMbRwg3w7ZUrouGNoT4gzKKwmJwMNN6WATy69Rh+dv0/OxQP
	TXLt70RHjwUB9coreBXNy33vh8G2so0SxiZwLubMomT6f7keBMMKEWH9vc2541TC
	m4wXVBhWTlwD25p4SYNjFtuEPdF6ePWQfe3GnN0tsitHqSq1SWDq0M8PMbv3eHpW
	3l1HipPRPixtEuuOQjaQGdXRJPsiO0wp2AXkRmjPXmb5Gx30TIFdWtItxIZhhd9O
	8XwiT4t9RrgjYqZ6tLS9p03j5yiuXdkmLlDkrk5pF+4Ep1cg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j50ky2aqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 11:24:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so7160970eec.1
        for <linux-firmware@kernel.org>; Tue, 24 Nov 2026 03:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795519446; x=1796124246; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AFOflKGeQ49wqWRlZOJCsVXoKfOvCE4mQd8i2tufKw4=;
        b=SaA7JTIK+4BrY9EqITic5K98H7pTjcHzyqDcCNaA/9Zf0+EJ2OBenR5PpLrxkNGSLy
         ykI5E9nE1cSg2NkAuYwEYkNUg70o9bfSHTcKHX6GysDi3yHig87PLaKw2AgZXj5NMooR
         FMvhAfO32Qwj5cSTOzEGBwS7CkEcB2EwqcBJR0mVUTNGmBcjI7hPpod32BSrKBfeBr3p
         0GmhfxVW/X2QTg+Jfb1ABWF8qUSpl/XP/pxuQdvEhYZBSXxveVcg0zoNB4DDnzwlMUIU
         YMUtLzDIHEjyzfnmyN1K1TfD+BLiZm1bTHVGTqMhchTIIVstcK1Ye9TNvgg3GQhgnzUV
         Fo8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795519446; x=1796124246;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFOflKGeQ49wqWRlZOJCsVXoKfOvCE4mQd8i2tufKw4=;
        b=OcFmrZkYpXWbZCYVB+bNzjQSlfqSMmZmpmK1lRO9Ay3t60tbtV7FFyQxSlZO1bTuJ/
         6kmVMG+ld4PMtnuTcdYVT8GmDJS2mIWbOA93LWmwSfYPZG+x1nnlEAKGnEI4MbOzZp1q
         rjy1D0KwgGQ5ya/19Bt0fbuSGf74thT7rOh/AFcNE3AFIJRgFh/ouZM+j2+x5AsQM3GY
         dWPhDm4YsqKDocZvOvo+ux/6E0rfsBc0OddVH88zNSHycBvt/M+b5teovDi8CtseO2R9
         SrX/yn8Q5GktxUtAO0zB86P8gmskqsbppRTbKw0D69pZFkpcSLIQ8AepNp2Qn7/XdND8
         QYbA==
X-Forwarded-Encrypted: i=1; AL+hErHIK9CU0ga2DIX7pVH58haXmMBVniz5mjMGOBfhdwmloJLQdFdggx0qTR59aaYTDr0RxbF9+8k6ZpsrSLXDDw==@kernel.org
X-Gm-Message-State: APuU4Z/sOfUMeI3fUTMvunPuQpb7bDJBoJsRfWPDmmKUsfQDPk8J/j5U
	dPCpIwKEkXJcdfMi7fFsppKxokTKFkerQrp7NJgOEQyolkI4hbRu5z9iDCMYDrY2njfDV/FkM5Q
	PZImmNbqbLvEdrcNh7pOFhkrARjQNuB99wBEoB+dFOlV/YP+5vA6S/qXyzwkPXtw=
X-Gm-Gg: AZFdTZeg2hCNjYlJyYcl99GBVFOWBX6Bs8ZhjUNU3HJ5CdXQ0MPPT7wIvTQrn1GST9s
	iLlEc+Dd+st58QB2RGMdija+NPkCVadPn7mEOuqlQeq5LWTWSgrv0/nfXApUefRmyv5W5SlioPs
	yK181PrR4pNxCiqCB4SzFIvW2S3o8i4S/jKxUYnpqzcNzfQvrzBTuu4jqLPBxQKposaOaj9djtV
	1exDjeiJ3ph83pCet5SVxAfocb8feK2Jj12wO81ekwqOr9mRWCu8zdJ3wnNE73WgDs8Ce3CnAaI
	n3OZJrMJ9L4mLzkRDIHQKtwiGKZ9Rs0jyPTzAiM2cO7cQNLD1IUW+/7Gx2FNk/E0uEnUYt4/rIU
	TMRK6TruP50Y9QGzbJPgTDM7kqSE6wHhNbvW9axGiE/Ue0rmtN7MNhYDrVI7ZUqCUyMN0SqBHXl
	gjQA==
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr1279182eec.12.1795519445660;
        Tue, 24 Nov 2026 03:24:05 -0800 (PST)
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr1279153eec.12.1795519444960;
        Tue, 24 Nov 2026 03:24:04 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm40841054eec.13.2026.11.24.03.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 24 Nov 2026 03:24:04 -0800 (PST)
Message-ID: <652160e3-f3e9-4d55-ac26-4281f20adbba@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 16:54:01 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: Venkata Kota <venkata.kota@oss.qualcomm.com>
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP firmware for sm8750 platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y+ptIReN c=1 sm=1 tr=0 ts=6b0573d6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qC_FGOx9AAAA:8 a=UXI4rCcyJQlTlTAdzDEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-GUID: WIPs9TVoVds0GTHCEnbLPfrI-1EZVUg9
X-Proofpoint-ORIG-GUID: WIPs9TVoVds0GTHCEnbLPfrI-1EZVUg9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDA0NCBTYWx0ZWRfX5KmoRvNDJMR3
 Oc18TG91mj567obk6FUpNgj+pyXCedrJUzAXWhPmIZpw3uM6xd8gyhCKaY/LQLjNAR2d+dO7E2k
 F2GArqeNvvYyQNusWujGhilH+DsAd+I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDA0NCBTYWx0ZWRfXx8zbcMztQyEC
 bkh1FMnHTq8fyN1QtBJI/ht0WZSQdnKlynqek0VePPZG3UjgPBwXVDKftGmyawsRCIlDlSbiT8e
 /DZyO+gPyyB5pD35dusSaYRNWcxtJjIS1P21ufmkpy0dH1RC+mkgDCnrcldA5m7DkSxQFAGt/R+
 +pE10tfEd5PPRH4CXEZ/OSk0h3fQYiHjgScB0R2XP3ipGEKnm7kljCKzsSuo1VMaizluqaSojUh
 UJbkFi98Yl8FgMBP7naXPOD61ldCboqqrJiHnsR+rbWNPJuei4jvwCvzVbaB2i9vtEuVjJjqHtI
 /gkC5kO429bY0DTmAxr+BqfP58FQliZMLEthH2MxwDAiwG36F3CZCdlvYMuJnDvlnbxJmGP7tXa
 JNOHP9IeSkg9HNr/1SaAEicR27v0VB/R1k14O2uCb0RtV4hrZ79bP4PU9ppIKeeznICQONlz6tF
 Z2l5O0jlbgIXC+upmkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_02,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 suspectscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240044
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9a364ea424155016663bfddcb37a64af4a1fb927:

   Merge branch 'clo/dsp-fw-shikracdsp' into 'main' (2026-11-23 17:35:10 
+0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-pakalaadsp81

for you to fetch changes up to 761a3f9dca43649038de9ab9749a7395fac67266:

   qcom: update ADSP firmware for sm8750 platform (2026-11-24 16:37:58 
+0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP firmware for sm8750 platform

  WHENCE                   |   2 +-
  qcom/sm8750/adsp.mbn     | Bin 17680824 -> 17676632 bytes
  qcom/sm8750/adsp_dtb.mbn | Bin 167736 -> 167736 bytes
  3 files changed, 1 insertion(+), 1 deletion(-)

