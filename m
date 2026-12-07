Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A2606A31F
	for <linux-firmware@archiver.kernel.org>; Mon,  7 Dec 2026 09:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE//yxZu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwQRpehL
Received: by smtp.kernel.org (Postfix)
	id A0F991F0093B; Mon,  7 Dec 2026 09:55:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637306;
	b=cHidPZG2VYP1DjHcC8BzCbzvmwyroNE4kT2J1B3rndOKrxfaY7enQwWyMJZp0ljZCWXF
	 T2ABJTo3f4P0kvNB4fIs5HG6VRicJ2cDxefFwDwqxGv/qi/E9fLoE38QAtuiqG9D2MTZI
	 ys+RLXbMujbgMfRmjuiE9s2HPpXZDr9SKWtXzxpImTVndVAq5MWcQjb27dVEO3vuUAVSq
	 fM4e0JkQdGzd8fqBo6+7CVWULmJ7pdkNi4lbjjR+kxwxfCb/Yr3D3hczXAjFAn35WI7EE
	 EFEwBjXAkkHirmt2P6H1F9tBWRpm4jzvSV0xerXMqeE0kZRshQCGsMh4N4vaSqYSWeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W6RpzBSfxCx/NiF18tsz4KYV8Rg/JEqTlCJR1XBYPfA=;
	b=QIiVqR/jkwamTuhMm6kNFcctjO67tzv87qsUSPdShIZ+uJmyu8GfM/NUQAkpfa1Txbgy
	 LS/q5ZAyrprvnf2CiymI4cmbhGVLdPrIdule6POPagtTsXZwVTwozx+HLPcOQsPh1s2Yg
	 SuUc9TNX4+/It+7Mm0ouNtKWjqZgrM7zPJqcWEc5mg9h81ZqvQun6gmATbVrCmi1yyNRD
	 ajMDbZgHV9+PN4Bc3/L+TJZdr+l6lJ4qf1EVXZ7+lwignN9rjTIZ78ANnmsMdOlgV1qRc
	 a44Wl3aQNBMWUL6gBDq/xd4UqOkglPGuW07bdBvnCto5ucDZF/wSOws41yGEp5rktlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eE//yxZu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwQRpehL;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 127081F00936
	for <linux-firmware@kernel.org>; Mon,  7 Dec 2026 09:55:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE//yxZu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwQRpehL
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 127081F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juCi2321811
	for <linux-firmware@kernel.org>; Mon, 7 Dec 2026 09:55:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W6RpzBSfxCx/NiF18tsz4K
	YV8Rg/JEqTlCJR1XBYPfA=; b=eE//yxZuAERCCPRXeMKDSc0sy8rfvN5GlGt9uA
	KPop4DMwjUzLJRYH2i7Z9Ql2ZQjw1MEJLF476KI4fbalAIAnIseAOkTh8H3MMSUN
	5GACd1TmXOAFNBod1J0NAU8OnKoaY4D01jMCwLBdj3AP/cAqyaUomN0YYEgkL9Dg
	203iiv83GYaugYvjD3v5rY1THHTHc21KLX+NYDvR60a1FIOajmTZjfEdfuJqsCRX
	3CImvySY7jltzmjFE6LfEakqdX0IPOcyPSMPoax2jeELhIn7afN4AM9mIOgSeD/C
	hgpRoxbMIyAKNQZ9ScdYXB+tWFmlEdUYZSXA4DN4+g1BmIww==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6uuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Mon, 07 Dec 2026 09:55:05 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so21474785ad.1
        for <linux-firmware@kernel.org>; Mon, 07 Dec 2026 01:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637304; x=1797242104; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W6RpzBSfxCx/NiF18tsz4KYV8Rg/JEqTlCJR1XBYPfA=;
        b=XwQRpehLfnQXjq0SNrjCPZrgrR35b35oQUn0aGCKCb2LVDHwJiCCpotwyAwjKO9K6z
         l7glO3RdZvAH3/1v6yYRmOi1tldFOq/9mDhrykCJkYo/albJXWOB09YqA83PrQnOIW9q
         QU7MJsLVklEaF+VG2pTdJVQMfKnmJKA9/K9v0YZg3HYuG2MzxYsUJ8AaDPSeWTf9FkfO
         TzlyRDA+FFNXIV8UsRV56H0UOIml4RxcI2HPbEc3RV0pDf29xbQXdTU/ld06SMaSwv0I
         ENWHGXGgNSye6VSxkmb4fhHiPEfa250YYQNsvsEfoiYeYMqhSHIP88XgC47r0kSzA0JN
         0SZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637304; x=1797242104;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6RpzBSfxCx/NiF18tsz4KYV8Rg/JEqTlCJR1XBYPfA=;
        b=BJQMfEcinO4m/0Zr+pXMPKcSSwmxn/TkQsBKsPZ0YX4Iag3eLQC+wfrqxNN3ZGlbm1
         F6vKjHM0qHVRjf81PQmVq/VG+4oAJO5aoMULHYuzWEVqm5yiVJYLHktk7Q1JbF3pCbzp
         JaOM24ggXtOBkkQ0t2xhSqQUJfP5/0ajpqB4gilHRpf3ivxG18k0qkPBQsLBJVX4E/yW
         Kv+tFeyVOAKw1K/kvmcaKGtk2inPRMk6jae0UL69xc53YgY4fRXf48Rllmy8+ohQQtio
         FJ6F0LbfwZvsrq/FQldAsr5a6QConvHq7Ni8GZ333bnBBDB+Xy90zdZScWrTQAZwggFD
         UUgw==
