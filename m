Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D49606A32C
	for <linux-firmware@archiver.kernel.org>; Thu,  3 Dec 2026 07:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1QbtEmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ePUc/rDY
Received: by smtp.kernel.org (Postfix)
	id 12A411F00893; Thu,  3 Dec 2026 07:14:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796282083;
	b=PRnKxynCk3GtTQDyKUnC4avd5V1M9cD8Wef2FqK8Fzs6hdrs6n2wj81yfG7hMzS0jXCp
	 oSZX85onj4SRsPjTxdJuyMi+0lbJi+wZSFBJojc5mFtjWidP8o/ls6Jm6ml5Eu3ykoS4N
	 7MKVjfgaSM9R04bC4KF7rhnHP6vjhCkOdQ+9y12ZJQAzITS9rj0Bc8/bdhwr2g78TLDhX
	 pM4pJh6ohAiCO55dmscFbX2SmkFF0qIGgr/NOYyvMUMOseKAj1U/U/7CV8WexE0y177GP
	 UoBjsJ5osCBKfLzhAIA8kJvyFoOjZT5lV5F3xxUMxPbAEycx8vnT3LGtxMPb5V+Bpiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796282083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vftIShIz6ctw6Zv154+GpWH/4oCh4AYYaqIQLdQjOIo=;
	b=VOmA8ZW7eBDKseww3TWhHkDd+7kaOvX8t63zo0n4om33kpjfZDaNhUJh31EyW/Q2n6WB
	 9TvfVtDq8tOKpDWparqI3VADr7cZ1SDn+Ph4qMx0kHCOpQXX+W15iAw0YSCqzxcs2OsDL
	 PAa36J44Grz3KpUlp0hYsbapEN6QO1fwC8QAxvx11INfd7OyzIVgVHxEJPeJlWAPM0tuq
	 J/b7G4iMvLHx8Aj5uV5pZx8S7HD2O7FAF7LuMyayfEgzCxurk4zbU7vnhWWgJ5eyBLhDS
	 glyRgZQrK3u0BpUW3J2/ByAZnUEQELKXkDJxAHZ0XNQwjA2dy8kswIljALFNiJWPIFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1QbtEmY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ePUc/rDY";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DB6D1F000C1
	for <linux-firmware@kernel.org>; Thu,  3 Dec 2026 07:14:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1QbtEmY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ePUc/rDY
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4DB6D1F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k45S2684465
	for <linux-firmware@kernel.org>; Thu, 3 Dec 2026 07:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vftIShIz6ctw6Zv154+GpWH/4oCh4AYYaqIQLdQjOIo=; b=P1QbtEmYGGAVr//c
	0cL1R10gv7jrX79wfjG89m7QRuZSq5v8AHlOnuf489Nm01nSxwfoHWuhmQxNpka/
	mIjTBo5DVG+IcZVCJwNDhTyCS7OendXBrUsPvXBgb6/rIPdeT7Xxj7VD8D+Krnei
	acr0Zd7+bNk3fiRd3jHU0+VxtmOZRBH7kcadMLZ2EIBJiSmFnV/OdDzR/yGFanuJ
	nEBCCWWZxwbWSxzj5uNUR9esdtDzO2hp4waOyrDntzIyeRGMhKZNHNu6Qf1oOgW2
	0iTKhwFXGYm5LPfmy5GOAoBoDMC+0ivs88mdgTbLSFAFY7TXD6MlqQBePmmuZUuc
	rQzuWQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbtf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Thu, 03 Dec 2026 07:14:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso130424675ad.1
        for <linux-firmware@kernel.org>; Wed, 02 Dec 2026 23:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282080; x=1796886880; darn=kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vftIShIz6ctw6Zv154+GpWH/4oCh4AYYaqIQLdQjOIo=;
        b=ePUc/rDYIfb9acsr/dOcZgqdhOeQLRysdO5TKLq4NlNMlqRoi5fOAcAkpUXYdsO8QP
         F45siwupX66makuDqKPKX4fUdS5D05dQLGFDIxPal1xHeflVN7/ryN7Z8MdyyoSpGucj
         i4goKHGRhIysw2tYmzRkuyrA0gNab/BghVCKPJTsU8bs/yc6NncvTGA18+ZgZpwXeaNP
         xra4CQ2mlyJuuktxrty0ZyD+25R2u79xTwUiTj4H06lLHNCou8h6Db/+KPBSz1UWVXU+
         jfc3MeXwv9LlCzb4IHbj8cHsx4YkZHcFQ/9nNkUrmmvPgtchfbzsjXVaidg4QUollklt
         r0kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282080; x=1796886880;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vftIShIz6ctw6Zv154+GpWH/4oCh4AYYaqIQLdQjOIo=;
        b=zaboT2vAUzGiWl6O+Df4x1xUWmxr+9xE/I+f3mock+tXeyharCzM2CtFk/l14beXqp
         RDholbW33mr+ImUcd1q8RVJldAWA1uOeq6r3aHyaKFYESA08synQomX7qWwkwu6etzmZ
         H3CaRnh5vkX+4EUZfZg+bfqM270WGz8JuOwv3awqptkDFS6wzFYLefH8NU0L2t+yRw2v
         ljUnUruve1jbzVB0fujlVNSLUSbpcUk/17huWMcpE0n99SquWTnFn5UX8/HQV0Dk2KXk
         Q1YSkyudx4yZTN0Be0ECxLdC9/pr7xq8cqtrEgJhw0k+mAW1N1IrQAQ6E0sMRfoMdahu
         Dw1g==
