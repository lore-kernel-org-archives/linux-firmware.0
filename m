Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D860606A692
	for <linux-firmware@archiver.kernel.org>; Thu,  3 Dec 2026 12:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Btlj5OB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcZ8aOqi
Received: by smtp.kernel.org (Postfix)
	id 65F2F1F000C1; Thu,  3 Dec 2026 12:16:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300204;
	b=IksR4fVX0Km1hgiJmeVL+4NPaECiPJqgU9kxLsgRip/5w1mg5ZCzJjijCrWLrJNNBa6K
	 hzSFO3iPhqUlowo2uaNQdt45doh37LN0Z2nlXcnGTjELJX64nAJYUshsO9/E9e9UOYYY6
	 mHVvv8wW2Kyvd6uQMEgSABetdd15zIezJqrxlooEJo4H1+7AOWcM7yBIMo4D+1JISrDS1
	 ZoOctUSRMxPCuHB5TaJOFfgg9jVDnkXYf9x4aabWX7jlUyOsxsVXg26n54drhSmiZmlu7
	 0E97gkwZccRu9L++JHHlmgizlMVGh7Ca440hOvPno3F/7kJSwylgt04zMmj8lnSeVVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zIJfnlIg1GYCQ35hkkKxILpZ3XoJZ0UPaTiTt6UqMDs=;
	b=rLHzEX0A2yJfqxD7HckhX8TsT5QQzb6+hQB0Uk+PcyAHFqAoflf/NVzCoV/ZANnCgDdk
	 XV9BEBWx/lrzQZ3PXg4AaC5BGCVr6Oa85gEak16cN6LvjfLD8jFI1BTtsmZAqwu7DYGzR
	 HJIceWKaYSepAJ4pE3lRg6SsAbwE4ozQzTFewZqWEQCUfVDOaz/jJq6vzKs5aw2/1ZY5O
	 NwligJw5A+kMp+TCAqwSO8Mqw5T5y5I6mO5UkN08mIXKqkxNmPPNByDy96F/l/piUmdsC
	 OFiW3NACDz2iTY56lOkf1itMlfqDsoJyVmvhk2StVn9F+JKNxbV9BmLWTM4K6rD3b7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Btlj5OB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcZ8aOqi;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFABA1F00898
	for <linux-firmware@kernel.org>; Thu,  3 Dec 2026 12:16:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Btlj5OB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcZ8aOqi
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AFABA1F00898
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGin03073763
	for <linux-firmware@kernel.org>; Thu, 3 Dec 2026 12:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zIJfnlIg1GYCQ35hkkKxIL
	pZ3XoJZ0UPaTiTt6UqMDs=; b=Btlj5OB5q5FelISbk/D35tiI+DQqYmr5u8ZzZj
	n9ynSS6+2G36XyeKTICWKrcq2RUv/CiOw12PiSZoCfcChrU8CstIxIcROiK9hlwx
	g6iAejGXYzEzoY4JWyPoGuAnQtvlmrCj0q2eQwz7mngtBGxILlCihz66tcInGg+t
	V2QTHNTUo6xwQKOKHamiWrUom9YuDXEADkVM3QDQd019c0Cfq7gGFiIpNAJjhnXY
	I5dedqjvCKS+kE4kOYw7YDX5/ddgo76tk9qm1kFG3cU/nFLpocAmjdXjOPB9qoWg
	IuljcO+pMxhulq/E/UXuenBXhSoj5roQn4TTf/HpiwhDK3Xg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41d9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 03 Dec 2026 12:16:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so5786661a91.1
        for <linux-firmware@kernel.org>; Thu, 03 Dec 2026 04:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300202; x=1796905002; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zIJfnlIg1GYCQ35hkkKxILpZ3XoJZ0UPaTiTt6UqMDs=;
        b=UcZ8aOqiI2PGBu0yhcmo1Iblc3QUDUNL4dJniyzE2i3OAvHlFgOcoJwUK/aU05FAMr
         6t8SN8wRhZfp10o13FJ3OA0toiz+zbeKl9ODGGSfb2Svn5EhQNpbpiCWNyJDKDo+D4ye
         k6hDTpwRyFjPGP+BJnKZjkweCWf6QEQT6g2g9X/wGq5lfnq7GbLs1DZEss62DkDsDgtR
         jUv6GNt1nO1nN3jh9HNglE05smWWJZJn1aDuKGknsrIwQdCEOaUI60x0QEG0XzMGc7hu
         8sUjkdlcEBNO5B+KE0ps9RDZpPt1eCFuKCs/qhsy3SQYSWdvI7yeUQyEw6YuUH3+VtCH
         kTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300202; x=1796905002;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIJfnlIg1GYCQ35hkkKxILpZ3XoJZ0UPaTiTt6UqMDs=;
        b=lS/zbMwcl8lbrfRUZUhvjBs/c+sggbVjkPFp5uEdFDs7J4yHnPcBlaxUT3MUV9s7+4
         MsSHl5IibSf0V/hsZH9lF8E3OoVJHlf+qXh6TjoT7CfvwaApngX5RGFlIMRdJkFncwb/
         qbci/vBvdki87CEPjTkc2z3diT1rANX2UPaCNChvm+9c27O9banqsTaQFXTmW5dCbwtb
         XNcmS8e2FR2STQc4wa0+TcF5Qd+nBv/hX+MBUZe7Gq9sXYI2gi2aVP4qN0dpHqLqZqU/
         qnHvtNxQ9vDTpp7MZjaOwIW4jf6FM5M2fAF0E59GFpoQAjXpRG3pZv+NZ76ClFeg5t5w
         4AVA==
