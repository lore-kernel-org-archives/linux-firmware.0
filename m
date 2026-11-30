Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D363606A31C
	for <linux-firmware@archiver.kernel.org>; Mon, 30 Nov 2026 17:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVsd7T3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anHCDlRv
Received: by smtp.kernel.org (Postfix)
	id 8EB9B1F000C1; Mon, 30 Nov 2026 17:06:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796058400;
	b=z0R+QDzWMViNx7RRhsZVhRPKJJ4WaoaDGvWC7nCvcmSU7+1y/sk8l5w/7JmLqqdPwPTn
	 DI1cHIgpvSldaQqGaAoqOPCGoBtmQi/e52e84pFTaPTBDWPTOBu5MgEEa/8jsyFodn8ik
	 jzT8tXp863FKlebhPlFg0HDMtMr1LNQk5C1PrgP52lQosw+oKnkpzucD3uPcf5zYeH2n5
	 gMfPWaRdk/RJqF0XrVKJBZEBgTEzM7jPjpQ61NvMXcJIZ4y1wsJ/fcfoCD7zR22D6zqPk
	 uXIHnpSHe1Qitp5HZ6CZKgrDYrrIf97NSMcjcmTQbwmRSDnnPROxoIG5vH6Cza6+Z1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8EfkKMQJ6qfaYj3bCE7rX2DRZ+x190sY+rFAZvU43/k=;
	b=jjoagTnLgHsVHh7LpgvdHHCtv5Z8yHX2GVjiTBzetEWmeCM5HH8EP/gYbkdOEkCnu6DS
	 De7nDpMOoOHhMI2ZRoPj2O52xjcb7ukYZOHzPjpc/nkwXpZgtkypdCJ9t0JHv0H6IdZSj
	 SS/q9DjoLXB01YHCUQ6bWfO1lh2bzZFU1wpgxPrseyvPPzzEthGOp6idPbCmc4QCXYFDo
	 RVeI/2prw2Z1XwpQI+eZB9W5EoAeSnUpkfDwwSkrF2hbprjE4xvsATPSn3B1wO6POQoMp
	 WQDREEDGu+6u5N/BErzn+Hip6pIB4oBrhjlBrn3EE2+NP7XplH8CUmgrZCuKYG50Jwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVsd7T3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anHCDlRv;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA7551F00925
	for <linux-firmware@kernel.org>; Mon, 30 Nov 2026 17:06:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVsd7T3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anHCDlRv
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BA7551F00925
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjtP32190772
	for <linux-firmware@kernel.org>; Mon, 30 Nov 2026 17:06:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8EfkKMQJ6qfaYj3bCE7rX2
	DRZ+x190sY+rFAZvU43/k=; b=VVsd7T3S/YtiZsnV8AJmo5XgVHLg2laz8JIrUO
	K+c2qES+6C9FoynKBdwzB3oxiPjak+FrAIJcuPKSW0/lGKsQrxD9JbqA5Ddp9UeI
	ufBqXJbT/Y/x4W1Ek3/+RIadFmHnpsEopfwyRymqZj6rggmlPzb2shTwIVN0SK5/
	iycqOcuNSsK3xqVqgBF/9617Q7EG4gvF4XoZB2Zmh2XEJdaxKT/MrqQYPb7Rooca
	Iix11Pfufk0sMz7VJvxayjtqNcV025pMzC6aHelxeJ08KA+jyFvTSXZdENfdpaSZ
	sZ1gpwdSpzBOvOfiegH14G8qP7oKGeAczk6zzajWeFDHpb9w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dspfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Mon, 30 Nov 2026 17:06:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so81584265ad.0
        for <linux-firmware@kernel.org>; Mon, 30 Nov 2026 09:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058386; x=1796663186; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8EfkKMQJ6qfaYj3bCE7rX2DRZ+x190sY+rFAZvU43/k=;
        b=anHCDlRvH+3Vn1bgjbKYG4N6wqdCvEuj8kqWUV5Jf2vNF3IszJZNmKRulJJc0vpMt2
         MI0EJfhtPLthFziC9NvkCRdZt+7Dh5At3xjsxnylThnrA4jDXY9hS4cznbDCZMQwtlw9
         pJd2hQ54igoffQBGFooNLcPpYUBIHRAT4zwy3QSwg70tBnZyQ+UrH+xzjXaBoj5swNqU
         f0yjh4Ri5wM+InXj5qd9e+2xwG9OxL/uU2obeg7Vg/LXQLJagXZF+T0ebSfFSyVezNIV
         HWoCRlUtkRTRzQecJZ1ENmrCZB2Romrx7C2yISV5/j2k5UOdBkog3t8S4tZV1F7qhnjF
         QhEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058386; x=1796663186;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8EfkKMQJ6qfaYj3bCE7rX2DRZ+x190sY+rFAZvU43/k=;
        b=eiK6ciBEtW6eaTwumdNmymlfNOOC2Us5jjN232e4yZeK5X8DCArqxBwWXvkV5eLLCs
         NcgjdTGClSBJg7h7io3e/O4bkS8m7OOfoSdmlQQh9M47Z5DI6zQI11FQOBofhYqyzAMF
         l0Xjl+cyw9wBJJ7tABzRFrwYN0410EKLLLIlVSOPB6IadZ7XK7V/7ZrV+6IS2ZQ95cM7
         bL28QTUnNE/fR89CXbGQbcGWiuicW8fLnu51YJy0II/Z34sE89QY0TxAwQuHYiGMZC8k
         gZL4Fq8ahJM1eGhse92WLNs3RgmTg1/i1nGgMnMs0YudSdk1kcTIcvK6jRii/JwOxAcU
         6g3Q==