X-Gm-Message-State: APuU4Z+D/UySML4Yyqtpz11JDiG/NdauumJFvyRrk5sMVKCfNQUzXM28
	lKkyEpsZQK0gnFNZ2FEzPWOV/aqB2JzQF9sP4onlu0obHXebymcf5FM9iku0Td1icUaqH6PnQi+
	ZDIbu2epc3HFdTJCFEX49hV3bkwIjUT7o8JIYfDSunKkTaheHsOyMOGp42WlmSiX2es5DCCg=
X-Gm-Gg: AZFdTZeN5ZozMHf/1MteiMIfLtbZGHCxuy/tQh5d6ixCFLgOIEjAeQngccdeU00h2w5
	PMF80WK22V/FTqbXbA4jFa5zLwiG5iAAosYfFby8QuvaUYk0Ob+45FEVSBHVPazyzBXQM4D7IB1
	8/wwKbppR6p42STsy3+Ve/2szIW3mWTWhbWLXGniYCOC7SZDmYM5X3WObnVagWnYoFd5DdEZoiu
	JwE4HlyvzFXanK0jNP9ZtCJ5FqlZXwEGfMJHgan3KHNzc1wjKXnvdCWfaPTrX8CMx8zU22gYUWm
	J6/R6q2IUBBabQALgr04kgO/cyEMWjR3e96+DWA7XNvYo+sgJPpWASqONlS+8KFQJBELb+rdZZx
	Y5iJYtqZbsGcJFbuu0AzunoRdMrakKrSxebrpWKFC/ndYIHT4Ls0nNH2sfA9kxCJSSPPvlg2Sf+
	XwMZgAKA==
X-Received: by 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr386057965ad.65.1796282080196;
        Wed, 02 Dec 2026 23:14:40 -0800 (PST)
X-Received: by 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr386057795ad.65.1796282079758;
        Wed, 02 Dec 2026 23:14:39 -0800 (PST)
Received: from [192.168.0.8] ([183.82.134.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm201307495ad.39.2026.12.02.23.14.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:14:39 -0800 (PST)
Message-ID: <e0a002bc-25f3-4927-8e8e-402ce1aaf9a3@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:44:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: qcom: Update qdsp6sw firmware for shikra platform
From: Srikanth Katakam <srikanth.katakam@oss.qualcomm.com>
To: linux-firmware@kernel.org
Cc: dbaryshk@qti.qualcomm.com, rajup@qti.qualcomm.com,
        raghukan@qti.qualcomm.com, kbajaj@qti.qualcomm.com,
        arunsahu@qti.qualcomm.com
References: <c00a557a-4310-4660-8c92-c7388f7e5a50@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c00a557a-4310-4660-8c92-c7388f7e5a50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfXy70WgBbAT6rc
 BOakFpaCaQLEs4AkhGJ7pDXmU3JGtX8vCjvXWDlw1didKT8Y+Iu5Dr1J6yDazkD3mTl/Vl161BV
 E9mSrH/AXFSCN7sfgy7EGfZW+DxkNnc=
X-Proofpoint-GUID: mUEQMeQgNkdVVTJlqAA2L8olWK3n0Niq
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1116e1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=/IbAl0ptcUWxmK1PgMDkyQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=qC_FGOx9AAAA:8 a=OQJM-78azWQ-e17oH04A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: mUEQMeQgNkdVVTJlqAA2L8olWK3n0Niq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX5QWDQ49f37Oy
 d8YnDoHDvJ9bPIDppQE7LMJDnWrd8fKoLeB5PMo4p8i2QCIC6sY1PuEo/Il2fRo0faNWrllMvKe
 46BWDdBjMo+XhgwrI+SI2t2wKYrj7hJ2993tUKryXRWUsbibX4PDPlVCtR9jea3Nn6odK6HU7GV
 6t9jiYiwyP382y8i8As5tu8xMGf2TE1+AahwDgCyqaTck5uI14FHIWlz7sSxCnOsYcO/ghc89SN
 aEnr7x8LehgKS5DeUomMStdnHhg/BcDuICG2GZRWpC0JYFLWHr/SZScCeLtt0U9n7uAmNEv+BVY
 ptHgBHxJsVxJYKZx9EPryG8Z86yUdRyFoWPPFDP2JyZdQEIWKuAMnMIiZv5ezKgro2mKw3Q3oLb
 RlQfSvx9rrPRgDtYdMLakwsZrxkj7gkFP8+RqxqW2nc8DR/M1m/AXfPwtE6dh7FlLB9RQw2u3o+
 N3Zi07Bl+pYXDXtCWdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028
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