X-Forwarded-Encrypted: i=1; AL+hErHtjU4hj6os1f2ssXJS4tfYxek62K0oScMSTh2ufyW1DgQTQclP2+fbAYonAVDPMnmYPkezWiV8NKGWdd6LqQ==@kernel.org
X-Gm-Message-State: APuU4Z8ULqERlyYXq8l4+bFHo9X09IP8zkRtrrclZ02/BMJwerlpKrIJ
	LCEzsF+gBWvUOj9+9DwJMYeBBCa/luAN/W9PGWrRVAeXZraC0WJGurv249DqsQgV3WzGSB2Oonc
	DjQvqtvKh+B3tVd1lI3A3zna5bHzW1Wq9hwhURJS2UlgWzmDVcAcM8NzyLVhOeMM=
X-Gm-Gg: AZFdTZcFl2hMXbou/HgUCSDeFACSSyOZ6knHFS/2c6lPEhxtD5Va6JZ11NR2qfuXhrf
	tucWI5Nl1LnFqqZczUP7ha8XW0vCu68IU8dySwe6oP9gYlpbshaJMhIp6JwcNJQJaJbIqT4c5nT
	d9YLY+FwPLO94ueFkQBiQCyxx6lJy3EcCseLhoQjCqGEhp6XD7u1y3AZSawgF4OleWs/+rqZOZ3
	sJ+i+GAFozopddiaoAd/mWLXW8DXLA6j9Di2s3LMoQVYlHnNbCJDfAFXLRIoQ2Ff8h22GysICel
	2cZH/e0GyGJaThKmK2uNHuUm83k4FnU23XO9hVldHrO68YNKl7aEA4bjq9qW1/YEbQEFNrRUCPE
	xBxSNSVenRm1427PBAjgYxR4BRK0RABA3XL1BwsejInrg2RF9ZCg8dgDKfg/7VSqNHs+B3sYew4
	k1iw==
X-Received: by 2002:a17:90b:3b52:b0:3b4:15e3:3a4e with SMTP id 98e67ed59e1d1-3b41c92c96cmr45800326a91.41.1796300202089;
        Thu, 03 Dec 2026 04:16:42 -0800 (PST)
X-Received: by 2002:a17:90b:3b52:b0:3b4:15e3:3a4e with SMTP id 98e67ed59e1d1-3b41c92c96cmr45800299a91.41.1796300201575;
        Thu, 03 Dec 2026 04:16:41 -0800 (PST)
Received: from [192.168.1.7] ([106.222.232.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0818c1sm23802600a12.30.2026.12.03.04.16.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:16:41 -0800 (PST)
Message-ID: <5fa8884a-7458-42ad-872f-2cf221384c83@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 17:46:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP1 firmware for nord platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115daa cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IG6wsCXChULl4OvYqqS/Kw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qC_FGOx9AAAA:8 a=ONb4SosybOGn01TQ2i8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX13Ysjk3jxe9U
 70Irq7M7aTBVvDspg52/MeUxrXw67oelvuaSDgEbA2MOhbJtef6ew2cqXXkoYJHRvjNAkVrRu4/
 OxsBDnkRtWXlIWE0wpl+6XlF8Iy4eMlseilXEhh8A8dFRHQklvkmxPWMnR/z0KS3d+0BmbOFMI5
 yJBSMyC+UEbuJCkfNCO3sH2LgVBz6FY8r4M71LK8QepMTatWVaShO3BFTUDdhz/4S3sSLk/pss9
 W3tXtN9Rd/kaL0lY7cdqp85mzJZETwAwBO+9H2GO8wNeSHqJNRYZJDA06s+qtLG8th+owUP7b3V
 qVJODb8h+dEivhTIoYndQl5RpcG6zV0sLRS5VfspwyoWu8av+4X2ENfxctVtd7lZ1dV1UUJCNP6
 9uXWsG7hdg3KadVLQSbB+TsH4DlQuMFsL+b0R1YgrBo3SXMK1+ROINYQbOJ9hB0oo/rh3uCWCCB
 1OwFmOVxbDK2SVmhy6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXyPqJagYTLnyR
 R+hgMjrgw8G8FR/W6VXkFn9/BQfBkg1HK0FbyitvAlI8f1L5YNfs59TV2qVh0jg8J1QWouDOv3t
 WavZDSXAQdUDbG6aONXGuLPdZm9NelU=
X-Proofpoint-GUID: -S80Tzs50ItMIwL_daymllSCbp4gFPLv
X-Proofpoint-ORIG-GUID: -S80Tzs50ItMIwL_daymllSCbp4gFPLv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 90da71ea71c46ec8c503e6a523008c7430ca5d1a:

   Merge branch 'qat_4xxx' into 'main' (2026-12-03 04:25:02 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-nordadsp1new

for you to fetch changes up to 4fc48c9a3e8ed789eb05303bb7a479ae755a2c5f:

   qcom: update ADSP1 firmware for nord platform (2026-12-03 12:27:08 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP1 firmware for nord platform

  qcom/nord/adsp1.mbn     | Bin 3470272 -> 3482560 bytes
  qcom/nord/adsp1_dtb.mbn | Bin 73728 -> 73728 bytes
  2 files changed, 0 insertions(+), 0 deletions(-)
