Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479CC606A31A
	for <linux-firmware@archiver.kernel.org>; Wed, 23 Dec 2026 05:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFklqxgw;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpQtTuBT
Received: by smtp.kernel.org (Postfix)
	id 4208C1F000DB; Wed, 23 Dec 2026 05:25:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798003533;
	b=ZVolFBEn6ISrqBGufy2rKkSvckuWdWjGIhL0Pjrf7oYeYHQAViNmYSSAMTifp/epE1Kg
	 ZQ0QTxZNtVba+d1groEwqDUARilPD0miH3CeJ1elEzoGtvlUolqJTtL4CV77S4EiY8eLu
	 FPcUx4yWZXU7Ijz/ZbXMmfR+9Fa7/nBjiHzSCkZeVPxNLZYtLdK1xvu09LZn3fC0z1BEL
	 aAzI0mBChCNsdnBhigyIPu47m8qLNiqt+9UDIvK0Gl8TudqTCLYD5xvTTt92bA2IC2A5X
	 swDuA1mb4+HR7zjSHhMNG37evm1/6GGakKUtyK5aa8lUsVr4bT1BtneTJW7V9LPdqyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798003533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qLLdMidGqJknJy/DvSK7IlJVmanCGSVrNaZKPl9EKJQ=;
	b=0KRXseRcgfXw5S+YloPHvexEJqTBYIC7HnxV24v6V/ThD/UCBNpDpdZBzflSz/yaE4fH
	 VLCjPqYt76s98x9+3Rdn0roDK6Hy4YXxMTWU+KsQDpnfpr6Z45oU7Vij+RqWqjCf2CeYH
	 IKRnLVf5bq0whWtWFtHYnU8VcLJdBXiB0AVTOgyAicsc2XUBvUf8jxOVzZGrq27Aeo496
	 RTfLMmUWQb0puAwIeegM+oXpBSF2vqiPyq5sn6Lv1gF6HEhc4W9Esfg3hb9j+m2V4KitN
	 NnZz2r86RvV++d0DLzStGWV1C7FqINnZIE9DboXV4MGkIgdM7udBUQ0xxdRydV/GPwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFklqxgw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpQtTuBT;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7ACD61F000DA
	for <linux-firmware@kernel.org>; Wed, 23 Dec 2026 05:25:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFklqxgw;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpQtTuBT
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7ACD61F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41m803597841
	for <linux-firmware@kernel.org>; Wed, 23 Dec 2026 05:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qLLdMidGqJknJy/DvSK7Il
	JVmanCGSVrNaZKPl9EKJQ=; b=cFklqxgw0wzZSWdMTH+Cqo5Ov3DLOUtZ5MeRos
	UovtO2pCRYN8DRuDJ37wzeyNxxaEnw658Avh+80EQAqMEtm4dhX/ge0EiRsLtyfz
	uhWSgrb2U6kOb5ntLbFrheS2NKM+l08F+QsneAuNWLppxRRBMbbSAxfvKo/XdNuo
	V0MSvHq+ToPOT58oteakdJ3lW4h2R9vA8+PMsz6pvWiO9elGEFPpEOg7DwhOhu5Q
	lTXBaeZtkCpMuZ5bwa7jH1V2yJw1t+LFO5pKACBkaSJAxSIaIinT1k3svhlxsrDX
	CYFYtuMJyLdcdb9EjcYm93VG9P5xQm0Rswna1nk8M/OWx3bQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtv6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 23 Dec 2026 05:25:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso14610835ad.3
        for <linux-firmware@kernel.org>; Tue, 22 Dec 2026 21:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798003531; x=1798608331; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qLLdMidGqJknJy/DvSK7IlJVmanCGSVrNaZKPl9EKJQ=;
        b=fpQtTuBTyiCW2szG75rP2gvX1E0d4Ck/Gmzr5SPBycw/5QQV0Dmig+MijFBGe3VlVx
         0sJGhCUn206YNYAXIvc4d75mXLfr9sxRQ/O8WAxJ/ag6BHviBUfpJj044X5A8KdhQNeP
         83s29vtK0FjlWFkDti0Xf8WRnyT6zeDKsqqmdbqhEorbz/NtD9EjfNKtFiOZ6txuZIiD
         /BaREPu6gOLFH1UfcFaM+fxoveHlcBlekIKmW8FSbWDjPX4OZuEtG5+VR6qxdpIo/e7z
         FZ4APB3VfRwfsqXn77PrIhmAUDVQMGmLaZOtov3UxhPfWrj90saf0/HGVuErIOAppAyj
         28OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003531; x=1798608331;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLLdMidGqJknJy/DvSK7IlJVmanCGSVrNaZKPl9EKJQ=;
        b=t9+yorEBY0YXm/8ebLVc9zWewe8YrNnddWQCIgUOKjdWBwe1o7KlRoOe42uYi77RSD
         LlSrT9bny0QzHkGIURtJl9D/k1POQVgGSXb+yJwJaAw3PaPmbOnBfvyGfyEoMhFKWQq3
         oGRe/iYCZMOYsO0ekQDwPFjyZjibbFNC+nHm0pj52Oq1isPibdUmXy4bCgxvI8ZpcSAL
         0uXlNek2VNMej3GeC20JbifHHAePnjdoYYMWzDWZzlw3yQ+M/LFgGi2jpmeDBA7JbfCr
         pq6Fj3eJjVjgx8X38ht6TeDo8rnGpTihpcaA3+MmWX2rHDqkP+tb575PoiqBhOUisCD1
         urZw==
