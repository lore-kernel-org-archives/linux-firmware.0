Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1DB606A335
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 12:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRq2Xoz3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIjC3CqV
Received: by smtp.kernel.org (Postfix)
	id 3E7281F00935; Wed,  2 Dec 2026 12:38:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796215111;
	b=nuZtlbbfnrAvGQhmekw9Rc1Nrt2B8FLAiih8aV/oYCXNfZcS2csjSUvhGYGttl4S9DX+
	 qFpk/WSXZA4TT3udBwB9DYvNv8x7KQ6HN8uRpRmAl0btHitotjrtnwEhNbezM4N3u1hIb
	 XGx5i5RyFtLW0yXsWkH7Jcr2sYA00q2TNjnrQdiN+miHNh5MYvs1O02OQY771LEHCyQHn
	 Rl79ZFLfFR59K4dS47wx0ZaJLOZOVwpVsj10joegJ4cRYJA1cQ5TEBUDzgoCH7T7Kbc/1
	 nrnYtZmPCj7cmRVe4nCNO/ZpB+b0rO/NxbuVe4vsjN+4+oCJ4DOfTb9GaAOL+ONIiQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m46ftAfebBbb65utpggkjcxNTGj1kRNfNG4ufjhKabA=;
	b=stAvWqA2CoOJTp07N0BPJ7Nouzjx0mYGa3RhNVJkJh794NmhNDuNx5j++FXjqbHQu/ye
	 1kVJsk7RFkpyi1za3SuqMMqYNgMxfPl9/OIWbRAStXiRdDrN41SC0u2tW2mD89O+af/tW
	 tHd4v29s5XpYOVtD5C7B2gV1qAKnl/Ge6Xd6GAJfeF11KV7vmUq1CHt/bN8YqRhYU3SJF
	 yMB0a0Sj3c+T/H3OuKimN6iR8Toq3MI5QR01GgQUMuNujG8siGva9qckA4Jvp8dmD19vQ
	 ecPk5hGwB6GpRaiVqnjqfRb04W2iQDgS45c+jEZru9IS9Cj3rpxb89vV6QC4doRs50g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRq2Xoz3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIjC3CqV;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B432B1F008A0
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 12:38:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRq2Xoz3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIjC3CqV
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B432B1F008A0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BjJKS672435
	for <linux-firmware@kernel.org>; Wed, 2 Dec 2026 12:38:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m46ftAfebBbb65utpggkjc
	xNTGj1kRNfNG4ufjhKabA=; b=XRq2Xoz3Jl3EskBOzMzGqS1Lidy4e95RzmoBdg
	EFwlqM+DEerepELOLyQUFxOOgfnUcnhLnE/ODiSjX51NyXX3V5EZ97bUeYtAvz1A
	IJ8sfJRFlRkuC5n35KrGeLLXzh1R+gw+Ib+X5zmjIfC7FM+MF8n+8KKDB8JsAOOa
	sm5SA8WiKoN/OOLheRc5WILvPpVSKGnA1IJBv7WSqZfa5NpGFldLRHgVTMqWlGcp
	LPhwS6vOTeuxVG6xluIUGSCy/3XBTL39wVWoptgJB1Do1rTS3kTP4i8/55jRnP+p
	6p5Z8uzU+yH57sVq/3Nu8Aljkl3kYnoAmR7IyIUNfJoMQLNA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3jw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 12:38:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efa9aea3c0so175370525ad.1
        for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 04:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215099; x=1796819899; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m46ftAfebBbb65utpggkjcxNTGj1kRNfNG4ufjhKabA=;
        b=aIjC3CqVeTaMrvsLMOfb1sDUQWiYNehduuSzSxjBy8jIEOh6NQwC+Ssp3rX1/ydV70
         VzJCeSoXORsqtooDDg5iJ4er6COk3YYXct5szTQTGC64HGLIbydnCUnqKYD87HqeOD4y
         WxjO6rB3Za5TWahbgpl4ajuNGZmdqXVmz2zCM/pooJkYn1lesbEbf/3/boNjGSRghs3o
         OwH2hR6JaML0EQMNnwKpmsJ+tMBamQHEmkfoWKkEbT29DTG1QUBS/rd+m3T2D2c17swK
         263PyjzlInv7VuYookFsswgXHqGNAX2c7Ouqb8tV5fqch0xjmncRQVt7dMfK7O73/QmC
         VYJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215099; x=1796819899;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m46ftAfebBbb65utpggkjcxNTGj1kRNfNG4ufjhKabA=;
        b=2jMygRSe7c6638fxrH/hw7ADAY5/tUVnHh0ERAq54UingaetU/6MfP6hjcL32LkqII
         JPInq7XRx1wjCbBOWfs4kp41cXFfH7poBCC0EYxEhUndD0AWF2A8D3lY/FGFaIbk53+g
         qInxEb9hKxuLUQe9wFDZ3k+CaeAzoFDZL+/fgRKZwEpgDrk3J2m2lrL3DANEzL+oZBR/
         dz1w5wY6BJunwz8GPXRbq5V707OF7mnwUgIdnBR7uWP/WtZ+bpuwU6rtbPjtjoVqYYVN
         TvaZ+a60U3Eh65kx88epp97kyZk6sbX/BiOOY9Rv/ldgqXCky9VRKJndBNiBRpTth8PI
         xP8w==