X-Forwarded-Encrypted: i=1; AL+hErGlqWVq/YcJqw4a6SYU6Kc7GgaOtiYkjwhphf2wf1Vk8i45fDnYyn7EhQEV82s046PM4MN7QbY256WSAcMBnw==@kernel.org
X-Gm-Message-State: AB4q+uEO8djeLAruLtePmDMga7r6vqYZGgMeT6LOFmbZy94S+VHNFISy
	LlhEYRuAI9MZljeDHEGzEApf8JTF8tJNa9XNPbrsdt9MYdZCraci5JisVAyf3n4+5A82aUEIz6I
	rK8OCF2KwQcsN4OmrJi9ayHSaTIZpbr9J1SWCsCgdmTcDYJs3yPINsJANWJovGD0=
X-Gm-Gg: AZFdTZdQjl8nU9ExRWexF4j72I+XjPeOnUtVLXjjgiN/G2LFmpcAMfp1wrXWf51tY6o
	ggqlZKR+wEbOOl896FJy0ZCf0GVkWiE1vB3PRzEOZ0Yu6ghRaYADulep4rCaNxs60LdS3LXGUIl
	N1Cd+niFQuI4dQbnGECwRyXUmzzbszOKiAprBTUqOfnDXVC6Lpo/BrmOTJ+HmjHywjojnaWybX8
	xc1viRAEJMMHN420COiOlv90UrvYiyFGuqwqR64/xH6z2h4T7bmiUklIQMUhCjv2R3GBse1H2O7
	wIlXsyCcuUIlRKfqHI0SiW+oIzGEp2tskxqPnytLefGaHRSMyWxoQaKXpFmxwmkk2WoB9e4iXUr
	IUrawN1TYDjIs7i+v6jV77GvWhyPzvWxX+VESoz/sAdZEy6LYaSRaYLrdachv/UBAfrFtEjBNfw
	xsqg==
X-Received: by 2002:a17:902:c946:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f1ba19546amr107485255ad.39.1796637304496;
        Mon, 07 Dec 2026 01:55:04 -0800 (PST)
X-Received: by 2002:a17:902:c946:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f1ba19546amr107485015ad.39.1796637304039;
        Mon, 07 Dec 2026 01:55:04 -0800 (PST)
Received: from [10.219.56.221] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm46645325ad.34.2026.12.07.01.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:55:03 -0800 (PST)
Message-ID: <0ab2074e-5ac1-4167-b3da-76b48b97f1a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:25:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: kssb@qti.qualcomm.com
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP firmware for maili platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX0/esCZLF9pRk
 4DMAgy+r+Ni8MrqCX7x15KMYLuKujjGSUHzuyEZ+NN85vmbpDG2W/h8DswBRgsrVqdJRtr4bpvf
 w2fxTh9Pl3kGjGB8jj2YldaIM8EBJX+iN4XL7p0ptDg+WVB0nopz2nUJl/1WLRE8rLKMPXGW1QM
 iM6MckL9laKRFeSHKDBB5mlqcyWrvj8shqz2xGEUyhTBKWR2ET2T9TS8XS5Bj7r5ydtaz45jc2N
 ftF0JcDQrLgtcLcCdABKagKVEnkDrN/4wmRk+LtavkcdslWpqGMWtdOfWFfULpTEVFLACcLDAky
 COy2RUnNAoRNaeRyA0V30tkuf/gcuBz+sww7lR3YrOfhTMbzjMOjuk+fSQ1w5xzMs3L/6P9oswy
 v5cW8VDMiI+wEVwYkSQ0fsSwM/9cy26XbA/Hhq1oITweKjxv6UEX6E3jpfJvyuvj7WzTuZaroTI
 4pPqYzQWK881ZWkt3QA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168279 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qC_FGOx9AAAA:8 a=AH6YjgvnfuECXgArzEQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX6KQklXTkBFJq
 t8R7HT63d7CRDpyvEyu7fxf7eHlJmNmHUbDwSePdpZmV395eHpUixE+OIoVLm1MjwfYOj8p863q
 5OcDD8z+rc0UjcD76oelh0OBUvVtnDI=
X-Proofpoint-ORIG-GUID: bmjePtLC7n08lfoQu4soetZ9-REmw6px
X-Proofpoint-GUID: bmjePtLC7n08lfoQu4soetZ9-REmw6px
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit f567178d07c4873df35be4c7ae6bf2f3d289e860:

   Merge branch 'robot/pr-0-1796403265' into 'main' (2026-12-04 17:48:21 
+0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-mailiadsp

for you to fetch changes up to 7d32f2ae6be5b7281305f534841e75eeec33ebe2:

   qcom: update ADSP firmware for maili platform (2026-12-07 15:22:04 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP firmware for maili platform

  WHENCE                  |   2 +-
  qcom/maili/adsp.mbn     | Bin 20707640 -> 20715784 bytes
  qcom/maili/adsp_dtb.mbn | Bin 204616 -> 204616 bytes
  3 files changed, 1 insertion(+), 1 deletion(-)