X-Forwarded-Encrypted: i=1; AL+hErECI5A076UCW/9Sg35AvmJlc6jTgxoW4cDSIhq951XRS/jzMzSqe7DHXqlpXgkR1VW5fPpOpmY3O6VMSn05Pw==@kernel.org
X-Gm-Message-State: AB4q+uFqr1OgqRDaIF5mzIYuwiUKrkJTw7Vt+JIQjdTdWBEXcv2Xzl74
	MWO3r4wjhoqOxmtwa/i4ejc/yO0xtWr3ANvROUFEdw3PFxfVvYkLDp9TzV04W6OChPIJtxRTlby
	4Mh1/aHbsXa0nAAvjzakSLDE2d5YhyikHqNYxdd1h0OqWyU43Yo3CF0Rhn0EKrV0=
X-Gm-Gg: AZFdTZeD31FGDAuafPeAwDRm0tBHiF0EVFYm6nwXsROOJjNV0lYLP32r7Nf8c2UwF4J
	mS91rp0KVDP8nhWgk4vnkRZ7hkEEuvoTNxy+9/zYQq6rLS9YxH6FhJ6t6D69CjtldL8f+P4hray
	W6zpcSNlroP/HBNWkuVIa8OCe2qoT59ZZEZ5EbroW79pyRt2Tjf3tBl9G9w9he8oz9XmxUmQFPC
	mIzh6YOiZqzrTadbkaxOSvhsIFR/maD8cc4uzSyPrPYcnypSIG0VcymLAdPqcl2gkc0SISfG+tT
	ZmISGRRwsDBtlsHM7fFtZ5lt6fC3C5E8ophtgF271gp0ppwFXgjpJ+A2IygUTLAI2nSopWeEJAy
	MWdxd/hcnepRvgqCt2nkN7v+LHUu4iiIUGAeBsauRaH2lzB16pNMYwhW0mi60oQbmfeRBn/Y9XI
	SS8OVOwOZsfdMn
X-Received: by 2002:a17:903:3d0c:b0:2f7:62cc:973e with SMTP id d9443c01a7336-2f772270f37mr36328165ad.73.1798003530851;
        Tue, 22 Dec 2026 21:25:30 -0800 (PST)
X-Received: by 2002:a17:903:3d0c:b0:2f7:62cc:973e with SMTP id d9443c01a7336-2f772270f37mr36327965ad.73.1798003530382;
        Tue, 22 Dec 2026 21:25:30 -0800 (PST)
Received: from [10.219.56.52] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm72855295ad.50.2026.12.22.21.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 21:25:30 -0800 (PST)
Message-ID: <2e20a448-5480-4012-a750-5940b1d49990@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 10:55:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: kssb@qti.qualcomm.com, sbhavana@qti.qualcomm.com
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: add ADSP2 firmware for Nord platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: P0DyY_DQXAd8T-amo33RI9tPCGXuHqz9
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b5b4b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=qC_FGOx9AAAA:8 a=XCBjbBW0H7Ul0bifpEkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: P0DyY_DQXAd8T-amo33RI9tPCGXuHqz9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfX/r/BupvVYjJm
 dxNTDNOL8v2XbHONhJ0MMg9IE7M05iWHo/CybV40yt4nxFYCFsO0jS+tnk1NCQivqAS7uLDBJvO
 LpBxnIv3V7x1z5YmBP46rDgNUExq/ts=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxOSBTYWx0ZWRfXy7ccUKqjV6SZ
 CCxwD8JiaOLVH+7zrUWwCSVMfqTqPfRF0LPHEc3gj/+8AeL065ShqwNJHPrD2zWfstAxCBLs1yK
 DgDyY2fB5kI0xrLvvwZyulgfP3/VxmMzzXgG2iY4LVdwld9amZ56FNxWBiWD2OaxFqWSwz2nv7s
 tXDDZVLfkNH9zv+qRLK8zlVv9x1jeMCy/0PPb7C6iNAx9iXD7OQTZFXQY6h167kaYTdSkz5ojHZ
 YAkBtKvYdPc/Fl6Ejm69oLfAG4lSe9iUh1hZrGwvg80hi/2EG8qVhycdudceWcmHI3zS2U0mbX6
 K20oejQjI746JdD6V95RbGRhTCLkDiYjHwxxshg/fbNm1dbQeSfkoJFY8QSWrx4JxS28sWTxPlv
 YYVaO25O0THBn/0tnuSyzQRQU1qY4lWXCknCCABNckkQUOkdj4+A7gMF9R/VaIMgHYl/suJVgYh
 0SAHRI/V7BUW2u+t31g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230019
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit b50f6f2c307df1b7338fae0122ba8fc37df819e7:

   Merge branch 'main' into 'main' (2026-12-22 09:34:56 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-nordadsp2new

for you to fetch changes up to 2f4a8a47944b27b850e21cecd666f92fce0fb923:

   qcom: add ADSP2 firmware for Nord platform (2026-12-23 10:52:55 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: add ADSP2 firmware for Nord platform

  WHENCE                  |   2 ++
  qcom/nord/adsp2.mbn     | Bin 0 -> 3376064 bytes
  qcom/nord/adsp2_dtb.mbn | Bin 0 -> 40960 bytes
  3 files changed, 2 insertions(+)
  create mode 100644 qcom/nord/adsp2.mbn
  create mode 100644 qcom/nord/adsp2_dtb.mbn