X-Forwarded-Encrypted: i=1; AL+hErEYhOKXEt7HMCosSm5l3CDRzPpQlX2PLJyuA7vm2zs7W+wk33h7psG7YXYJZE3BW8YWdQUGP4PEaNPZtyDYKg==@kernel.org
X-Gm-Message-State: APuU4Z/UtoP08ZMoxW5CtY2LTP1ZQXa7EJlgCN+ntCqcUBYnhRLHCP6u
	zmjTKfS5aTNj8NCLqO5W97gGLFo2NvL30hYsaKytqHuoAqsoBphRk0SgRyyf2y/e3XMajdTM4G+
	l2fyFHOV6wEqoD3ofxH4zfggM4hJ8c1Sfu/iuDKflO2uOPggmkfMFAD5+2BaofF4=
X-Gm-Gg: AZFdTZcFZgwpDh2uBBezHir+W3+mCp16q2EKVN+nYm/zAz4X2LvSJLT3jX+Md+qmeM+
	f/TisK6r5aoR2tehDPtMwXi3O+eHqUW7hVcpjRCwhv310UfDURfywZ2uFvMUBJO4tlWLDThqt7e
	SwKyDWBIrfTPuiEf3WCC5ykWDaBeQ2Le/SQDrFAWB2Y8dFoZKK++WvYehsvBTVeoZlYQkcmbmHT
	W/tV6c1IZ3w1LjCMr6hzLUPP/SSQTJ9rOlAFuhm51xwInjWKm/kRrmG71HYSFElXibrsxqnN1+C
	E+JA/kzQKVHtdycQIgEajNf9gnfyBo52n4OtxW59yFYqBh9ORqJozqkX+y/TgoG/cRFn4S4FUGy
	gHcwdtsr5AWyJwCO/yk5RqgL1fzM/bn6tOW16oRQkt+OKDMVtHK+x1ZXhy7RIsCGC8QwJSnSuUU
	uf
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr428820155ad.35.1796215099193;
        Wed, 02 Dec 2026 04:38:19 -0800 (PST)
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr428819785ad.35.1796215098659;
        Wed, 02 Dec 2026 04:38:18 -0800 (PST)
Received: from [10.219.56.77] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ff28fda8sm100988565ad.56.2026.12.02.04.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:38:18 -0800 (PST)
Message-ID: <c76a2355-b850-40bb-8695-f762b330d8c5@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:08:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP, CDSP firmware for hawi platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX1USEsK9XW637
 OZpRfj7NYSheykdoOg/Fe47N2djGAM6R33mTjR1nSGmZLlVxEXdDxzPYjOR345rQaII5YNiWgsM
 SqhtGAhdRmUZbYfv4tB3+IMZE3dyHaI=
X-Proofpoint-ORIG-GUID: OZoePMjHcNgDuuYQapAX3FDrBW5kzLKW
X-Proofpoint-GUID: OZoePMjHcNgDuuYQapAX3FDrBW5kzLKW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX92NopZ/KHLjV
 w09hGrVTxZss5q4F9AqdprwqS5MjZb2icgPgmNlDA4RJ2lIyG0R8txFKwOMCReHFn9Mq+1x8gTl
 oIoOHXrSvpRZ4fP/m0Xrv5E1VUqOKMmPQCitfpJkd1agPo4n0N0XnXlvAcqiULlqCP/7JGA38QP
 5lOKdmoxTYbinUCzyroXP8tsek3ZRZjtnooX9hD2kdc6Fj1ceiQE6Nz0O9uTuBpRV8kddM5Xppg
 AHifZYH53ji9FCD71WMXbSLK9tyTwhUksM85DXtY0dvHIgGS+ADylaQGHtlUeZxmCRFYoGGattU
 09P++DPB2O3FG0VvzNERnvf4VaXdVcWmBlRn29Zc8tB9l3sOx2VVe70BK7MInyISzMJY8xBqqZ0
 ++btJ3PFvlu62zhpArBShNTbTzQPAAXi3f3OPo1GfPZOP9QNqeoCvOPa4x0HlZukDChZhpor5Yn
 B7sB2qMac7IjvBv4PHQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b10113c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=qC_FGOx9AAAA:8 a=S5KCCk7WTzsCnxgXKVkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit db6340534242a84ac2e946faafecf6fa8e7fc31b:

   Merge branch 'robot/pr-23-1796139907' into 'main' (2026-12-01 
20:48:10 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-hawidspall

for you to fetch changes up to cef0c13021920705a6794a313d6c66e29d18aedc:

   qcom: update ADSP, CDSP firmware for hawi platform (2026-12-02 
18:05:19 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP, CDSP firmware for hawi platform

  WHENCE                 |   4 ++--
  qcom/hawi/adsp.mbn     | Bin 17086728 -> 17090872 bytes
  qcom/hawi/adsp_dtb.mbn | Bin 180040 -> 188232 bytes
  qcom/hawi/cdsp.mbn     | Bin 5329528 -> 5390968 bytes
  qcom/hawi/cdsp_dtb.mbn | Bin 73544 -> 73544 bytes
  5 files changed, 2 insertions(+), 2 deletions(-)
