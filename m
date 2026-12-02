Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E4C606A31A
	for <linux-firmware@archiver.kernel.org>; Wed,  2 Dec 2026 11:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLWmvTTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQoF3kmI
Received: by smtp.kernel.org (Postfix)
	id 4515F1F0089C; Wed,  2 Dec 2026 11:07:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796209642;
	b=v9hAIUhPccJYLkhCuzkajFukt8dDBZgaB6ts7RmPL/z9+4qayRHZSc8h08fJgWWF5H+v
	 2fwxle+enixTUvyTZxgm/JR2w4zQqPNZRRJNbEaNHg4UK4Tv1IiLrsT2++9TGITtc0w2F
	 KU1KAo5WzgzS2wf4ezJJBHij0B0oa4q9KNWeZadSPtpWgxnh+K/K5yjSxVrXo3PFcIy1W
	 W2XvXL25d+0p04FDMRpnhtUMmVvFS+HplIqmL/Rxa1nRgf9Fr93wwBgA1VFPXgKkxEnS0
	 QEkrkRacq+lHWoLV9O7HAP3jkIe1syJQ1rD8uUxJ8pi+NZxc25XQWTgTjGcumZqQOuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796209642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rNvebLuy3nJepW2HfxF9U6PKjYsYIIUIG/NmFLepzkI=;
	b=BGVLQisHC9jsejsykbS33aUE/b7MBlZArtanmAZvYpvfHCtmo26If87NO/wM3+FUlyta
	 /pUxR05vBCMyFXk+uwA1ncU6tO5bicEsJ8zYWgLZ1/PeL6W7KVKMsTE1AdDf1Yo/g252L
	 AvZcmNqLJJoGIWy8JY6lzW62CnkIbP5az/GuIW0SopvQjmRexAis5/KvmlYy0msbQe9fF
	 vTyONhVePcVN3gcP3UHd1u8lRLYHKjRXNqmEY5d+SOYtwClWgUfGaGm2tfYJPTv6o14CF
	 SnFlDzXIdxvBZogMDSL1DZ3wIR0DyZ/7OK7CODTOe+XDD/l0Wic6mfTyKuAdCgQ59Mw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLWmvTTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQoF3kmI;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4217B1F00899
	for <linux-firmware@kernel.org>; Wed,  2 Dec 2026 11:07:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLWmvTTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQoF3kmI
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4217B1F00899
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8aS018820
	for <linux-firmware@kernel.org>; Wed, 2 Dec 2026 11:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rNvebLuy3nJepW2HfxF9U6
	PKjYsYIIUIG/NmFLepzkI=; b=WLWmvTTIv5ybwUgxxIuNrIdaqi1ecOIqfennhk
	/P7MVhyMxnlM+W91De3oPzdHMWdKhgrojetIv1+G5EdPfMODs+MdYwsOsgndX1EU
	sJP65rf8zvm1GDocB0GTUvIqs3r3zeQ0SOWIAbk2wfW6cHGIjKxw9G0VrHamqjQY
	OdHQKRB7uj41+Q0vi9ODSFKqaiym167BVXVp7d7VKAboTfsTnPoBp0v+xEHB04Ux
	U1mgDFRR0kWcOwuwYc3l5YdfJJLl6wDWJ217pJ9UJlZ4uN/1549Jjl/VjVGBYz67
	C6OpNDre+bvdpU64FTe5eHUpVhBZUJX0wWER76+klovllkUQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b7cd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 11:07:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso9989200a91.2
        for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 03:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209626; x=1796814426; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rNvebLuy3nJepW2HfxF9U6PKjYsYIIUIG/NmFLepzkI=;
        b=OQoF3kmIb4Bg43skpj09SfGk/UHvbCqU4oDY12yfha+6SF4aXAm++yIBf6dFMCBy+H
         0ibomaeU5Gssr4ci6x4Jcg6N+cfi/ho7Uu8KwtT7w2r3+KEYexbHCQQBnK1WVvqJo0lY
         RMvXyuE3NFdMJs6d+cLmZ4KJCJauHhVOjf0MwMc/sIp8iHjUVs3rWzV+lT2/J7wpCMmL
         bwNCFD+ERCWqKyEKGmV6RZl2UnUgZuO1Xvmz72NMdvtL76OGAJK9vO7+SKRUtx4Z4kuU
         Sa9yc4x6clag5ClxLYiilLS+0qnHAglDwHDanVH0YxcyDZtAIoZQ8Q0P4obXyHIjydGe
         lvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209626; x=1796814426;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNvebLuy3nJepW2HfxF9U6PKjYsYIIUIG/NmFLepzkI=;
        b=MoMftMYY1X66AikadA1olJhxpo1SFFRr8AMuLRWMswSf3sDpLieFbXRh4LwERPH2pl
         fa343WR6cg/PKa+mzowT8Xi6xcqvMtz1U8MLy6Yu9gYekHOETviWBOYfETj821pkOfqR
         Sux81kFzzUUd7dnvoBgc8VBCoY5gmi1PonHmMmSepImlKjKT6ZM3TSnV9qdJWA13eiO7
         YB2zP1hr7inCEXoLo0lfS6VaVUyAvnwwxFdtGGA1hmk+2p6Y7GjoZ2DG5NAmYQREuUBT
         qUtdt1+GwzZLXFtr7lGPbAguXkMmuYziem857DHJrnboLCBgKdswDubN2qD8wfm4PTHw
         I6zQ==