X-Gm-Message-State: APuU4Z9ZqzoKNXjLxUD73vthl+bTb3FzlbY66NdZCyk4prAu7gxa/w+P
	LwembCb9bnnh32scpY89hoRQFkKobNjkVt5HNEVnLfIu4G8ZRqFPBvFxQFX4yHnQKRDKEmWc+Cr
	WubjI4AJsblx1uLAB+v3OAi3dkHADC2deWwHL7eYXuAZ7vZX1vVNyN8oTw+l8b1ewOtsMh2M=
X-Gm-Gg: AZFdTZf+BcJ1kHg+ceTEcG7+9f3nsE9h9bKNi6QnOWsC18mbLQ9xBU/z6I/6yEQ3ppg
	wWLoBH161iO2PIopBhsVUzIiuEXU6Ji0zfs78DYNjtIZ39kYf+GnnRJH5GyPORUxE3V1Y32B0XD
	vGqz/EcP/EDFm4eZ383vtwJUABGm2PfmneesukoydE61Voo6EGx8zP6DmX5ZoVFGLLWlTvyRePS
	sJeVp8TY71/bxgZckFLsCfO9X7K4MUbv3T5005/V3obA5kIATMfnNQ4AAmm9H8RceHhbCJt3InS
	hRlRtfBVxhIqhvZWd/KkgaiK1U1co0NjcDC9MOA5p04B2LcO6cTluowd+MSWlxBi6E6KPZ8TYRb
	LVRD/VWagWyUjhZ9PUbh7OTUksQgt6Zv1OuZxNHHTEY7/FMCyCG2Kg6V4n4LNnC/ggtbtPdtCKI
	YB+u6Jk64=
X-Received: by 2002:a17:902:ef45:b0:2ef:d7ed:80dc with SMTP id d9443c01a7336-2f03f1e0d55mr358520085ad.49.1796058385651;
        Mon, 30 Nov 2026 09:06:25 -0800 (PST)
X-Received: by 2002:a17:902:ef45:b0:2ef:d7ed:80dc with SMTP id d9443c01a7336-2f03f1e0d55mr358519825ad.49.1796058385239;
        Mon, 30 Nov 2026 09:06:25 -0800 (PST)
Received: from [192.168.0.8] ([183.82.134.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0ebsm164697585ad.33.2026.11.30.09.06.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:06:24 -0800 (PST)
Message-ID: <cb5fbcae-4971-483d-8c45-1e5ef7d0b057@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:36:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-firmware@kernel.org
Cc: dbaryshk@qti.qualcomm.com, rajup@qti.qualcomm.com,
        raghukan@qti.qualcomm.com, kbajaj@qti.qualcomm.com,
        arunsahu@qti.qualcomm.com
From: Srikanth Katakam <srikanth.katakam@oss.qualcomm.com>
Subject: qcom: Update qdsp6sw firmware for shikra platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: I3cYwCWZrj1NJdTPY3UZlDxiqhWNTyFZ
X-Proofpoint-GUID: I3cYwCWZrj1NJdTPY3UZlDxiqhWNTyFZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX4AjJT/zhpYCE
 Cuh6lZ3J75DR/qzonk47vN254Edmkymv9zM47m1suRna3VJ6JKAyX5+84gFgtoxUJi8Jo5UhH8A
 qTLD2ZAvziQ3AjDATKYGIRMN4l9dakYVa5fn+9hzfxiAN4IUlTJBHN8xKRpzzaBxzs2ozUGLUpN
 XwJMwEZ9utztxYEKu1Dg7CS/HRnrdNVVu+3r2wA/WSyWJZW/uclNRACsJAqQDyJEbB8068UgCKz
 77RXc7x1GgdW/1S+avKHfGJaEDIVoxZydxaOqUNvzCvBjW47OU5aXit79ttqf4mdGjuuzWChT81
 ZDYGIDVAE0gHyFOkZkiEr0LDGP0K+728VoL+uk+cLVGMV71YXlCfS8KjzpMXkrHpZr1+MTYta6R
 Qoi8j9+Fatgd7SQB2MSEF/RMn3O/EDMsJYTdp3++u1bq3r8a8IGrkX/Gwbl6MHwCdqQLv02roki
 ApofUoGyXKiFhnVq2Qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX33+TsomsGypw
 qG+pLynco8LOM7IkXDJ0wdd7khJHxEv3ncOmUrpZqaS3AkVc21tpm6hn9dI/RX/K6SrowIPNKSS
 z1J2KLQ3TJ1T1+ME9swWs4kL5SQmJ5w=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dad12 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=/IbAl0ptcUWxmK1PgMDkyQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=qC_FGOx9AAAA:8 a=OQJM-78azWQ-e17oH04A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 45a6ea8a2bf17b5e02fb13c5e0e4ba975e21f5da:

   Merge branch 'topic/usb4' into 'main' (2026-11-29 03:34:35 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
modem-fw-shikra19

for you to fetch changes up to 71b6a8bb6ba644afeba589ac2280441031c17ded:

   qcom: Update qdsp6sw firmware for shikra platform (2026-11-30 
22:27:26 +0530)

----------------------------------------------------------------
Srikanth Katakam (1):
       qcom: Update qdsp6sw firmware for shikra platform

  WHENCE                      |   2 +-
  qcom/shikra/cqs/qdsp6sw.mbn | Bin 5668216 -> 5672312 bytes
  2 files changed, 1 insertion(+), 1 deletion(-)
