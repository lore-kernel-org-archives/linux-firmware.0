Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFA5606A329
	for <linux-firmware@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlUb+Wbk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcOqnCn4
Received: by smtp.kernel.org (Postfix)
	id 865D51F00A07; Fri, 11 Dec 2026 10:17:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796984238;
	b=qnKLM/zSS6JF+45ypK8WXaTE7TFOoacJBPJicgKw9LIWpGaBawxqkRl6vJStmu+jCuku
	 1PMLCquoSJV8a1JnWhMhNiyzeexELX5ltpgmkWUnFmT4ZzE4uTFluApJdfaVoghsP0GJo
	 LFWmFo6yMKjGUrCd2JdbKwgHe3nmIj5jHzemkatqbFKegpV39W469/0PrVGySvXg90JsY
	 KEFFyOw4wKVHLe4SEA39WlAKA0KqbA9v2JPkTBE0ZTlDkgt8y4Z0O5ArlA9R8H6pLaQ4A
	 y+7qAYFuuW8X14Q2z2lqgFNW4VVTHnzu4oe8n9xUX9gqu8SKjE7Sa0MXtqIvaWGPpqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796984238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pRyHkjmEOrouwS9XcRD/U+kiI+u9C6WrXlwU77Yoab8=;
	b=hiIj/wSsXcU79hx4lofpko/cKTVtUfQTAAFYs5sFwbZHpUy8VHlVn4Bpu+uc5FzxwV3t
	 1QfYIFwjQBugTZ8AeqKVN7AzEbE2pnjW5pcvTVm8bDR4tBHZcYynXcodFnmxARdMs40ey
	 cDPgi3IXFboYjymajzL63Gkk/JAcbBMLexvjR0BN6LpZLHviJaLtBJqZy7VbGd0wa3pOi
	 VDyhJGDSBNXyxWX2UdwaIGPzUaQ2aJznQh/cii+/RppKMp8ENqcmB4ikmiLgTz2x8dw7N
	 sAGfMl7FXxpZN4jUEds/1oNYGf5tMOzF+N7bpDGzGNAFfRION55F+B2CxeQh9Vatplg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlUb+Wbk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcOqnCn4;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8E61F0093B
	for <linux-firmware@kernel.org>; Fri, 11 Dec 2026 10:17:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlUb+Wbk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcOqnCn4
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org CF8E61F0093B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4nJ130731
	for <linux-firmware@kernel.org>; Fri, 11 Dec 2026 10:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pRyHkjmEOrouwS9XcRD/U+
	kiI+u9C6WrXlwU77Yoab8=; b=AlUb+Wbk3LuSyIhP1CrEnMG97iNkkRt1g/xHkt
	SH/BzCtW7Xu4l3ARcZ6kI4R1mfQcKxFjSMEEgd6fw+Fw63Nqru9eXg1KGS3CNJp/
	ohEhvmVTGPRjD8zaq8Qq/BXL2L9Xo4+rUd1mlvgeQbsTt2+n/5YW9RGBpn4IpKLz
	ZoQ+MvJq8tc8kJmPov7Ff4+aMNNsAT+9t9ABsKNTc1ez58yAiCfxOnrocGaco82h
	UzTj6tRQwXGgT/4FTCDBpYNsB6N04oIwurO0g5HYM+kPJYpzwLOL2a+sZT8d7xLN
	bzECthukyWAURvF5Z5whGNltgil/A911uM4gTEsii7+NsaIQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gudn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-firmware@kernel.org>; Fri, 11 Dec 2026 10:17:16 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so395243a12.1
        for <linux-firmware@kernel.org>; Fri, 11 Dec 2026 02:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984236; x=1797589036; darn=kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pRyHkjmEOrouwS9XcRD/U+kiI+u9C6WrXlwU77Yoab8=;
        b=fcOqnCn4azQjbvNIwbohUYbpoQjwSrYFC/3VkXHM/ouPL8WQBkA3UO8JM9vcQ6q7xZ
         YHR9eONQzgLNkOiJunU6em6Q0j9KH27HsOSIAhfspYixIT3Gf0cbOSKRli0iZYLzZJ7q
         Mp/6GwTbniakolRiJ18xrj8v+AJkqub7JdXVj58u1ouul5PF6/68fHXPDZdKLsiOco4w
         5ADeLwSff4sSW/OjRhVJQtiEOSAJgxKHRCC6TICgqcK1eqhJqDd6RDxMUkUP/uqagvx4
         4bdjiV7ZS8OEyWc+pb/uYZDK0eiHOB+G6YWdNcGbGgshp6qzW1Q0F6W4Dh4SJ3Uy8VOp
         8ezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984236; x=1797589036;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRyHkjmEOrouwS9XcRD/U+kiI+u9C6WrXlwU77Yoab8=;
        b=0xNmBpHAkIYFawifIo9odfbkMZLbXHIxJfdtbY/JtyABbdWr0Dg64Sw6CqaD2e2S/t
         u9ogS2+L7DDa3O8tzVx0vW5e6q8T0N4cgThkSFJTaMx/1ZGF86XbFqsohY1Fdfc5Whsn
         4ZND11Uvl0QcjAJjAO5mUHpbcGohtIe0m1Xdlj+hSqDpyslbrDa7+VO44mljvadtx+Q+
         3UoLy+ctrnOyJNNUmeTl9rpoZgqPY6oZSNkLHTQZ3z9HLR170TDY0ZDo7tt6ZPdcrXy5
         D0TKYRqK2rmgJZJB/8Yh50dPIzbQyVvRxkYpaeulzpDojNudumg1jYzO1qVSRqG86iOg
         9cfg==