X-Forwarded-Encrypted: i=1; AL+hErGWqgOeJ9+YqfSKmgIOr0fcDQUPV5SCDTWM4yQTVpdsxnfJHe8jDjXsBgw5it5Z/fhXnLvVGjfQt1sn2pnYvg==@kernel.org
X-Gm-Message-State: APuU4Z+JgpsSO8BcUnuil7IArauVnuO1518GM3cLsXC7qUkQtQxbXBQ0
	VePDX5mtUlF+KqsvWLkWUs3Mf15WROtV/iWRmvspwmKWZ2CgSh5zByRB0Nhprzt85X+4KpVi6ZU
	tmMXlx9B2cQjqPLCB5cOO6St/dpCXhsBOFmpl51RfWJlnGdvJ1W4kU57eJ/Vy5N0wPGit1kY=
X-Gm-Gg: AZFdTZcCqdP/+RdoWY4cAVc4IrSlNHHYtdZW9qUegeTs2R7lggEW4fiIx/t3LAWsXjn
	fSR8EduD1Nzvfd55nU9NcauXEk/VxmRgU6+RZKqeZRw3JozPCoPugo+gGP3ZqkZkD9suwLTv0XE
	uh+840XKF08pYV7QAbRGtF4xDzbBIp0EdOtGBwuSZOAb/hw3qY5Lisi+xSWk46VdCRbKMKEjLEE
	R0CVLL2yHTYIqb1QtzDXxxZNO+yIBIlVNe5jPWaFqKRy1SUV+7M2nZJj9LWa4MaDrh0Zm+WG9j2
	0WyeJqZNZheCS/Yukugm2os+oIKS0CenGjt+5C4z/c4GQvTqmivCg3LlBsLXxQ1WPjs+QdeGRSC
	S9syw8gdZHW0iNlN6IHAvSORyd6gZD7v2q66KXMlnn/0NbUyQFQQzktaLgBsCIJBuN/bIWePWqG
	wJ
X-Received: by 2002:a17:90a:e705:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b41cb056e2mr29729070a91.48.1796209626291;
        Wed, 02 Dec 2026 03:07:06 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b41cb056e2mr29729045a91.48.1796209625704;
        Wed, 02 Dec 2026 03:07:05 -0800 (PST)
Received: from [10.219.56.77] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm43871781a91.17.2026.12.02.03.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:05 -0800 (PST)
Message-ID: <4905dbee-23e4-488e-807a-2d22e0835eca@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:37:02 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
Cc: Venkata Kota <venkata.kota@oss.qualcomm.com>
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update ADSP firmware for hawi platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX0UsD1IFUO0y6
 5ormNILEYHyCbLAGAPFVye20Hp3MsNXepuY3ihd9IN39ccdyWP2ACcit6A2VD9LC2Ugzz8zANEh
 vhxQ78sj2IMFDfIUYSkDWaiFBp24qrLGMjmVDfROKFC+f/BLXOVD4MaECeI0o7LNq15C1bErncb
 QTi/jo2MvI+P53mXsCDsR9tHeIiq/zBKHEtrSWoeWgMJ9M1zVbOH4I68gFwXWNp28NU4iBwvOQ5
 KO1wKu6BV2zCMT1d8sc97Ne/Luh0xv+jtGpC0aZ55s2/a/I1Yg5HfQi/FUwqwNZ2UDY613KV0Oq
 8INbdvBrvUjJlICCXMEAY20o13YHcDOEBzlhxoGwP/Z3DbOpv0xHLynGd56d3LVDuc/NvJ5xRou
 zxLpMyW2IlE/ca7TV2SlYa3DA2ZabModC8BYWNCF+6VNLimR3lSQ6YwGpR/jo54uA0bum4fNN4t
 uIok0VtNITmF1g4TN9g==
X-Proofpoint-GUID: 1yPjpiJN9-WKlfQ_pqZKNbGbteahUQxP
X-Proofpoint-ORIG-GUID: 1yPjpiJN9-WKlfQ_pqZKNbGbteahUQxP
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0ffbdb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=qC_FGOx9AAAA:8 a=S5KCCk7WTzsCnxgXKVkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX6C0wv6mYb7UM
 zG6hP5tNQnnRIE7BXfsihrPcqW6FDwofSmdPTSHqNNcyAhErnDyX4rJjRJ8dp1Tx2te4IRcY05p
 xPrA5Fh37v+7cUzbuaZTcOpoI2HYJuo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044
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
dsp-fw-hawidsp

for you to fetch changes up to 50bf6837f5b23f43b92a3149324b820ef70cdeb7:

   qcom: update ADSP firmware for hawi platform (2026-12-02 16:32:23 +0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update ADSP firmware for hawi platform

  WHENCE                 |   4 ++--
  qcom/hawi/adsp.mbn     | Bin 17086728 -> 17090872 bytes
  qcom/hawi/adsp_dtb.mbn | Bin 180040 -> 188232 bytes
  qcom/hawi/cdsp.mbn     | Bin 5329528 -> 5390968 bytes
  qcom/hawi/cdsp_dtb.mbn | Bin 73544 -> 73544 bytes
  5 files changed, 2 insertions(+), 2 deletions(-)