X-Forwarded-Encrypted: i=1; AL+hErGKCeyCk8nh0LeI4fO6fV/0GsUbQxfuC2i6PacicXuQ6ta7fSJkUmnJj1ayAf+N9fxvFb6h5BQQyF+LnzKB+Q==@kernel.org
X-Gm-Message-State: AB4q+uGpVCd8Y51pd2sAPkVP0L+QgGXG6Hto3yJDyzsdSulndkgqn2/i
	fTKlVnbapxQu+FXcZB41Rq59RLOA2odJ1vQWdZt5XJT8V0m6ibZ03FUByC/YxJicYe8VqkJlm0K
	3CRDtaLeza7FbFABf+ybYuLKidNgeQNII4WXr1+lhmqJ9zQ/emb5uPs6wG3sE++jl0W/2eZI=
X-Gm-Gg: AZFdTZdwcoabgSKJOrOn/7LvxA5MoWU6yjgeRtEpX/SKjWbbMOfDbEopff5Ggc+Zsn+
	U43PTwUvFm9S21uQkAHfKimQ9dDmiGETsgjxETOReiRxA5PqkNZZwRX/skmy+MUVh8i+pxeMyTG
	BVkjnb8OtXfIwMwfQ+vs8RZYq2+/EARspJSb5uC0TUX4YF0geNmJaSUw5y98eM4myhXtumShtcj
	CKJZcQ1UcAfAqE+wk122jw/EoUJVl93/CkLogCHbCOsr3GKotA8O6/XOZSmD7wbI0g5hnXzOS5N
	MTAD/lfLBbvdXg8Pg1x3DvFMDP8d+oM0w0UHCK/d2CRa+D6c8ASabe+NfwbW/xhfr5wtYTMDj45
	581GI2l1UOC9spBnhkVHzbHfJl9pSHIIKPXRE3MDzlvDYioc/qfZlwAJKlFV9AVhsbw1aVOUpfW
	31Bw==
X-Received: by 2002:a17:90b:568e:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b8c2f2757bmr686814a91.12.1796984236019;
        Fri, 11 Dec 2026 02:17:16 -0800 (PST)
X-Received: by 2002:a17:90b:568e:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b8c2f2757bmr686798a91.12.1796984235522;
        Fri, 11 Dec 2026 02:17:15 -0800 (PST)
Received: from [10.219.56.31] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm2953933a91.8.2026.12.11.02.17.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:17:15 -0800 (PST)
Message-ID: <5a163b56-92c9-4eb1-9caf-45a7e705499c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:47:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-firmware@kernel.org
From: Saddam Patan <saddam.patan@oss.qualcomm.com>
Subject: qcom: update LPAICP firmware for shikra platform
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX5oAl3MLMFk+k
 EbXoGpB3EHgbV1wmv0LA8DPFUMhWf3f711l/g8C0jyGqww8okAIZtOdjstBfhEs5yUCcIghSIeF
 up1QfcvmWD4VCv+2cn8XxuYsDGQvBbeus4EcCOVv/IhnpGVGsSu1G67HIUeveksv0NrZnVKR+az
 CeYPegW+y8HOKlIKvL/n84FpKFXPtI6w43lkb7bxPCiHGw7F7Rr1oaTrjaTYgJCqKxViODuwgHI
 WIv2BgyrH2pIUJ4450mUprlwPqr1EvJHscdlQ/fPNcm1rjSqzREgADhHia+HiLJ7xTTJ/QWCeQz
 R2ZFJaSsqxX84WDJw0Ed+ZUSiqVP7S+CqMI1H4+eXFsFWdxIUHROIQ8VL0PDv8XUz5vhoTLQjBU
 HvIpDoI1wi5MZQ+HMonCrHE1LeRIF/qnU2w7cDCLNJTiEzXGdkh8eJujMunccKadtPEK1hrx1ox
 yriNF4a8Gz+7qtl1KEQ==
X-Proofpoint-ORIG-GUID: 1QoDvglUsauES5ARRA00JH8Ibyf-h25i
X-Proofpoint-GUID: 1QoDvglUsauES5ARRA00JH8Ibyf-h25i
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bcdac cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=qC_FGOx9AAAA:8 a=4HB1VKN19diqK584MO0A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXzXpmY1mPQ1Wy
 N4SR3h2OCyqYle0shSs1Ua7Ix3QNErz6voP3e4/RJLCvJCtzWI1FFdopWMZqTrBEu2MYOl2Q2Gi
 GiGhD8XibedTsDm6s07lS+b23NF7zBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110040
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 212af7b54ef5a6030c3ca9573e601688fc4ba4a6:

   Merge branch 'main' into 'main' (2026-12-11 01:52:53 +0000)

are available in the Git repository at:

   https://git.codelinaro.org/clo/linux-kernel/linux-firmware.git 
dsp-fw-shikralpaicp

for you to fetch changes up to 617bc906211c8bd2e4844c2c8a92643baf34fa47:

   qcom: update LPAICP firmware for shikra platform (2026-12-11 15:41:53 
+0530)

----------------------------------------------------------------
Saddam Patan (1):
       qcom: update LPAICP firmware for shikra platform

  WHENCE                     |   2 +-
  qcom/shikra/lpaicp.mbn     | Bin 1279149 -> 1309477 bytes
  qcom/shikra/lpaicp_dtb.mbn | Bin 39984 -> 40448 bytes
  3 files changed, 1 insertion(+), 1 deletion(-)
